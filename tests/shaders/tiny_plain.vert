#version 450
// The same tiny triangle as tiny.vert, but with no push constants or descriptors. This is the
// command/draw-packet baseline for the draws microbench.
layout(location = 0) flat out vec4 color;
const vec2 pos[3] = vec2[](vec2(0.0, 0.0), vec2(0.02, 0.0), vec2(0.0, 0.02));

void main()
{
    gl_Position = vec4(pos[gl_VertexIndex], 0.0, 1.0);
    color = vec4(0.0, 0.5, 0.0, 1.0);
}
