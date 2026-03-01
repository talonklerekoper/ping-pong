shader_type canvas_item;

uniform sampler2D gradient;
uniform float t;

void fragment() {
	float gradient_sample = texture(gradient, UV).r;
	if (gradient_sample > t) {
		COLOR.a = 0.0;
	}
}
