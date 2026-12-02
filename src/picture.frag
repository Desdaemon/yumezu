uniform vec4 surfaceColor;
uniform sampler2D tex;
uniform mat3 textureTransformation;

in vec2 uvs;
in vec2 corner;
in vec4 col;

layout (location = 0) out vec4 outColor;

void main()
{
    outColor = surfaceColor * col * texture(tex, (textureTransformation * vec3(uvs, 1.0)).xy);
    // A one-pixel ramp inside each edge, from the gradients' lengths so a turned quad is not softer.
    vec2 pixel = vec2(
        length(vec2(dFdx(corner.x), dFdy(corner.x))),
        length(vec2(dFdx(corner.y), dFdy(corner.y)))
    );
    vec2 inside = (1.0 - abs(corner)) / pixel;
    outColor.a *= clamp(min(inside.x, inside.y), 0.0, 1.0);
    outColor.rgb = color_mapping(outColor.rgb);
}
