//[FRAGMENT SHADER]
#version 400

uniform sampler2D tex;
uniform bool wireframe;

in vec3 vs_N;
in vec3 vs_L;
in vec3 vs_V;

in vec2 vs_TexCoord; // from vertex shader

out vec4 fragColor;

void main()
{
	if (wireframe)
	{
		fragColor = vec4(0.0, 1.0, 0.0, 1.0);
	}
	else
	{
		vec3 N = normalize(vs_N);
		vec3 L = normalize(vs_L);
		vec3 V = normalize(vs_V);
		vec3 H = normalize(L + V);

		vec3 ambient = vec3(0.5);
		vec3 diffuse = max(dot(N, L), 0.0) * vec3(0.5);
		vec3 specular = pow(max(dot(N, H), 0.0), 32.0) * vec3(0.5);
		vec3 lighted =  (ambient + diffuse + specular) * texture(tex, vs_TexCoord).rgb;

		fragColor = vec4(lighted, 1.0);
	}
}
