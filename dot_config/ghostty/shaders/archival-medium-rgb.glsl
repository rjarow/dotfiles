// archival-medium-rgb.glsl
// medium + chromatic aberration (RGB channel split).
// gives bright text a slight cyan-magenta fringe — classic CRT signal feel.
// tuned lighter than full CRT so text stays mostly sharp.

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

    if (cuv.x < 0.0 || cuv.x > 1.0 || cuv.y < 0.0 || cuv.y > 1.0) {
        fragColor = vec4(0.0, 0.0, 0.0, 1.0);
        return;
    }

    // chromatic aberration — split R and B channels horizontally
    // dial line: 0.0008 = subtle, 0.0012 = original CRT, 0.0025 = vintage
    float ca = 0.0005;
    vec3 col;
    col.r = texture(iChannel0, vec2(cuv.x + ca, cuv.y)).r;
    col.g = texture(iChannel0, cuv).g;
    col.b = texture(iChannel0, vec2(cuv.x - ca, cuv.y)).b;

    // scanlines
    float scan = mod(fragCoord.y, 2.0) < 1.0 ? 0.90 : 1.0;
    col *= scan;

    // phosphor bloom
    vec2 px = 1.5 / iResolution.xy;
    vec3 sum = vec3(0.0);
    sum += texture(iChannel0, cuv + vec2( px.x,  0.0)).rgb;
    sum += texture(iChannel0, cuv + vec2(-px.x,  0.0)).rgb;
    sum += texture(iChannel0, cuv + vec2( 0.0,  px.y)).rgb;
    sum += texture(iChannel0, cuv + vec2( 0.0, -px.y)).rgb;
    sum *= 0.25;
    float bright = max(0.0, max(sum.r, max(sum.g, sum.b)) - 0.5);
    col += sum * bright * 0.55;

    // vignette
    vec2 vig = cuv - 0.5;
    col *= 1.0 - dot(vig, vig) * 0.6;

    fragColor = vec4(col, 1.0);
}
