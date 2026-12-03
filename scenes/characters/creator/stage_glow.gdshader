shader_type canvas_item;

void fragment() {
	vec2 point = (UV - vec2(0.5, 0.48)) * vec2(1.0, 0.86);
	float halo = exp(-8.1 * dot(point, point));
	float shadow = 1.0 - smoothstep(0.04, 0.66, length(point));
	float grain = fract(sin(dot(floor(UV * vec2(425.0, 288.0)), vec2(12.9898, 78.233))) * 43758.54);
	COLOR = vec4(vec3(0.049, 0.086, 0.093) + vec3(0.086, 0.135, 0.125) * halo * shadow + grain * 0.009, 1.0);
}
