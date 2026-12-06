shader_type canvas_item;

uniform float speed = 0.234;
uniform float wave_strength = 0.003;
uniform float wave_frequency = 20.0;
uniform float wave_speed = 1.5;

void fragment() {
	vec2 uv = UV;
	uv.y = fract(uv.y - TIME * speed);
	
	uv.x += sin(uv.y * wave_frequency + TIME * wave_speed) * wave_strength;
	uv.x += sin(uv.y * 15.0 - TIME * 1.8) * wave_strength * 0.5;
	
	COLOR = texture(TEXTURE, uv);
	}