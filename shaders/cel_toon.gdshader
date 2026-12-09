shader_type spatial;
render_mode diffuse_toon, specular_toon;

uniform vec4 albedo_color : source_color = vec4(0.45, 0.72, 0.44, 1.0);
uniform vec4 shadow_tint : source_color = vec4(0.24, 0.30, 0.45, 1.0);
uniform float cel_steps : hint_range(2.0, 5.0, 1.0) = 3.0;
uniform float rim_strength : hint_range(0.0, 1.0) = 0.25;
uniform vec4 rim_color : source_color = vec4(1.0, 0.96, 0.85, 1.0);

void fragment() {
	ALBEDO = albedo_color.rgb;
	ROUGHNESS = 0.85;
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
