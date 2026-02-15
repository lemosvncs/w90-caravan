extends Node2D

@onready var line = $Line2D
var astar = AStar2D.new()


var path = PackedVector2Array()
var nodes:Array
var char_id:int=0

func lt(v:Vector2, n:int) -> int:
	return n * v.y + v.x
	
func _ready() -> void:
	# Initialize nodes
	var id:int
	for node in get_children():
		if !node.is_class("Line2D"):
			if node.has_method("change_id"):
				nodes.append(id)
				astar.add_point(id, node.position)
				
	for node in get_children():
		if !node.is_class("Line2D"):
			for oid in node.connects_to_ids:
				print(oid)
				astar.connect_points(id, oid)
			
func _process(delta: float) -> void:
	var mousepos = get_local_mouse_position()
	var charpos = astar.get_point_position(char_id)
	var mouse_point = astar.get_closest_point(mousepos)
	path = astar.get_point_path(char_id, mouse_point)
	print(path)
	if path.size() > 1:
		line.points = path
	
