// A picture on an instanced square from (-1, -1) to (1, 1); `corner` carries that square to
// `picture.frag`, which fades its edge.
uniform mat4 viewProjection;
in vec3 position;
in vec4 row1;
in vec4 row2;
in vec4 row3;
in vec2 uv_coordinates;

#ifdef USE_INSTANCE_TEXTURE_TRANSFORMATION
in vec3 tex_transform_row1;
in vec3 tex_transform_row2;
#endif

#ifdef USE_INSTANCE_COLORS
in vec4 instance_color;
#endif

out vec2 uvs;
out vec2 corner;
out vec4 col;

void main()
{
    mat4 transform;
    transform[0] = vec4(row1.x, row2.x, row3.x, 0.0);
    transform[1] = vec4(row1.y, row2.y, row3.y, 0.0);
    transform[2] = vec4(row1.z, row2.z, row3.z, 0.0);
    transform[3] = vec4(row1.w, row2.w, row3.w, 1.0);
    gl_Position = viewProjection * transform * vec4(position, 1.0);
    corner = position.xy;

#ifdef USE_INSTANCE_TEXTURE_TRANSFORMATION
    mat3 texTransform;
    texTransform[0] = vec3(tex_transform_row1.x, tex_transform_row2.x, 0.0);
    texTransform[1] = vec3(tex_transform_row1.y, tex_transform_row2.y, 0.0);
    texTransform[2] = vec3(tex_transform_row1.z, tex_transform_row2.z, 1.0);
    uvs = (texTransform * vec3(uv_coordinates, 1.0)).xy;
#else
    uvs = uv_coordinates;
#endif

    col = vec4(1.0);
#ifdef USE_INSTANCE_COLORS
    col *= instance_color;
#endif
}
