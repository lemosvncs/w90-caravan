extends TileMapLayer

@onready var pointer = $Pointer
@onready var player = $Char
@onready var line = $Line

var astar = AStar2D.new()
var path = Path2D

func lt(v:Vector2, n:int) -> int:
	return n * v.y + v.x
	
func _ready() -> void:
	
	var rect = get_used_rect()
	var n = rect.size.x
	var id:int
	var pos:Vector2
	var neighbours = [Vector2.UP, Vector2.DOWN, Vector2.LEFT, Vector2.RIGHT,
	 Vector2(-1, -1),
	 Vector2(1, -1),
	 Vector2(-1, 1),
	 Vector2(1, 1)
	]
	var nei:Vector2
	for cell in get_used_cells():
		pos = map_to_local(cell)
		id = lt(cell, n)
		astar.add_point(id, pos)
		
	for cell in get_used_cells():
		id = lt(cell, n)
		
		for x in neighbours:
			nei = Vector2(cell) + x
			var id_nei = lt(nei, n)
			pos = map_to_local(nei)
			astar.connect_points(id, id_nei)
	# After setup
	player.position = astar.get_point_position(0)
	
func _process(delta: float) -> void:
	var mouse_pos = get_local_mouse_position()
	var mouse_point = astar.get_point_position(astar.get_closest_point(mouse_pos))
	pointer.position = mouse_point
	
	path = astar.get_point_path(
		astar.get_closest_point(player.position),
		astar.get_closest_point(mouse_point),
		)
	line.points = path
	
	
