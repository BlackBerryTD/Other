shader_type spatial;
render_mode cull_disabled;

uniform vec4 dye : source_color = vec4(0.40, 0.17, 0.13, 1.0);
uniform vec4 aged : source_color = vec4(0.18, 0.12, 0.09, 1.0);
uniform float metallic_amount : hint_range(0.0, 1.0) = 0.0;
uniform float worn_look : hint_range(0.0, 1.0) = 0.5;
uniform float rough : hint_range(0.0, 1.0) = 0.84;
varying vec3 surface_position;

float hash(vec2 p) {
	p = fract(p * vec2(0.1031, 0.11369));
	p += dot(p, p.yx + 31.32);
	return fract(p.x * p.y);
}

float noise_at(vec2 p) {
	vec2 cell = floor(p);
	vec2 blend = fract(p);
	blend = blend * blend * (3.0 - 2.0 * blend);
	return mix(mix(hash(cell), hash(cell + vec2(1, 0)), blend.x),
		mix(hash(cell + vec2(0, 1)), hash(cell + vec2(1)), blend.x), blend.y);
}

void vertex() {
	surface_position = VERTEX;
}

void fragment() {
	vec2 p = vec2(surface_position.x + surface_position.z * 0.61, surface_position.y + surface_position.z * 0.39);
	float abrasion = noise_at(p * 18.0 + vec2(5.3, 5.1));
	float fiber = noise_at(p * vec2(114.0, 87.0));
	float fade = smoothstep(0.35, 0.70, abrasion * 0.79 + fiber * 0.21) * worn_look;
	float grain = 0.93 + 0.14 * fiber;
	ALBEDO = mix(dye.rgb, aged.rgb, fade) * grain;
	METALLIC = metallic_amount * (1.0 - fade * 0.43);
	ROUGHNESS = clamp(rough + fade * 0.17 - fiber * 0.06, 0.0, 1.0);
	SPECULAR = 0.36;
}
