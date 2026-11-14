//[FRAGMENT SHADER]
#version 400

uniform sampler2D depthMap;

in vec4 vs_LightSpacePos; // from vertex shader

out vec4 fragColor;

void main()
{
	vec3 projCoords = vs_LightSpacePos.xyz / vs_LightSpacePos.w; // Perspective divide
	projCoords = projCoords * 0.5 + 0.5; // Transform to [0,1] range
	float closestDepth = texture(depthMap, projCoords.xy).r;
	float currentDepth = projCoords.z;

	// no bias needed for ground plane, since it is not shadow mapped and not self-shadowing
	fragColor = currentDepth > closestDepth
		? vec4(0.2, 0.35, 0.2, 1.0)
		: vec4(0.33, 0.5, 0.33, 1.0);
}
