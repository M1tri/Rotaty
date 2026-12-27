class_name LevelBorder
extends Panel

const TILE_SIZE : float = 16

var grid_enabled : bool = true

func _draw() -> void:
	if grid_enabled:
		draw_grid()

func draw_grid() -> void:
	var x : float = 0
	var y : float = 0
	
	while x <= self.size.x:
		y = 0
		while y <= self.size.y:
			draw_line(Vector2(x, 0), Vector2(x, y), Color.GRAY, 1)
			y += TILE_SIZE
		x += TILE_SIZE
	
	y = 0
	while y <= self.size.y:
		x = 0
		while x <= self.size.x:
			draw_line(Vector2(0, x), Vector2(y, x), Color.GRAY, 1)
			x += TILE_SIZE
		y += TILE_SIZE

func toggle_grid():
	grid_enabled = not grid_enabled
	queue_redraw()
