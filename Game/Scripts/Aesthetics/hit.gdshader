shader_type canvas_item;

uniform float white_amount : hint_range(0.0, 1.0) = 1.0;

void fragment() {
    vec4 tex_color = texture(TEXTURE, UV);

    // Mix original color with white based on white_amount
    vec3 white = vec3(1.0, 1.0, 1.0);
    COLOR.rgb = mix(tex_color.rgb, white, white_amount);
    COLOR.a = tex_color.a;
}