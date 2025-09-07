/** Size of TFT "pixels" */
float resolution = 5.0;

/** Strength of effect */
float strength = 0.5;

void _scanline(inout vec3 color, vec2 uv)
{
    float scanline = step(1.2, mod(uv.y * iResolution.y, resolution));
    color *= max(1.0 - strength, scanline);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord)
{
    vec2 uv = fragCoord.xy / iResolution.xy;
    vec3 color = texture(iChannel0, uv).rgb;

    _scanline(color, uv);

    fragColor.xyz = color;
    fragColor.w   = 1.0;
}
