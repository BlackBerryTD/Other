shader_type spatial;
render_mode cull_disabled;

uniform vec3 focus_world;
uniform vec3 view_direction = vec3(0.57735);
uniform float reveal_radius = 1.25;

varying vec3 world_position;

float screen_noise(vec2 pixel) {
	return fract(52.9829189 * fract(dot(floor(pixel), vec2(0.06711056, 0.00583715))));
}

void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	vec3 offset = world_position - focus_world;
	vec3 toward_camera = normalize(view_direction);
	float depth = dot(offset, toward_camera);
	float screen_distance = length(offset - toward_camera * depth);
	float footprint = 1.0 - smoothstep(reveal_radius * 0.78, reveal_radius * 1.15, screen_distance);
	float in_front = smoothstep(0.10, 0.56, depth) * (1.0 - smoothstep(8.0, 11.0, depth));
	if (screen_noise(FRAGCOORD.xy) < footprint * in_front) {
		discard;
	}
	float freckles = fract(sin(dot(floor(world_position * 29.0), vec3(12.9898, 78.233, 37.719))) * 43758.5453);
	float grain = 0.76 + 0.24 * screen_noise(world_position.xz * 19.0 + world_position.y * 8.0);
	ALBEDO = COLOR.rgb * mix(1.0, grain + 0.20 * freckles, UV.x * 0.62);
	ROUGHNESS = 0.91;
}
