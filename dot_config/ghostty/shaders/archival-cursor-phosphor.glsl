// archival-cursor-phosphor.glsl
// signature archival cursor: glow at rest + phosphor decay trail when moved.
// combines archival-cursor-glow + archival-cursor-trail with stronger character.
// the cursor "burns" the phosphor briefly, fades over ~200ms.

const float DURATION = 0.20;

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

    // --- glow at rest ---
    float distToCursor = distance(fragCoord, currCenter);
    float glowRadius = iCurrentCursor.w * 2.2;
    float glow = 1.0 - smoothstep(0.0, glowRadius, distToCursor);
    glow *= 0.55 + 0.15 * sin(iTime * 1.8);
    col.rgb += iCurrentCursorColor.rgb * glow * 0.35;

    // --- decay trail ---
    float progress = clamp((iTime - iTimeCursorChange) / DURATION, 0.0, 1.0);
    // ease-out quart — slow start, snappy finish
    float fade = 1.0 - pow(progress, 4.0);

    float capsuleRadius = iCurrentCursor.z * 0.55;
    float dSeg = sdSegment(fragCoord, prevCenter, currCenter);
    float trail = 1.0 - smoothstep(capsuleRadius * 0.5, capsuleRadius * 1.8, dSeg);
    trail *= fade;

    // trail color: warm afterglow, slightly hotter than cursor color
    vec3 trailColor = iCurrentCursorColor.rgb * vec3(1.0, 0.85, 0.5);
    col.rgb += trailColor * trail * 0.65;

    fragColor = col;
}
