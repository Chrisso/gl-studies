//[VERTEX SHADER]
#version 400

uniform mat4 projection;
uniform mat4 view;
uniform float groundOffset = -22.0;

const vec3 positions[4] = vec3[](
    vec3(-24.0, 0.0, -24.0), // Bottom-left
    vec3( 24.0, 0.0, -24.0), // Bottom-right
    vec3(-24.0, 0.0,  24.0), // Top-left
    vec3( 24.0, 0.0,  24.0)  // Top-right
);

void main()
{
    vec4 P = vec4(positions[gl_VertexID], 1.0);
    P.y = groundOffset;
	gl_Position = projection * view * P;
}
