// archival-vintage.glsl
// full retro: heavy curvature, strong scanlines, RGB phosphor pattern,
// warm color tint, heavy vignette, slow flicker. for screenshots and vibing.
// not recommended for daily work — text legibility takes a hit.

vec2 curve(vec2 uv) {
    uv = (uv - 0.5) * 2.0;
    uv *= 1.08;
    uv.x *= 1.0 + pow(abs(uv.y) / 4.0, 2.0);
    uv.y *= 1.0 + pow(abs(uv.x) / 3.5, 2.0);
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

    // heavier chromatic aberration
    float ca = 0.0025;
    vec3 col;
    col.r = texture(iChannel0, vec2(cuv.x + ca, cuv.y)).r;
    col.g = texture(iChannel0, cuv).g;
    col.b = texture(iChannel0, vec2(cuv.x - ca, cuv.y)).b;

    // pronounced scanlines
    float scan = sin(cuv.y * iResolution.y * 1.8) * 0.12;
    col -= scan;

    // RGB phosphor mask — every 3 pixels horizontally cycles R, G, B
    float phosphor = mod(fragCoord.x, 3.0);
    if      (phosphor < 1.0) col *= vec3(1.10, 0.95, 0.95);
    else if (phosphor < 2.0) col *= vec3(0.95, 1.10, 0.95);
    else                     col *= vec3(0.95, 0.95, 1.10);

    // bloom for hot pixels
    vec2 px = 2.0 / iResolution.xy;
    vec3 bloom = vec3(0.0);
    bloom += texture(iChannel0, cuv + vec2( px.x,  0.0)).rgb;
    bloom += texture(iChannel0, cuv + vec2(-px.x,  0.0)).rgb;
    bloom += texture(iChannel0, cuv + vec2( 0.0,  px.y)).rgb;
    bloom += texture(iChannel0, cuv + vec2( 0.0, -px.y)).rgb;
    bloom *= 0.25;
    float bright = max(0.0, max(bloom.r, max(bloom.g, bloom.b)) - 0.4);
    col += bloom * bright * 0.7;

    // slow flicker — subtle brightness modulation tied to time
    col *= 0.97 + 0.03 * sin(iTime * 8.0);

    // heavy vignette
    vec2 vig = cuv - 0.5;
    col *= 1.0 - dot(vig, vig) * 1.1;

    // warm tint — push everything slightly amber to amplify the theme
    col.r *= 1.05;
    col.b *= 0.92;

    fragColor = vec4(col, 1.0);
}
