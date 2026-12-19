// archival-cursor-trail.glsl
// cursor leaves a soft phosphor streak when it moves, decaying over ~150ms.
// drawn as a capsule between previous and current positions, fading with eased progress.
// mood: "the phosphor takes a beat to catch up".

const float DURATION = 0.15; // seconds for trail to fully fade

// distance from a point to a line segment, used for capsule SDF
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

    // 0 at move, 1 after DURATION
    float progress = clamp((iTime - iTimeCursorChange) / DURATION, 0.0, 1.0);

    // ease-out cubic for fade
    float fade = 1.0 - pow(progress, 3.0);

    // capsule width = cursor width
    float capsuleRadius = iCurrentCursor.z * 0.5;

    // distance from this fragment to the segment between previous and current cursor
    float dSeg = sdSegment(fragCoord, prevCenter, currCenter);

    // soft edge falloff inside capsule
    float trail = 1.0 - smoothstep(capsuleRadius * 0.6, capsuleRadius * 1.6, dSeg);
    trail *= fade;

    // additive amber phosphor trail
    col.rgb += iCurrentCursorColor.rgb * trail * 0.5;

    fragColor = col;
}
