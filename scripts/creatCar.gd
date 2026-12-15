extends Node2D

#@onready var timer : Timer = $Timer
@export var carList : Array[PackedScene]
@onready var voice : AudioStreamPlayer = $"../Audio/crash"
var noRepeat :Vector2 = Vector2.ZERO
@export var bodyImg : PackedScene

func _on_timer_timeout() -> void:
	buildCar()
	
# 创建一辆车子
func buildCar():
	var car: PackedScene = carList.pick_random()
	var instance = car.instantiate() as Area2D
	var creatPoint = $".".get_children().pick_random()
	# 随机到上一次用过的生成点时重新挑选，避免这次刷车落空。
	while creatPoint.position == noRepeat:
		creatPoint = $".".get_children().pick_random()
	instance.position = creatPoint.position
	$"../carInstance".add_child(instance)
	noRepeat = creatPoint.position
	instance.connect("body_entered",take_damage)

# 被车撞触发条件
func take_damage(body):
	# 只处理玩家被撞；受伤流程未结束（输入被禁用）时不会重复扣血。
	if body != $"../player" or not Global.inputEnable:
		return
	voice.pitch_scale = randf_range(0.95, 1.05)
	voice.play()
	Global.inputEnable = false
	$"../player/CollisionShape2D".set_deferred("disabled",true)
	Global.currentHp -= 1
	get_parent().update_HP(Global.currentHp)
	creat_body($"../player".position)
	await get_tree().create_timer(1.0, false).timeout
	
	if Global.currentHp > 0:
		respawn_body(Global.playerPosition)
	else:
		get_tree().change_scene_to_file("res://scene/home.tscn")
		
# 生成一个尸体
func creat_body(bodyPositon : Vector2):
	var body = bodyImg.instantiate()
	body.position = bodyPositon
	$"../player".visible = false
	$"../basic_Map".add_child(body)
	
# 玩家复活
func respawn_body(bodyPositon : Vector2):
	$"../player".visible = true
	$"../player/CollisionShape2D".set_deferred("disabled",false)
	$"../player".position = bodyPositon
	$"../player".stamina = $"../player".max_stamina
	Global.inputEnable = true
	
