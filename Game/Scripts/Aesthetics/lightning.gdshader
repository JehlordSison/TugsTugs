shader_type canvas_item;

uniform vec4 glow_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float glow_intensity : hint_range(0.0, 10.0) = 3.0;
uniform float glow_range : hint_range(1.0, 30.0) = 12.0;

void fragment() {
    vec4 tex_color = texture(TEXTURE, UV);

    // Create smooth glow by sampling multiple layers at different distances
    float glow = 0.0;
    int samples = 32; // More samples = smoother glow

    for (int i = 0; i < samples; i++) {
        float angle = float(i) * 6.28318 / float(samples);

        // Sample at multiple distances for smooth gradient
        for (float dist = 1.0; dist <= 4.0; dist += 1.0) {
            vec2 offset = vec2(cos(angle), sin(angle)) * TEXTURE_PIXEL_SIZE * glow_range * (dist / 4.0);
            float sample_alpha = texture(TEXTURE, UV + offset).a;

            // Apply falloff based on distance
            float falloff = 1.0 - (dist / 4.0);
            glow += sample_alpha * falloff;
        }
    }

    // Normalize and smooth the glow
    glow = glow / float(samples * 4);
    glow = smoothstep(0.0, 1.0, glow);

    // Create smooth glow layer
    vec4 glow_layer = vec4(glow_color.rgb, glow * glow_intensity);

    // Blend: smooth glow behind, original sprite on top
    COLOR = mix(glow_layer, tex_color, tex_color.a);
}