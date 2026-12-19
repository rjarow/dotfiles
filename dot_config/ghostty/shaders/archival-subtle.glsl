// archival-subtle.glsl
// daily-driver compatible: hint of CRT without sacrificing legibility.
// effects: gentle scanlines + soft phosphor bloom on bright pixels.

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    vec4 col = texture(iChannel0, uv);

    // gentle scanlines — every other pixel row dimmed 4%
    float scan = mod(fragCoord.y, 2.0) < 1.0 ? 0.96 : 1.0;
    col.rgb *= scan;

    // soft bloom: average neighbors, only bright pixels glow
    vec2 px = 1.5 / iResolution.xy;
    vec3 sum = vec3(0.0);
    sum += texture(iChannel0, uv + vec2( px.x,  0.0)).rgb;
    sum += texture(iChannel0, uv + vec2(-px.x,  0.0)).rgb;
    sum += texture(iChannel0, uv + vec2( 0.0,  px.y)).rgb;
    sum += texture(iChannel0, uv + vec2( 0.0, -px.y)).rgb;
    sum *= 0.25;

    float bright = max(0.0, max(sum.r, max(sum.g, sum.b)) - 0.6);
    col.rgb += sum * bright * 0.35;

    fragColor = vec4(col.rgb, 1.0);
}
