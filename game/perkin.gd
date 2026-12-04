extends Node2D
## The first in-world pose uses the browser creator's raster layers and pivots.

const PARTS := preload("res://assets/characters/perkin/parts.png")
const WARDROBE := preload("res://assets/characters/perkin/wardrobe.png")
const WAVES := preload("res://assets/characters/perkin/long-waves.png")
const DISPLAY_SCALE := 0.27

var stride := 0.0
var walking := false
var facing := 1.0
var head: ImageTexture
var top: ImageTexture
var bottom: ImageTexture
var hand: ImageTexture
var boots: ImageTexture
var eyes: ImageTexture
var hair: ImageTexture


func _ready() -> void:
	var parts := PARTS.get_image()
	head = crop_cell(parts, 4, 3, 0)
	top = crop_cell(parts, 4, 3, 1)
	bottom = crop_cell(WARDROBE.get_image(), 4, 2, 4)
	boots = crop_cell(parts, 4, 3, 3)
	hand = crop_cell(parts, 4, 3, 7)
	eyes = crop_cell(parts, 4, 3, 11)
	hair = crop_cell(WAVES.get_image(), 1, 1, 0)


func animate(direction: Vector2, delta: float) -> void:
	walking = not direction.is_zero_approx()
	stride = fposmod(stride + delta * 12.0, TAU) if walking else 0.0
	if absf(direction.x) > 0.01:
		facing = signf(direction.x)
	queue_redraw()


func _draw() -> void:
	if not head:
		return
	var left_lift := maxf(0.0, sin(stride)) * 18.0
	var right_lift := maxf(0.0, -sin(stride)) * 18.0
	var bob := (left_lift + right_lift) * 0.22
	var half_boot := boots.get_width() / 2.0
	var half_hand := hand.get_width() / 2.0
	draw_set_transform(Vector2(-300 * DISPLAY_SCALE * facing, -755 * DISPLAY_SCALE), 0.0,
		Vector2(DISPLAY_SCALE * facing, DISPLAY_SCALE))
	draw_texture_rect(bottom, Rect2(211, 483 - bob, 178, 202), false)
	draw_texture_rect_region(boots, Rect2(214, 665 - left_lift, 84, 90),
		Rect2(0, 0, half_boot, boots.get_height()))
	draw_texture_rect_region(boots, Rect2(302, 665 - right_lift, 84, 90),
		Rect2(half_boot, 0, half_boot, boots.get_height()))
	draw_texture_rect_region(head, Rect2(279, 292 - bob, 42, 48),
		Rect2(head.get_width() * 0.44, head.get_height() * 0.15,
			head.get_width() * 0.12, head.get_height() * 0.2))
	draw_texture_rect(top, Rect2(167, 300 - bob, 266, 220), false)
	draw_texture_rect_region(hand, Rect2(173, 487 - bob, 44, 62),
		Rect2(0, 0, half_hand, hand.get_height()))
	draw_texture_rect_region(hand, Rect2(383, 487 - bob, 44, 62),
		Rect2(half_hand, 0, half_hand, hand.get_height()))
	draw_texture_rect(head, Rect2(195, 128 - bob, 210, 184), false)
	draw_texture_rect(eyes, Rect2(228, 190 - bob, 144, 54), false)
	draw_texture_rect(hair, Rect2(155, 73 - bob, 290, 310), false)


static func crop_cell(atlas: Image, columns: int, rows: int, index: int,
		alpha_threshold: int = 150) -> ImageTexture:
	var cell := Vector2(atlas.get_size()) / Vector2(columns, rows)
	var origin := Vector2(index % columns, floori(float(index) / columns)) * cell
	var tile := atlas.get_region(Rect2i(Vector2i(origin), Vector2i(cell)))
	var first := tile.get_size()
	var last := Vector2i(-1, -1)
	for y in tile.get_height():
		for x in tile.get_width():
			if tile.get_pixel(x, y).a8 > alpha_threshold:
				first = first.min(Vector2i(x, y))
				last = last.max(Vector2i(x, y))
	if last.x >= 0:
		tile = tile.get_region(Rect2i(first, last - first + Vector2i.ONE))
	return ImageTexture.create_from_image(tile)
