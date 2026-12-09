shader_type spatial;
render_mode diffuse_toon, specular_toon;

// Toon ground with procedural pixel-mottled grass patches.
// UV space maps to the 28x20 ground box; patch_scale tiles the mottling.

uniform vec4 albedo_a : source_color = vec4(0.44, 0.68, 0.40, 1.0);
uniform vec4 albedo_b : source_color = vec4(0.37, 0.60, 0.34, 1.0);
uniform vec4 patch_color : source_color = vec4(0.52, 0.73, 0.42, 1.0);
uniform vec4 shadow_tint : source_color = vec4(0.24, 0.33, 0.42, 1.0);
uniform float cel_steps : hint_range(2.0, 5.0, 1.0) = 3.0;
uniform float rim_strength : hint_range(0.0, 1.0) = 0.12;
uniform vec4 rim_color : source_color = vec4(1.0, 0.97, 0.86, 1.0);
uniform float patch_scale : hint_range(0.1, 4.0) = 1.0;

varying vec2 v_uv;

void vertex() {
	v_uv = UV;
}

float hash(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453123);
}

void fragment() {
	vec2 wp = v_uv * vec2(28.0, 20.0) * patch_scale;
	float n = hash(floor(wp * 0.5));
	float fine = hash(floor(wp * 2.0));
	vec3 col = mix(albedo_a.rgb, albedo_b.rgb, n);
	col = mix(col, patch_color.rgb, step(0.82, fine) * 0.5);
	col = mix(col, albedo_a.rgb * 1.1, step(fine, 0.06) * 0.6);
	ALBEDO = col;
	ROUGHNESS = 0.9;
	METALLIC = 0.0;
}

void light() {
	float ndotl = clamp(dot(NORMAL, LIGHT), 0.0, 1.0);
	float stepped = floor(ndotl * cel_steps + 0.5) / cel_steps;
	float atten = clamp(ATTENUATION, 0.0, 1.0);
	float shade = stepped * atten;
	vec3 lit = mix(ALBEDO * shadow_tint.rgb, ALBEDO, shade);
	DIFFUSE_LIGHT += lit * LIGHT_COLOR / PI;

	float fresnel = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), 3.0);
	float rim = step(0.55, fresnel) * rim_strength * atten;
	DIFFUSE_LIGHT += rim_color.rgb * rim * LIGHT_COLOR / PI;
}