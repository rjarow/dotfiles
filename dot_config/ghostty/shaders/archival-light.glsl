// archival-light.glsl
// goldilocks: visibly CRT but text stays sharp.
// effects: pronounced scanlines + bright-pixel bloom + gentle vignette.
// no curvature, no chromatic aberration — text edges remain crisp.

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    vec4 col = texture(iChannel0, uv);

    // pronounced scanlines — every other pixel row 10% darker
    float scan = mod(fragCoord.y, 2.0) < 1.0 ? 0.90 : 1.0;
    col.rgb *= scan;

    // phosphor bloom — bright pixels glow into neighbors
    vec2 px = 1.5 / iResolution.xy;
    vec3 sum = vec3(0.0);
    sum += texture(iChannel0, uv + vec2( px.x,  0.0)).rgb;
    sum += texture(iChannel0, uv + vec2(-px.x,  0.0)).rgb;
    sum += texture(iChannel0, uv + vec2( 0.0,  px.y)).rgb;
    sum += texture(iChannel0, uv + vec2( 0.0, -px.y)).rgb;
    sum *= 0.25;

    float bright = max(0.0, max(sum.r, max(sum.g, sum.b)) - 0.5);
    col.rgb += sum * bright * 0.55;

    // gentle vignette — corners darken slightly
    vec2 vig = uv - 0.5;
    col.rgb *= 1.0 - dot(vig, vig) * 0.3;

    fragColor = vec4(col.rgb, 1.0);
}
