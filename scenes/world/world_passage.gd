extends Area3D

signal crossed(destination: StringName, arrival: StringName)

@export var destination: StringName
@export var arrival: StringName
@export var sign_key: StringName
@export var sign_height := 2.05
@export var sign_unoccluded := false


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	var sign: Label3D = $Sign
	sign.position.y = sign_height
	sign.no_depth_test = sign_unoccluded
	sign.text = tr(sign_key)


func _notification(what: int) -> void:
	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		$Sign.text = tr(sign_key)


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group(&"world_traveler"):
		crossed.emit(destination, arrival)
