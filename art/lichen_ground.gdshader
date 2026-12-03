shader_type spatial;

uniform vec4 base : source_color = vec4(0.23, 0.29, 0.25, 1.0);
uniform vec4 fleck : source_color = vec4(0.42, 0.46, 0.34, 1.0);
uniform float is_trail : hint_range(0.0, 1.0) = 0.0;
varying vec2 world_xz;

float random_value(vec2 p) {
	p = fract(p * vec2(0.1371, 0.1033));
	p += dot(p, p.yx + 21.21);
	return fract(p.x * p.y);
}

float terrain_noise(vec2 p) {
	vec2 tile = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(random_value(tile), random_value(tile + vec2(1, 0)), f.x),
		mix(random_value(tile + vec2(0, 1)), random_value(tile + vec2(1, 1)), f.x), f.y);
}

void vertex() {
	world_xz = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xz;
}

void fragment() {
	vec2 p = world_xz;
	float broad = terrain_noise(p * 0.48);
	float lumps = terrain_noise(p * 4.1);
	float grit = terrain_noise(p * 25.0);
	float detail = broad * 0.39 + lumps * 0.37 + grit * 0.24;
	if (is_trail > 0.5) {
		float ragged = abs(UV.y * 2.0 - 1.0) + 0.17 * terrain_noise(p * 5.2);
		if (ragged > 1.04) {
			discard;
		}
	}
	ALBEDO = mix(base.rgb, fleck.rgb, smoothstep(0.15, 0.87, detail));
	ALBEDO *= 0.86 + grit * 0.24;
	ROUGHNESS = 0.88;
}
