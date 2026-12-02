#ifdef DASHED
uniform float dashLength;
uniform float dashPeriod;
uniform float dashPhase;
in vec2 uvs;
#endif

in float strip_offset;
in float core_extent;

in vec4 col;

layout (location = 0) out vec4 outColor;

void main()
{
#ifdef DASHED
    // Discarded, since a gap must write no depth either.
    if (mod(uvs.x - dashPhase, dashPeriod) > dashLength) {
        discard;
    }
#endif
    // Already linear: instance colors are converted on upload.
    outColor = col;
    // A one-pixel ramp centred on the core's edge; the gradient's length, not `fwidth`, so
    // diagonal strips are not softer.
    float pixel = length(vec2(dFdx(strip_offset), dFdy(strip_offset)));
    outColor.a *= clamp((core_extent - abs(strip_offset)) / pixel + 0.5, 0.0, 1.0);
    outColor.rgb = color_mapping(outColor.rgb);
}
