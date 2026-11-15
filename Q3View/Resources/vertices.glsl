//[VERTEX SHADER]
#version 400

uniform mat4 projection;
uniform mat4 view;
uniform mat4 model;
uniform mat4 lightSpace;

uniform vec3 light = vec3(-50.0, 100.0, 75.0);
uniform vec3 eye = vec3(0.0, 0.0, 75.0);

layout (location=0) in vec3 position;
layout (location=1) in vec3 normal;
layout (location=2) in vec2 texcoord;

out vec3 vs_N;
out vec3 vs_L;
out vec3 vs_V;

out vec2 vs_TexCoord;
out vec4 vs_LightSpacePos;

void main()
{
	vec4 P = model * vec4(position, 1.0);

	vs_N = mat3(model) * normal; // normal in world space
	vs_L = light - P.xyz; // light in world space
	vs_V = eye - P.xyz; // view vector in world space

	vs_TexCoord = texcoord;
	vs_LightSpacePos = lightSpace * P;
	gl_Position = projection * view * P;
}
