extends Node

# ── AudioManager ──────────────────────────────────────
# Generates flap, score and die sounds via PCM data.
# No .wav / .ogg files required — everything is synth.

var _flap_player:  AudioStreamPlayer
var _score_player: AudioStreamPlayer
var _die_player:   AudioStreamPlayer

func _ready():
	_flap_player  = _make_player(_gen_wav(540.0, 0.08, 0.50))
	_score_player = _make_player(_gen_wav(880.0, 0.13, 0.45))
	_die_player   = _make_player(_gen_wav(160.0, 0.38, 0.60))
	add_child(_flap_player)
	add_child(_score_player)
	add_child(_die_player)

func play_flap():
	if not _flap_player.playing:
		_flap_player.play()

func play_score():
	_score_player.play()

func play_die():
	_die_player.play()

# ── Helpers ──────────────────────────────────────────
func _make_player(stream: AudioStreamWAV) -> AudioStreamPlayer:
	var p := AudioStreamPlayer.new()
	p.stream = stream
	return p

func _gen_wav(freq: float, dur: float, vol: float) -> AudioStreamWAV:
	var rate := 22050
	var n := int(rate * dur)
	var data := PackedByteArray()
	data.resize(n * 2)
	for i in n:
		var t := float(i) / float(rate)
		var env := pow(maxf(0.0, 1.0 - t / dur), 1.5)
		var sample := int(clampf(sin(t * freq * TAU) * env * vol * 32767.0, -32767.0, 32767.0))
		data[i * 2]     = sample & 0xFF
		data[i * 2 + 1] = (sample >> 8) & 0xFF
	var wav := AudioStreamWAV.new()
	wav.format   = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = rate
	wav.data     = data
	return wav
