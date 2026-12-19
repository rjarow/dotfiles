// archival-crt.glsl
// moderate CRT: barrel curvature + scanlines + vignette + slight chromatic aberration.
// noticeable but readable. good for screenshots and "feeling the theme".

vec2 curve(vec2 uv) {
    uv = (uv - 0.5) * 2.0;
    uv *= 1.04;
    uv.x *= 1.0 + pow(abs(uv.y) / 6.0, 2.0);
    uv.y *= 1.0 + pow(abs(uv.x) / 5.0, 2.0);
    uv = (uv * 0.5) + 0.5;
    return uv;
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord.xy / iResolution.xy;
    vec2 cuv = curve(uv);

    // mask outside curved area to black (so corners look like a rounded screen)
    if (cuv.x < 0.0 || cuv.x > 1.0 || cuv.y < 0.0 || cuv.y > 1.0) {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }

    // chromatic aberration — split RGB channels horizontally
    float ca = 0.0012;
    vec3 col;
    col.r = texture(iChannel0, vec2(cuv.x + ca, cuv.y)).r;
    col.g = texture(iChannel0, cuv).g;
    col.b = texture(iChannel0, vec2(cuv.x - ca, cuv.y)).b;

    // scanlines — sinusoidal banding tied to physical pixel rows
    float scan = sin(cuv.y * iResolution.y * 1.5) * 0.05;
    col -= scan;

    // phosphor glow from bright neighbors
    vec2 px = 1.5 / iResolution.xy;
    vec3 bloom = vec3(0.0);
    bloom += texture(iChannel0, cuv + vec2( px.x,  0.0)).rgb;
    bloom += texture(iChannel0, cuv + vec2(-px.x,  0.0)).rgb;
    bloom += texture(iChannel0, cuv + vec2( 0.0,  px.y)).rgb;
    bloom += texture(iChannel0, cuv + vec2( 0.0, -px.y)).rgb;
    bloom *= 0.25;
    float bright = max(0.0, max(bloom.r, max(bloom.g, bloom.b)) - 0.5);
    col += bloom * bright * 0.45;

    // vignette — corners darken
    vec2 vig = cuv - 0.5;
    col *= 1.0 - dot(vig, vig) * 0.7;

    fragColor = vec4(col, 1.0);
}
