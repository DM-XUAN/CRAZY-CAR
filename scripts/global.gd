extends Node
const SAVE_PATH := "user://save.cfg"

var score : int = 0
var historyScore : int = 0 
var inputEnable : bool = true
#玩家生命
@export var maxHp : int = 3
var currentHp : int 

var playerPosition = Vector2(-104,219)

func _ready() -> void:
	load_history()

# 读取历史最高分
func load_history() -> void:
	var config := ConfigFile.new()
	if config.load(SAVE_PATH) == OK:
		historyScore = int(config.get_value("record", "historyScore", 0))

# 保存历史最高分
func save_history() -> void:
	var config := ConfigFile.new()
	config.set_value("record", "historyScore", historyScore)
	if config.save(SAVE_PATH) != OK:
		push_warning("保存历史最高分失败：" + SAVE_PATH)
