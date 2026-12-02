extends ColorRect

signal dismissed

@onready var _story: Label = $Center/Content/Story
@onready var _continue: Button = $Center/Content/Actions/Continue
@onready var _timer: Timer = $Timer


func _ready() -> void:
	_continue.pressed.connect(_dismiss)
	_timer.timeout.connect(_dismiss)


func play() -> void:
	_story.text = tr(&"HM_INTRO_STORY")
	_continue.text = tr(&"HM_INTRO_CONTINUE")
	show()
	_continue.grab_focus()
	_timer.start()


func _unhandled_key_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed(&"ui_cancel"):
		get_viewport().set_input_as_handled()
		_dismiss()


func _dismiss() -> void:
	if not visible:
		return
	_timer.stop()
	_continue.release_focus()
	hide()
	dismissed.emit()
