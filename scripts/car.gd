extends Area2D


@export var SPEED = -200.0


func _ready() -> void:
	if position.x < 0:
		SPEED *= -1
		$carSprite.flip_h = true
	var s: AudioStream = $AudioStreamPlayer2D.stream
	if s is AudioStreamWAV:
		s.loop_mode = AudioStreamWAV.LOOP_FORWARD
		s.loop_begin = 0
		s.loop_end = int(s.get_length() * s.mix_rate)
		
func _physics_process(delta: float) -> void:
	
	var direction = Vector2.RIGHT
	position += direction * (SPEED + signf(SPEED) * Global.score * 10) * delta 


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
