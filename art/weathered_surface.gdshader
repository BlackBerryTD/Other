shader_type spatial;

global uniform sampler2D surface_detail : filter_linear_mipmap_anisotropic, repeat_enable;

uniform vec4 tone : source_color = vec4(0.35, 0.32, 0.29, 1.0);
uniform vec2 courses = vec2(1.0, 0.48);
uniform float grout : hint_range(0.0, 0.1) = 0.032;
uniform float dampness : hint_range(0.0, 1.0) = 0.55;
uniform float moss : hint_range(0.0, 1.0) = 0.25;
uniform float paving : hint_range(0.0, 1.0) = 1.0;

varying vec3 world_position;
varying vec3 world_normal;

float hash(vec2 p) {
	p = fract(p * vec2(0.1031, 0.1099));
	p += dot(p, p.yx + 33.33);
	return fract((p.x + p.y) * p.x);
}

float noise_at(vec2 p) {
	vec2 cell = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(cell), hash(cell + vec2(1, 0)), f.x),
		mix(hash(cell + vec2(0, 1)), hash(cell + vec2(1, 1)), f.x), f.y);
}

void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	world_normal = normalize(MODEL_NORMAL_MATRIX * NORMAL);
}

vec2 surface_coords(vec3 position, vec3 normal) {
	vec3 axis = abs(normal);
	if (axis.y > max(axis.x, axis.z)) {
		return position.xz;
	}
	return vec2(axis.x > axis.z ? position.z : position.x, position.y);
}

float relief(vec2 point) {
	vec2 distort = vec2(noise_at(point * 4.1), noise_at(point.yx * 6.7)) - 0.5;
	vec2 tile = (point + distort * 0.12) / courses;
	float row = floor(tile.y);
	tile.x = tile.x * mix(0.82, 1.15, hash(vec2(row, 2.3))) + hash(vec2(row, 1.7)) * 1.2;
	vec2 index = floor(tile);
	float split = mix(0.28, 0.68, hash(index + vec2(2.4, 6.2)));
	vec2 local = fract(tile);
	vec2 edge = min(local, 1.0 - local) * courses;
	if (hash(index + vec2(3.2, 1.8)) > 0.69) {
		edge.x = min(edge.x, abs(local.x - split) * courses.x);
		index.x += step(split, local.x) * 0.39;
	}
	float chipped = max(0.0, noise_at(point * 17.0) - 0.56) * 0.081;
	float joint = smoothstep(grout * 0.32, grout + 0.020, min(edge.x, edge.y) - chipped);
	return mix(0.5, joint * (0.66 + hash(index) * 0.34), paving);
}

void fragment() {
	vec2 p = surface_coords(world_position, world_normal);
	vec2 texel = (floor(p * 24.0) + 0.5) / 24.0;
	float low = noise_at(p * 1.5);
	float chips = noise_at(texel * 12.0);
	float grain = noise_at(texel * 38.0);
	float level = relief(p);
	float growth = smoothstep(0.57, 0.85, low * 0.79 + chips * 0.21) * moss;
	float damp = smoothstep(0.31, 0.70, noise_at(p * 0.47 + 7.0) + chips * 0.16) * dampness;
	vec3 rock = tone.rgb * (0.68 + 0.33 * low + 0.16 * chips + 0.20 * grain);
	float pores = texture(surface_detail, p * 0.65).r;
	rock *= mix(0.79, 1.23, pores);
	rock = mix(rock, tone.rgb * vec3(0.74, 0.93, 0.48), growth);
	rock *= mix(1.0, 0.73, damp);
	float face = smoothstep(0.03, 0.64, level);
	ALBEDO = mix(rock * 0.43, rock * (0.70 + level * 0.33), mix(1.0, face, paving));
	ROUGHNESS = mix(0.93, 0.20, damp * mix(1.0, face, paving));
	SPECULAR = 0.44;
	// Follow the local surface gradient so joints catch grazing lantern light.
	float height = (level * paving * 0.034 + noise_at(p * 12.0) * 0.010 + pores * 0.0025);
	vec3 du = dFdx(VERTEX);
	vec3 dv = dFdy(VERTEX);
	vec3 u_axis = cross(dv, NORMAL);
	vec3 v_axis = cross(NORMAL, du);
	float area = dot(du, u_axis);
	vec3 slope = (u_axis * dFdx(height) + v_axis * dFdy(height)) * sign(area);
	NORMAL = normalize(NORMAL * max(abs(area), 0.000001) - slope * 0.50);
}
