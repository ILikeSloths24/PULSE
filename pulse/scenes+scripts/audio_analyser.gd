extends RefCounted

var spectrum: AudioEffectSpectrumAnalyzerInstance

var energy_history: Array[float] = []
var beat_cooldown: float = 0.0

func setup() -> void:
	var bus_index = AudioServer.get_bus_index("Master")

	for i in range(AudioServer.get_bus_effect_count(bus_index)):
		var effect = AudioServer.get_bus_effect(bus_index, i)

		if effect is AudioEffectSpectrumAnalyzer:
			spectrum = AudioServer.get_bus_effect_instance(bus_index, i)
			break

func get_energy() -> float:
	if spectrum == null:
		return 0.0

	var bass = spectrum.get_magnitude_for_frequency_range(40.0, 200.0).length()
	var mids = spectrum.get_magnitude_for_frequency_range(200.0, 2000.0).length()

	return bass + mids

func detect_beat(delta: float) -> bool:
	beat_cooldown = max(beat_cooldown - delta, 0.0)

	var energy = get_energy()
	energy_history.append(energy)

	if energy_history.size() > 20:
		energy_history.pop_front()

	if energy_history.size() < 10:
		return false

	var average := 0.0

	for value in energy_history:
		average += value

	average /= energy_history.size()

	if energy > average * 1.35 and energy > 0.025 and beat_cooldown <= 0.0:
		beat_cooldown = 0.25
		return true

	return false
