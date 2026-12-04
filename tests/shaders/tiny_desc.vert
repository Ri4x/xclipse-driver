#version 450
// The tiny draw with one storage-buffer descriptor. The value is consumed by both position and
// color so the descriptor load cannot be optimized away.
layout(std430, set = 0, binding = 0) readonly buffer Data { vec4 value; } data;
layout(location = 0) flat out vec4 color;
const vec2 pos[3] = vec2[](vec2(0.0, 0.0), vec2(0.02, 0.0), vec2(0.0, 0.02));

void main()
{
    vec4 value = data.value;
    gl_Position = vec4(pos[gl_VertexIndex] + value.xy, 0.0, 1.0);
    color = vec4(value.zw, 0.0, 1.0);
}
