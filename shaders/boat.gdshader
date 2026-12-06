shader_type canvas_item;

uniform float bob_amount = 30.0;
uniform float bob_speed = 5.0;
uniform float tilt_amount = 0.025;

void vertex() {
	VERTEX.y += sin(TIME * bob_speed) * bob_amount;
	VERTEX.x += cos(TIME * bob_speed * 0.7) * 1.0;
}

void fragment() {
	COLOR = texture(TEXTURE, UV);
}