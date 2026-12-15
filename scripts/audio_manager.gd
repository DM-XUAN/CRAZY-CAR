extends Node
## Global audio manager: creates Music/SFX buses, a master limiter, and keeps
## one BGM player alive across scene changes.

const BGM_PATH := "res://audio/8bit.wav"
const BGM_VOLUME_DB := -8.0

var _player: AudioStreamPlayer


func _ready() -> void:
	_ensure_buses()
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
	_player.bus = "Music"
	add_child(_player)
	_player.play()


func _ensure_buses() -> void:
	if AudioServer.get_bus_index("Music") == -1:
		AudioServer.add_bus()
		var i: int = AudioServer.bus_count - 1
		AudioServer.set_bus_name(i, "Music")
		AudioServer.set_bus_send(i, "Master")
		AudioServer.set_bus_volume_db(i, -2.0)
	if AudioServer.get_bus_index("SFX") == -1:
		AudioServer.add_bus()
		var j: int = AudioServer.bus_count - 1
		AudioServer.set_bus_name(j, "SFX")
		AudioServer.set_bus_send(j, "Master")
		AudioServer.set_bus_volume_db(j, 0.0)
	var master: int = AudioServer.get_bus_index("Master")
	if master >= 0 and AudioServer.get_bus_effect_count(master) == 0:
		var lim := AudioEffectLimiter.new()
		lim.ceiling_db = -0.5
		lim.threshold_db = -3.0
		AudioServer.add_bus_effect(master, lim)


func get_player() -> AudioStreamPlayer:
	return _player
