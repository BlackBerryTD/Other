shader_type spatial;

global uniform sampler2D surface_detail : filter_linear_mipmap_anisotropic, repeat_enable;

uniform vec4 base : source_color = vec4(0.23, 0.29, 0.25, 1.0);
uniform vec4 fleck : source_color = vec4(0.42, 0.46, 0.34, 1.0);
uniform sampler2D road_mask : filter_linear, repeat_disable;
uniform vec2 map_origin = vec2(-38.0, -27.0);
uniform vec2 map_size = vec2(76.0, 55.0);
uniform vec2 pool_origin = vec2(12.5, 11.8);
varying vec3 world_position;
varying vec3 world_normal;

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
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	world_normal = normalize(MODEL_NORMAL_MATRIX * NORMAL);
}

void fragment() {
	vec2 p = world_position.xz;
	float broad = terrain_noise(p * 0.40);
	float lumps = terrain_noise(p * 3.75);
	vec2 texel = (floor(p * 19.0) + 0.5) / 19.0;
	float fine = terrain_noise(texel * 17.0);
	float grains = texture(surface_detail, p * 0.64).b;
	float detail = broad * 0.25 + lumps * 0.37 + fine * 0.19 + grains * 0.19;
	vec3 meadow = mix(base.rgb, fleck.rgb, smoothstep(0.18, 0.86, detail));
	float loam = smoothstep(0.57, 0.83, terrain_noise(p * 0.60 + 19.0) * 0.59 + lumps * 0.41);
	meadow = mix(meadow, vec3(0.235, 0.206, 0.147), loam * 0.44);

	vec2 fringe = vec2(terrain_noise(p * 3.9), terrain_noise(p.yx * 4.7)) - 0.5;
	vec2 path_uv = (p + fringe * 0.19 - map_origin) / map_size;
	float path = texture(road_mask, path_uv).r;
	vec3 dirt = mix(vec3(0.277, 0.218, 0.151), vec3(0.47, 0.391, 0.267),
		smoothstep(0.16, 0.87, broad * 0.22 + lumps * 0.46 + fine * 0.32));
	float grit = smoothstep(0.55, 0.82, terrain_noise(p * 13.0) * 0.38 + fine * 0.23 + grains * 0.39);
	dirt = mix(dirt, vec3(0.53, 0.47, 0.36), grit * 0.59);

	float bank = mix(-0.66, -0.18, 1.0 - smoothstep(4.5, 5.65, length(p - pool_origin)));
	float damp = 1.0 - smoothstep(0.0, 0.47, world_position.y - bank + fringe.x * 0.10);
	float slope = smoothstep(0.12, 0.46, 1.0 - normalize(world_normal).y);
	vec3 slate = mix(vec3(0.14, 0.16, 0.16), vec3(0.38, 0.40, 0.39), lumps * 0.62 + grains * 0.38);
	vec3 land = mix(mix(meadow, slate, slope * 0.83), dirt, path);
	land *= mix(0.78, 1.20, grains);
	ALBEDO = mix(land, vec3(0.20, 0.20, 0.156) * (0.78 + lumps * 0.40), damp * 0.72);
	ROUGHNESS = mix(0.93, 0.56, damp * 0.75);
}
