extends "res://scenes/world/world_passage.gd"

signal blocked

var unlocked := false:
	set(value):
		unlocked = value
		if is_node_ready():
			$Bars.visible = not unlocked


func _ready() -> void:
	super._ready()
	$Bars.visible = not unlocked


func _on_body_entered(body: Node3D) -> void:
	if not body.is_in_group(&"world_traveler"):
		return
	if unlocked:
		super._on_body_entered(body)
	else:
		blocked.emit()
