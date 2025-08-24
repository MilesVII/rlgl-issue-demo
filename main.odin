package main

import rl "vendor:raylib"
import rlgl "vendor:raylib/rlgl"

SIZE     := [2]f32 {  50, 50 }
ORIGIN_A := [2]f32 {  50, 75 }
ORIGIN_B := [2]f32 { 100, 75 }

main :: proc() {
	rl.SetTraceLogLevel(.WARNING)
	rl.InitWindow(200, 200, "fops")
	defer rl.CloseWindow()

	rl.SetTargetFPS(60)

	texA := rl.LoadTexture("./a.png")
	texB := rl.LoadTexture("./b.png")

	for !rl.WindowShouldClose() {
		rl.BeginDrawing()
		rl.ClearBackground(rl.WHITE)

		// the goal is to draw two textures by specifying their vertices

		buggyTriangles(texA, texB)
		// niceQuads(texA, texB)

		rl.EndDrawing()
	}
}

buggyTriangles :: proc(texA: rl.Texture2D, texB: rl.Texture2D) {
	rlgl.Begin(rlgl.TRIANGLES)
	rlgl.Color4ub(255, 255, 255, 255)
		draw(texA, ORIGIN_A, SIZE, true) // first call always works fine
		draw(texB, ORIGIN_B, SIZE, true) // the second one is always bad
	rlgl.End()
	rlgl.SetTexture(0)
	// doesn't matter how batch is managed, drawing stuff in separate begin/end pairs doesn't help
	// textures must be different to fail, but the order doesn't matter
}
niceQuads :: proc(texA: rl.Texture2D, texB: rl.Texture2D) {
	rlgl.Begin(rlgl.QUADS)
	rlgl.Color4ub(255, 255, 255, 255)
		draw(texA, ORIGIN_A, SIZE, false)
		draw(texB, ORIGIN_B, SIZE, false)
	rlgl.End()
	rlgl.SetTexture(0)
}

draw :: proc(tex: rl.Texture2D, origin: [2]f32, size: [2]f32, useTriangles: bool) {
	vertesex := [4][2]f32 {
		origin + { 0, 0 } * size,
		origin + { 0, 1 } * size,
		origin + { 1, 1 } * size,
		origin + { 1, 0 } * size
	}
	uv := [4][2]f32 {
		{ 0, 0 },
		{ 0, 1 },
		{ 1, 1 },
		{ 1, 0 }
	}

	// indices are used to pick texcoords and vertices data
	trindesex := []int {
		1, 2, 0,
		2, 3, 0
	}
	quindesex := []int {
		0, 1, 2, 3
	}

	rlgl.SetTexture(tex.id)
	for i in (useTriangles ? trindesex : quindesex) {
		rlgl.TexCoord2f(uv[i].x, uv[i].y)
		rlgl.Vertex2f(vertesex[i].x, vertesex[i].y)
	}
}
