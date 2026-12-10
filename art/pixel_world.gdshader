shader_type canvas_item;
render_mode unshaded;

uniform sampler2D world_screen : hint_screen_texture, filter_nearest, repeat_disable;

void fragment() {
	vec2 resolution = 1.0 / SCREEN_PIXEL_SIZE;
	float block = max(1.0, floor(resolution.y / 720.0 + 0.5));
	vec2 grid = max(floor(resolution / block), vec2(1.0));
	vec2 texel = (floor(SCREEN_UV * grid) + 0.5) / grid;
	vec3 color = texture(world_screen, texel).rgb;
	vec3 indexed = floor(color * 39.0 + 0.5) / 39.0;
	vec3 native_color = texture(world_screen, SCREEN_UV).rgb;
	COLOR = vec4(mix(native_color, indexed, 0.30), 1.0);
}
