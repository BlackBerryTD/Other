shader_type spatial;

global uniform sampler2D surface_detail : filter_linear_mipmap_anisotropic, repeat_enable;

uniform vec4 timber : source_color = vec4(0.35, 0.245, 0.174, 1.0);
uniform float spacing = 0.22;
varying vec3 local_position;
varying vec3 local_normal;

float hash(vec2 p) {
	p = fract(p * vec2(0.131, 0.1073));
	p += dot(p, p.yx + 19.19);
	return fract(p.x * p.y);
}

float noise_at(vec2 p) {
	vec2 cell = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(cell), hash(cell + vec2(1, 0)), f.x),
		mix(hash(cell + vec2(0, 1)), hash(cell + vec2(1, 1)), f.x), f.y);
}

void vertex() {
	local_position = VERTEX;
	local_normal = NORMAL;
}

void fragment() {
	vec3 axis = abs(local_normal);
	vec2 point = axis.y > max(axis.x, axis.z) ? local_position.xz :
		vec2(axis.x > axis.z ? local_position.z : local_position.x, local_position.y);
	float shifted = point.x / spacing + 0.15;
	vec2 texel = (floor(point * 32.0) + 0.5) / 32.0;
	float grain = noise_at(texel * vec2(59.0, 2.2));
	float wear = noise_at(point * vec2(6.7, 3.2));
	float fiber = sin(point.x * 91.0 + wear * 2.15 + grain * 2.6);
	float groove = smoothstep(0.008, 0.028, min(fract(shifted), 1.0 - fract(shifted)));
	float plank = 0.79 + hash(vec2(floor(shifted), 7.7)) * 0.34;
	ALBEDO = timber.rgb * plank * (0.82 + wear * 0.22 + grain * 0.08 + fiber * 0.06);
	ALBEDO *= mix(0.78, 1.21, texture(surface_detail, point * vec2(0.62, 0.37)).g);
	ALBEDO *= mix(0.43, 1.0, groove);
	ROUGHNESS = 0.91 - wear * 0.17;
}
