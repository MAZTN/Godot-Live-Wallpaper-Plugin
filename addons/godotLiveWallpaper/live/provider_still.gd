@tool
extends Node

## Static image wallpaper: one TextureRect sized to the chosen fit mode.
##
## Providers are duck-typed controllers owned by WallpaperRoot:
##   build(parent: Control, source: Dictionary) -> bool
##   advance(delta: float) -> void      (only called while animated)
##   is_animated() -> bool

const WallpaperUtil = preload("wallpaper_util.gd")

var _rect: TextureRect


func build(parent: Control, source: Dictionary) -> bool:
	var texture := WallpaperUtil.load_texture(str(source.get("path", "")))

	if texture == null:
		return false

	_rect = TextureRect.new()
	_rect.name = "StillLayer"
	_rect.texture = texture
	_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_rect.stretch_mode = _stretch_mode(str(source.get("fit", "cover")))
	_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_rect.focus_mode = Control.FOCUS_NONE
	_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	parent.add_child(_rect)

	return true


# Only still pictures can be fitted: a sprite sheet and a shader always cover
# the window, because their frame size is part of what they are. The return is
# a plain int because engine enum types are not usable as annotations here.
func _stretch_mode(fit: String) -> int:
	match fit:
		"contain":
			return TextureRect.STRETCH_KEEP_ASPECT_CENTERED

		"stretch":
			return TextureRect.STRETCH_SCALE

		"tile":
			return TextureRect.STRETCH_TILE

		"center":
			return TextureRect.STRETCH_KEEP_CENTERED

	return TextureRect.STRETCH_KEEP_ASPECT_COVERED


func advance(_delta: float) -> void:
	pass


func is_animated() -> bool:
	return false
