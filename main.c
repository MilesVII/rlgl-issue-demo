#include "raylib.h"

#include "rlgl.h"

int main(void)
{
	InitWindow(200, 200, "");
	SetTargetFPS(60);

	Texture tex0 = LoadTexture("a.png");
	Texture tex1 = LoadTexture("b.png");

	Vector2 vx0[4] = {
		{ 50.0f, 75.0f },
		{ 50.0f, 125.0f },
		{ 100.0f, 125.0f },
		{ 100.0f, 75.0f }
	};
	Vector2 vx1[4] = {
		{ 100.0f, 75.0f },
		{ 100.0f, 125.0f },
		{ 150.0f, 125.0f },
		{ 150.0f, 75.0f }
	};
	Vector2 uv[4] = {
		{ 0.0f, 0.0f },
		{ 0.0f, 1.0f },
		{ 1.0f, 1.0f },
		{ 1.0f, 0.0f }
	};
	int indexes[6] = { 1, 2, 0, 2, 3, 0 };

	while (!WindowShouldClose())    // Detect window close button or ESC key
	{
		BeginDrawing();
			ClearBackground(RAYWHITE);
			
			// tile 0
			rlBegin(RL_TRIANGLES);

				rlSetTexture(tex0.id);
				rlColor4ub(255, 255, 255, 255);
				for (int i = 0; i < 6; ++i) {
					int ix = indexes[i];
					rlTexCoord2f(uv[ix].x, uv[ix].y);
					rlVertex2f(vx0[ix].x, vx0[ix].y);
				}
			rlEnd();
			rlSetTexture(0);

			// tile 1
			rlBegin(RL_TRIANGLES);

				rlSetTexture(tex1.id);
				rlColor4ub(255, 255, 255, 255);
				for (int i = 0; i < 6; ++i) {
					int ix = indexes[i];
					rlTexCoord2f(uv[ix].x, uv[ix].y);
					rlVertex2f(vx1[ix].x, vx1[ix].y);
				}
			rlEnd();
			rlSetTexture(0);
		EndDrawing();
	}

	UnloadTexture(tex0);
	UnloadTexture(tex1);

	CloseWindow();
	return 0;
}
