// archival-cursor-glow.glsl
// minimal phosphor halo around the cursor — barely-there glow.
// no pulse, no trail, just a soft warm aura.

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec4 col = texture(iChannel0, fragCoord.xy / iResolution.xy);

    vec2 cursorCenter = vec2(
        iCurrentCursor.x + iCurrentCursor.z * 0.5,
        iCurrentCursor.y - iCurrentCursor.w * 0.5
    );

    float dist = distance(fragCoord, cursorCenter);

    // tighter radius — 1.3x cursor height (was 2.0)
    float radius = iCurrentCursor.w * 1.3;

    // soft falloff
    float glow = 1.0 - smoothstep(0.0, radius, dist);

    // additive blend — quiet 0.18 intensity (was 0.35 with breathing pulse)
    col.rgb += iCurrentCursorColor.rgb * glow * 0.18;

    fragColor = col;
}
