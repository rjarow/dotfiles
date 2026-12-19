// archival-cursor-soft.glsl
// hint of CRT character on the cursor — quiet halo, slight breathing, brief trail.
// every effect dialed to "you'd notice if it disappeared, ignorable while working".

const float DURATION = 0.15;

float sdSegment(vec2 p, vec2 a, vec2 b) {
    vec2 pa = p - a;
    vec2 ba = b - a;
    float h = clamp(dot(pa, ba) / dot(ba, ba), 0.0, 1.0);
    return length(pa - ba * h);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec4 col = texture(iChannel0, fragCoord.xy / iResolution.xy);

    vec2 currCenter = vec2(
        iCurrentCursor.x + iCurrentCursor.z * 0.5,
        iCurrentCursor.y - iCurrentCursor.w * 0.5
    );
    vec2 prevCenter = vec2(
        iPreviousCursor.x + iPreviousCursor.z * 0.5,
        iPreviousCursor.y - iPreviousCursor.w * 0.5
    );

    // --- soft halo with very slight breathing ---
    float distToCursor = distance(fragCoord, currCenter);
    float glowRadius = iCurrentCursor.w * 1.2;
    float glow = 1.0 - smoothstep(0.0, glowRadius, distToCursor);
    // breathing: 0.85 → 1.0 over ~3s cycle (very subtle modulation)
    float breath = 0.92 + 0.08 * sin(iTime * 1.4);
    glow *= breath;
    col.rgb += iCurrentCursorColor.rgb * glow * 0.12;

    // --- brief decay trail ---
    float progress = clamp((iTime - iTimeCursorChange) / DURATION, 0.0, 1.0);
    float fade = 1.0 - pow(progress, 3.0);

    float capsuleRadius = iCurrentCursor.z * 0.45;
    float dSeg = sdSegment(fragCoord, prevCenter, currCenter);
    float trail = 1.0 - smoothstep(capsuleRadius * 0.4, capsuleRadius * 1.6, dSeg);
    trail *= fade;

    col.rgb += iCurrentCursorColor.rgb * trail * 0.28;

    fragColor = col;
}
