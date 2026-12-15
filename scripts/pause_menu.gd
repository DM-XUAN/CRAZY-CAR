extends CanvasLayer
## 暂停菜单：ESC 打开/关闭；暂停时显示 继续 / 回主菜单 按钮。

@onready var resume_button: Button = $Panel/ResumeButton


func _ready() -> void:
	# 暂停时菜单仍需响应输入与按钮。
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	resume_button.pressed.connect(_on_resume_pressed)
	$Panel/MenuButton.pressed.connect(_on_menu_pressed)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if visible:
			close()
		else:
			open()
		get_viewport().set_input_as_handled()


# 打开暂停菜单并暂停游戏
func open() -> void:
	visible = true
	get_tree().paused = true
	_set_sfx_muted(true)
	resume_button.grab_focus()


# 关闭暂停菜单并继续游戏
func close() -> void:
	visible = false
	get_tree().paused = false
	_set_sfx_muted(false)


func _on_resume_pressed() -> void:
	close()


func _on_menu_pressed() -> void:
	# 回主菜单前先解除暂停，否则新场景也会停住。
	get_tree().paused = false
	_set_sfx_muted(false)
	get_tree().change_scene_to_file("res://scene/home.tscn")


# 暂停时静音 SFX（引擎声、撞击声），BGM 继续播放。
func _set_sfx_muted(muted: bool) -> void:
	var idx: int = AudioServer.get_bus_index("SFX")
	if idx >= 0:
		AudioServer.set_bus_mute(idx, muted)
