extends Camera2D

const CAMERA_VELOCITY: float = 1000
const ZOOM_VELOCITY: float = 1.8

const ZOOM_BOUNDS := Vector2(0.25, 1.3)

var last_mouse_pos: Vector2
var _shake_tween: Tween
var _resting_offset: Vector2

func center_on_map() -> void:
	global_position = HexMap.instance().get_map_bounds().get_center()
	reset_smoothing()
	force_update_scroll()

func shake() -> void:
	if _shake_tween != null and _shake_tween.is_running():
		_shake_tween.kill()
	else:
		_resting_offset = offset
	_shake_tween = create_tween()
	var intensity := Vector2(6.0, 3.0) / zoom
	_shake_tween.tween_property(self, "offset", _resting_offset + intensity, 0.035)
	_shake_tween.tween_property(self, "offset", _resting_offset - intensity * 0.75, 0.045)
	_shake_tween.tween_property(self, "offset", _resting_offset + intensity * 0.35, 0.045)
	_shake_tween.tween_property(self, "offset", _resting_offset, 0.065)

func _process(delta: float) -> void:
	
	var camera_vector: Vector2 = Vector2(0, 0)
	
	if Input.is_action_pressed("camera_up"):
		camera_vector.y = -1
	elif Input.is_action_pressed("camera_down"):
		camera_vector.y = 1
	
	if Input.is_action_pressed("camera_right"):
		camera_vector.x = 1
	elif Input.is_action_pressed("camera_left"):
		camera_vector.x = -1
	
	if Input.is_action_just_pressed("zoom_in"):
		zoom += Vector2(ZOOM_VELOCITY, ZOOM_VELOCITY) * delta
		clamp_zoom()
	elif Input.is_action_just_pressed("zoom_out"):
		zoom -= Vector2(ZOOM_VELOCITY, ZOOM_VELOCITY) * delta
		clamp_zoom()
	
	if Input.is_action_pressed("camera_drag") and last_mouse_pos:
		var instant_mouse_movement: Vector2 = last_mouse_pos - get_viewport().get_mouse_position()
		position.x += 1 / zoom.x * instant_mouse_movement.x
		position.y += 1 / zoom.y * instant_mouse_movement.y
	
	last_mouse_pos = get_viewport().get_mouse_position()
	position += camera_vector.normalized() * CAMERA_VELOCITY * delta
	clamp_bounds()


func clamp_zoom() -> void:
	zoom.x = clamp(zoom.x, ZOOM_BOUNDS.x, ZOOM_BOUNDS.y)
	zoom.y = clamp(zoom.y, ZOOM_BOUNDS.x, ZOOM_BOUNDS.y)

func clamp_bounds() -> void:
	var map_bounds := HexMap.instance().get_map_bounds()
	var center := map_bounds.get_center()
	var bounds := Vector2(map_bounds.size.x, map_bounds.size.y)
	
	global_position.x = clamp(global_position.x, center.x - bounds.x, center.x + bounds.x)
	global_position.y = clamp(global_position.y, center.y - bounds.y, center.y + bounds.y)
