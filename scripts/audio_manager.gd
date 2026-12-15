extends Node
## Global BGM manager: keeps one music player alive across scene changes.

const BGM_PATH := "res://audio/8bit.wav"
const BGM_VOLUME_DB := -8.0

var _player: AudioStreamPlayer


func _ready() -> void:
	_player = AudioStreamPlayer.new()
	_player.name = "BGM"
	var stream: AudioStream = load(BGM_PATH)
	if stream is AudioStreamOggVorbis:
		stream.loop = true
	elif stream is AudioStreamWAV:
		stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
		stream.loop_begin = 0
		stream.loop_end = int(stream.get_length() * stream.mix_rate)
	_player.stream = stream
	_player.volume_db = BGM_VOLUME_DB
	_player.bus = "Master"
	add_child(_player)
	_player.play()


func get_player() -> AudioStreamPlayer:
	return _player
