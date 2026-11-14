//[VERTEX SHADER]
#version 400

uniform mat4 projection;
uniform mat4 view;
uniform mat4 lightSpace;
uniform float groundScale = 50.0;
uniform float groundOffset = -22.0;

const vec3 positions[4] = vec3[](
    vec3(-1.0, 0.0, -1.0), // Bottom-left
    vec3( 1.0, 0.0, -1.0), // Bottom-right
    vec3(-1.0, 0.0,  1.0), // Top-left
    vec3( 1.0, 0.0,  1.0)  // Top-right
);

out vec4 vs_LightSpacePos;

void main()
{
    vec4 P = vec4(positions[gl_VertexID], 1.0);
    P.x = P.x * groundScale;
    P.y = groundOffset;
    P.z = P.z * groundScale;

    vs_LightSpacePos = lightSpace * P;
	gl_Position = projection * view * P;
}
