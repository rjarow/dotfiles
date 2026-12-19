// archival-medium.glsl
// noticeable CRT effect: light + gentle screen curvature + stronger vignette.
// keeps text sharp — no chromatic aberration. corners feel like a real screen.

vec2 curve(vec2 uv) {
    uv = (uv - 0.5) * 2.0;
    uv *= 1.02;
    uv.x *= 1.0 + pow(abs(uv.y) / 10.0, 2.0);
    uv.y *= 1.0 + pow(abs(uv.x) / 9.0, 2.0);
    uv = (uv * 0.5) + 0.5;
    return uv;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    vec2 cuv = curve(uv);

    // black mask outside curved area = rounded screen edges
    if (cuv.x < 0.0 || cuv.x > 1.0 || cuv.y < 0.0 || cuv.y > 1.0) {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }

    vec4 col = texture(iChannel0, cuv);

    // pronounced scanlines (10% dim every other row)
    float scan = mod(fragCoord.y, 2.0) < 1.0 ? 0.90 : 1.0;
    col.rgb *= scan;

    // phosphor bloom from bright neighbors
    vec2 px = 1.5 / iResolution.xy;
    vec3 sum = vec3(0.0);
    sum += texture(iChannel0, cuv + vec2( px.x,  0.0)).rgb;
    sum += texture(iChannel0, cuv + vec2(-px.x,  0.0)).rgb;
    sum += texture(iChannel0, cuv + vec2( 0.0,  px.y)).rgb;
    sum += texture(iChannel0, cuv + vec2( 0.0, -px.y)).rgb;
    sum *= 0.25;

    float bright = max(0.0, max(sum.r, max(sum.g, sum.b)) - 0.5);
    col.rgb += sum * bright * 0.55;

    // stronger vignette than light — definite corner darkening
    vec2 vig = cuv - 0.5;
    col.rgb *= 1.0 - dot(vig, vig) * 0.6;

    fragColor = vec4(col.rgb, 1.0);
}
