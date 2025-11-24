shader_type spatial;

uniform float outline_size = 0.03;
uniform vec4 outline_color: source_color = vec4(0,0,0,1);

render_mode cull_front;

void vertex() {
    VERTEX += NORMAL * outline_size;
}

void fragment() {
    ALBEDO = outline_color.rgb;
    ALPHA = outline_color.a;
}
