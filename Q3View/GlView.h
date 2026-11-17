#pragma once

#include "Q3Model.h"

class CGlView : public CWindowImpl<CGlView>
{
private:
	HDC      m_hDC = NULL;
	HGLRC    m_hRC = NULL;
	Q3Model *m_pModel = nullptr;

	glm::mat4 m_matProjection;
	glm::mat4 m_matView;
	glm::mat4 m_matModel;
	glm::ivec2 m_vecViewport;

	std::unique_ptr<CShadowMap> m_pShadowMap;
	std::unique_ptr<CShaderProgram> m_pGroundShader;
	GLfloat m_GroundOffset = 0.0f;
	GLuint m_EmptyGroundVertexArray = 0;

public:
	CGlView();
	~CGlView();

	void Render(float time);
	void Load(LPCTSTR szFile);
	void SetAnimation(int id);
	void SetRenderMode(RenderMode val);

	int OnCreate(CREATESTRUCT *lpcs);
	void OnDestroy();
	void OnSize(UINT nType, CSize size);

	void OnDebugMessage(
		GLenum source, GLenum type, GLuint id,
		GLenum severity, LPCTSTR szMsg) const;

	DECLARE_WND_CLASS_EX(NULL, CS_OWNDC, COLOR_BACKGROUND)

	BEGIN_MSG_MAP_EX(CGlView)
		MSG_WM_CREATE(OnCreate)
		MSG_WM_DESTROY(OnDestroy)
		MSG_WM_SIZE(OnSize)
	END_MSG_MAP()
};
