
shader_type canvas_item;

uniform sampler2D screen_texture :
	hint_screen_texture, repeat_disable, filter_linear;

uniform float contrast : hint_range(0.5, 3.0) = 1.8;
uniform float brightness : hint_range(-0.5, 0.5) = 0.0;
uniform float thermal_gamma : hint_range(0.5, 3.0) = 2.2;
uniform float shadow_lift : hint_range(0.0, 0.3) = 0.08;
uniform float vignette_strength : hint_range(0.0, 1.0) = 0.35;

void fragment() {
	vec3 scene = texture(screen_texture, SCREEN_UV).rgb;

	// Convert image to thermal-style grayscale.
	float luminance = dot(
		scene,
		vec3(0.299, 0.587, 0.114)
	);

	luminance = (luminance - 0.5) * contrast + 0.5;
	luminance = clamp(luminance + brightness, 0.0, 1.0);

	// Darken midtones while preserving bright targets.
	luminance = pow(luminance, thermal_gamma);
	luminance = max(luminance, shadow_lift);

	// Darken edges.
	vec2 centered_uv = SCREEN_UV - vec2(0.5);
	float vignette = 1.0 -
		dot(centered_uv, centered_uv) * vignette_strength;

	luminance *= vignette;

	// White-hot thermal display.
	COLOR = vec4(vec3(luminance), 1.0);
}
