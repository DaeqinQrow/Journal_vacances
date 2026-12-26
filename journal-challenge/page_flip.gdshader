shader_type canvas_item;

uniform sampler2D front_tex : source_color, filter_linear;
uniform sampler2D back_tex  : source_color, filter_linear;

// 0.0 = repos, 1.0 = page complètement tournée
uniform float progress : hint_range(0.0, 1.0) = 0.0;

// 1 = page droite vers gauche (Next), -1 = page gauche vers droite (Prev)
uniform float direction : hint_range(-1.0, 1.0) = 1.0;

// Rayon du rouleau de papier (en espace UV normalisé)
uniform float curl_radius : hint_range(0.03, 0.35) = 0.14;

// Légère inclinaison de la pliure (0.0 = pliure bien verticale)
uniform float fold_angle : hint_range(-0.35, 0.35) = 0.08;

// Intensité de l'ombre portée sous la page qui se soulève
uniform float shadow_strength : hint_range(0.0, 1.0) = 0.45;

// Couleur du verso papier (utile si back_tex est une page ou un parchemin)
uniform vec3 back_tint : source_color = vec3(0.90, 0.85, 0.75);

void fragment() {
	vec2 uv = UV;


	// Sens de lecture : Next part du bord droit (x=1) vers la reliure (x=0.5) puis x=0
	float x_dir = (direction >= 0.0) ? (1.0 - uv.x) : uv.x;
	float y_offset = (uv.y - 0.5) * fold_angle;
	float d = x_dir + y_offset;

	// Front de pliure qui traverse la double page
	float front_pos = mix(-curl_radius * 1.5, 1.0 + curl_radius * 1.5, progress);
	float dist_to_fold = front_pos - d;

	vec4 final_color;

	if (dist_to_fold < 0.0) {
		// Zone encore à plat devant le pli -> page actuelle
		final_color = texture(front_tex, uv);

		// Ombre douce projetée par le rouleau juste avant la pliure
		float shadow_band = exp(dist_to_fold * 28.0);
		final_color.rgb *= 1.0 - clamp(shadow_band * shadow_strength, 0.0, 0.85);
	}
	else if (dist_to_fold < curl_radius * 3.14159) {
		// Zone enroulée (cylindre / curl) : on calcule l'angle sur le rouleau
		float theta = dist_to_fold / curl_radius; // 0 -> PI
		float sin_t = sin(theta);
		float cos_t = cos(theta);

		// Décalage UV pour simuler la compression/courbure du papier
		float curl_shift = (theta - sin_t) * curl_radius * 0.35;
		float sign_dir = (direction >= 0.0) ? 1.0 : -1.0;

		vec2 curl_uv = uv;
		curl_uv.x = clamp(uv.x + sign_dir * curl_shift, 0.0, 1.0);

		// Au-delà de PI/2, on voit le verso de la page en train de se retourner
		if (theta < 1.5708) {
			vec3 front_col = texture(front_tex, curl_uv).rgb;
			// Éclairage cylindrique (crête plus lumineuse, bords plus sombres)
			float shade = mix(0.65, 1.12, sin_t);
			final_color = vec4(front_col * shade, 1.0);
		} else {
			vec2 back_uv = vec2(clamp(1.0 - curl_uv.x, 0.0, 1.0), curl_uv.y);
			vec3 back_col = texture(back_tex, back_uv).rgb * back_tint;
			float shade = mix(0.55, 1.0, sin_t);
			final_color = vec4(back_col * shade, 1.0);
		}
	}
	else {
		// Zone déjà retournée -> nouvelle page
		final_color = texture(back_tex, uv);

		// Légère ombre de contact près de la pliure
		float contact = clamp(1.0 - (dist_to_fold - curl_radius * 3.14159) * 14.0, 0.0, 1.0);
		final_color.rgb *= 1.0 - contact * shadow_strength * 0.35;
	}

	// Assombrissement subtil le long de la reliure centrale (x = 0.5)
	float spine_dist = abs(uv.x - 0.5);
	float spine_ao = smoothstep(0.0, 0.045, spine_dist);
	final_color.rgb *= mix(0.72, 1.0, spine_ao);

	COLOR = final_color;
}