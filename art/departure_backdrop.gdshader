shader_type canvas_item;

float band(float distance_to_line, float width) {
	return 1.0 - smoothstep(width * 0.4, width, abs(distance_to_line));
}

void fragment() {
	vec2 ratio = vec2(SCREEN_PIXEL_SIZE.y / SCREEN_PIXEL_SIZE.x, 1.0);
	vec2 p = (UV - vec2(0.5, 0.47)) * ratio;
	float r = length(p);
	float a = atan(p.y, p.x);
	float swell = sin(p.x * 22.0 + p.y * 28.0 + TIME * 0.38 + sin(p.x * 12.0 - p.y * 13.0) * 2.2);
	float mist = smoothstep(-0.2, 0.9, swell) * smoothstep(0.04, 0.73, r);
	vec3 color = mix(vec3(0.065, 0.091, 0.106), vec3(0.020, 0.028, 0.037), smoothstep(0.17, 0.86, r));
	color += vec3(0.018, 0.038, 0.045) * mist;
	float engrave = band(r - 0.354, 0.0016) + band(r - 0.341, 0.0012) * 0.65;
	engrave += band(sin(a * 24.0), 0.047) * step(0.319, r) * (1.0 - step(0.338, r)) * 0.8;
	color = mix(color, vec3(0.29, 0.24, 0.16), clamp(engrave * 0.5, 0.0, 0.7));
	COLOR = vec4(color, 1.0);
}
