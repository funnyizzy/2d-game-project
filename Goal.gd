extends Area2D

func _ready() -> void:
	monitoring = true
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if not (body is CharacterBody2D):
		return

	var main := _find_level_loader()
	if main:
		main.call_deferred("load_next_level")

func _find_level_loader() -> Node:
	var n: Node = self
	while n:
		if n.has_method("load_next_level"):
			return n
		n = n.get_parent()
	return null
