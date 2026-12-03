shader_type spatial;

uniform vec4 deep_water : source_color = vec4(0.045, 0.14, 0.17, 1.0);
uniform vec4 crest : source_color = vec4(0.36, 0.49, 0.48, 1.0);
uniform vec2 shore = vec2(12.0, 9.0);
uniform float coast_foam : hint_range(0.0, 1.0) = 1.0;
uniform sampler2D land_profile : filter_linear, repeat_disable;
uniform bool use_land_profile = false;
uniform vec2 map_origin = vec2(-38.0, -27.0);
uniform vec2 profile_size = vec2(77.0, 56.0);
uniform vec2 pool_origin = vec2(12.5, 11.8);
uniform float water_level = -0.66;
uniform float stillness : hint_range(0.0, 1.0) = 0.0;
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

float water_motion(vec2 p, float t) {
	float wind = chop(p, t);
	vec2 from_pool = p - pool_origin;
	float radius = length(from_pool + vec2(0.9, -0.75));
	float ripples = sin(radius * 15.0 - t * 9.5) * exp(-radius * 1.47);
	return mix(wind, wind * 0.19 + ripples * 0.72, stillness);
}

void fragment() {
	vec2 p = world_xz;
	if (stillness > 0.5 && length((p - pool_origin) / vec2(5.5, 4.75)) > 1.0) {
		discard;
	}
	float time = TIME * mix(0.75, 0.27, stillness);
	float wave = water_motion(p, time);
	float shimmer = chop(p * 1.62, -time * 0.6) * (1.0 - stillness * 0.83);
	float coast = length(max(abs(p) - shore, vec2(0.0)));
	float shallows = 0.0;
	if (use_land_profile) {
		float bed = texture(land_profile, (p - map_origin + 0.5) / profile_size).r * 3.5 - 1.25;
		float depth = max(water_level - bed, 0.0);
		coast = depth * 2.8;
		shallows = 1.0 - smoothstep(0.03, mix(0.46, 0.73, stillness), depth);
	}
	float foam = smoothstep(0.52, 0.79, wave * 0.53 + shimmer * 0.32 + exp(-coast * 2.2) * coast_foam * 0.49);
	foam = max(foam, exp(-coast * 8.3) * coast_foam * smoothstep(0.05, 0.8, wave + 0.24));
	vec3 current = deep_water.rgb * (0.82 + smoothstep(-0.83, 0.70, wave) * 0.35);
	current = mix(current, crest.rgb * 0.48, smoothstep(0.28, 0.78, wave) * 0.40);
	current = mix(current, crest.rgb * vec3(0.55, 0.60, 0.48), shallows * 0.68);
	ALBEDO = mix(current, crest.rgb, foam * mix(0.70, 0.16, stillness));
	ROUGHNESS = mix(use_land_profile ? mix(0.41, 0.35, stillness) : 0.26, 0.71, foam);
	SPECULAR = use_land_profile ? 0.39 : 0.60;
	vec2 slope = vec2(water_motion(p + vec2(0.035, 0), time) - wave, water_motion(p + vec2(0, 0.035), time) - wave);
	vec3 up = normalize(vec3(-slope.x * mix(2.6, 0.60, stillness), 1.0, -slope.y * mix(2.6, 0.60, stillness)));
	NORMAL = (VIEW_MATRIX * vec4(up, 0.0)).xyz;
}
