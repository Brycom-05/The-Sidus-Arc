extends RefCounted


static func get_percent() -> float:
	var bus := AudioServer.get_bus_index("Master")
	if AudioServer.is_bus_mute(bus):
		return 0.0
	return clampf(round(db_to_linear(AudioServer.get_bus_volume_db(bus)) * 100.0), 0.0, 100.0)


static func set_percent(value: float) -> void:
	var bus := AudioServer.get_bus_index("Master")
	AudioServer.set_bus_mute(bus, value <= 0.0)
	if value > 0.0:
		AudioServer.set_bus_volume_db(bus, linear_to_db(value / 100.0))
