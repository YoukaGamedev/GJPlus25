shader_type spatial;

uniform vec3 color_shallow : source_color = vec3(0.0, 0.4, 0.7);
uniform vec3 color_deep : source_color = vec3(0.0, 0.1, 0.3);
uniform float water_depth : hint_range(0.1, 50.0) = 5.0;

uniform float wave_speed = 0.2;
uniform float wave_height = 0.3;
uniform float wave_scale = 4.0;

uniform sampler2D normal_map1 : hint_normal;
uniform sampler2D normal_map2 : hint_normal;
uniform float normal_mix = 0.5;

uniform float fresnel_power = 5.0;
uniform float reflection_strength = 0.5;

void vertex() {
    // menggerakkan vertex plane untuk gelombang
    // hitung posisi gelombang berdasarkan UV + waktu
    vec2 uv = UV * wave_scale;
    float wave = sin((uv.x + TIME * wave_speed) * 2.0 * PI) * 
                 sin((uv.y + TIME * wave_speed * 0.7) * 2.0 * PI);
    VERTEX.y += wave * wave_height;
}

void fragment() {
    // normal dari kedua normal map
    vec3 n1 = texture(normal_map1, UV * wave_scale + vec2(TIME * 0.1, TIME * 0.1)).rgb * 2.0 - 1.0;
    vec3 n2 = texture(normal_map2, UV * wave_scale * 0.5 - vec2(TIME * 0.07, TIME * 0.15)).rgb * 2.0 - 1.0;
    vec3 normal = normalize(mix(n1, n2, normal_mix));

    // warna berdasarkan kedalaman (depth fade)
    // kira-kira menghitung seberapa "dalam" air
    float depth_factor = clamp(VERTEX.y / water_depth, 0.0, 1.0);
    vec3 water_color = mix(color_shallow, color_deep, depth_factor);

    // Fresnel untuk efek pantulan di tepi
    float fresnel = pow(1.0 - dot(NORMAL, normalize(-VIEW)), fresnel_power);

    ALBEDO = water_color;
    NORMAL = normal;
    ROUGHNESS = 1.0 - reflection_strength * fresnel;
    METALLIC = 0.0;
    EMISSION = water_color * 0.2 * fresnel; // bisa dipakai supaya tepi air lebih terang
    ALPHA = 0.8; // transparansi air (atur sesuai kebutuhan)
}
