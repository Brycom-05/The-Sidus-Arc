class_name PlayerStatsUI extends Control

@onready var hp_bar: TextureProgressBar = $HP
@onready var hp_label: Label = $HP/Value
@onready var mana_bar: TextureProgressBar = $Mana
@onready var mana_label: Label = $Mana/Value

func set_health(current_hp: float, maximum_hp: float) -> void:
	var safe_maximum := maxf(maximum_hp, 1.0)
	hp_bar.max_value = safe_maximum
	hp_bar.value = clampf(current_hp, 0.0, safe_maximum)
	hp_label.text = "HP\n%d/%d" % [roundi(current_hp), roundi(maximum_hp)]

func set_mana(current_mana: float, maximum_mana: float) -> void:
	var safe_maximum := maxf(maximum_mana, 1.0)
	mana_bar.max_value = safe_maximum
	mana_bar.value = clampf(current_mana, 0.0, safe_maximum)
	mana_label.text = "Mana\n%d/%d" % [roundi(current_mana), roundi(maximum_mana)]
