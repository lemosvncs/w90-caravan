extends Sprite2D

enum TileType {
	CHAR,
	LOC
}

@export var id:int=0
@export var tt:TileType=TileType.LOC

@export var connects_to_ids:Array[int]=[]

@onready var label = $Label

func change_id(new_id:int):
	id = new_id
	label.text = str(id)

func _ready() -> void:
	label.text = str(id)
