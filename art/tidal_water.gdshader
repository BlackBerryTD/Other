shader_type spatial;

uniform vec4 deep_water : source_color = vec4(0.045, 0.14, 0.17, 1.0);
uniform vec4 crest : source_color = vec4(0.36, 0.49, 0.48, 1.0);
uniform vec2 shore = vec2(12.0, 9.0);
uniform float coast_foam : hint_range(0.0, 1.0) = 1.0;
varying vec2 world_xz;

float chop(vec2 p, float t) {
	float across = dot(p, vec2(0.89, 0.46));
	float along = dot(p, vec2(-0.46, 0.89));
	return sin(across * 3.1 + 0.72 * sin(along * 0.84 + t * 0.45) - t * 1.24) * 0.48
		+ sin(across * 6.7 + along * 0.59 + t * 1.66) * 0.22
		+ sin(across * 9.5 - along * 1.15 - t * 2.02) * 0.11
		+ sin(across * 15.0 + along * 3.2 + t * 2.53) * 0.11
		+ sin(across * 8.6 - along * 4.8 + t * 1.56) * 0.08;
}

void vertex() {
	world_xz = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xz;
}

void fragment() {
	vec2 p = world_xz;
	float time = TIME * 0.75;
	float wave = chop(p, time);
	float shimmer = chop(p * 1.62, -time * 0.6);
	float coast = length(max(abs(p) - shore, vec2(0.0)));
	float foam = smoothstep(0.52, 0.79, wave * 0.53 + shimmer * 0.32 + exp(-coast * 2.2) * coast_foam * 0.49);
	foam = max(foam, exp(-coast * 8.3) * coast_foam * smoothstep(0.05, 0.8, wave + 0.24));
	vec3 current = deep_water.rgb * (0.82 + smoothstep(-0.83, 0.70, wave) * 0.35);
	current = mix(current, crest.rgb * 0.48, smoothstep(0.28, 0.78, wave) * 0.40);
	ALBEDO = mix(current, crest.rgb, foam * 0.70);
	ROUGHNESS = mix(0.26, 0.71, foam);
	SPECULAR = 0.6;
	vec2 slope = vec2(chop(p + vec2(0.035, 0), time) - wave, chop(p + vec2(0, 0.035), time) - wave);
	vec3 up = normalize(vec3(-slope.x * 2.6, 1.0, -slope.y * 2.6));
	NORMAL = (VIEW_MATRIX * vec4(up, 0.0)).xyz;
}
