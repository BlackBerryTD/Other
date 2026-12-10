shader_type spatial;

global uniform sampler2D surface_detail : filter_linear_mipmap_anisotropic, repeat_enable;

varying vec3 local_position;
varying vec3 local_normal;


void vertex() {
	local_position = VERTEX;
	local_normal = NORMAL;
}

void fragment() {
	vec3 axis = abs(local_normal);
	vec2 surface_uv = axis.y > max(axis.x, axis.z) ? local_position.xz :
		vec2(axis.x > axis.z ? local_position.z : local_position.x, local_position.y);
	float weave = texture(surface_detail, surface_uv * 0.72).a;
	ALBEDO = COLOR.rgb * mix(0.82, 1.18, weave);
	ROUGHNESS = 0.9;
}
