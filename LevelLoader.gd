extends Node2D

@export var levels_folder: String = "res://"
@export var start_level: int = 1

var current_level: int
var current_level_node: Node = null

func _ready() -> void:
	current_level = start_level
	load_level(current_level)

func load_level(level_num: int) -> void:
	if current_level_node:
		current_level_node.queue_free()
		current_level_node = null

	var path := "%slevel_%d.tscn" % [levels_folder, level_num]
	if not ResourceLoader.exists(path):
		print("No level found:", path)
		return

	current_level_node = load(path).instantiate()
	add_child(current_level_node)

func load_next_level() -> void:
	current_level += 1
	call_deferred("load_level", current_level)

func reload_level() -> void:
	call_deferred("load_level", current_level)
