extends Area2D

var _triggered := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if _triggered:
		return
	if not (body is CharacterBody2D):
		return

	_triggered = true
	set_deferred("monitoring", false)
	await get_tree().process_frame

	var main := _find_level_loader()
	if main:
		main.call_deferred("reload_level")

func _find_level_loader() -> Node:
	var n: Node = self
	while n:
		if n.has_method("reload_level"):
			return n
		n = n.get_parent()
	return null
