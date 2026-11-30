extends Control
## The Hall of Fame (Season.history):
##
##   CHAMPIONS     every IBC title reign, a column for each division, the
##                 current champion first (in gold): when it began and
##                 ended, how it ended, and how many defences.
##   RECORDS       the all-time records (History.RECORDS) - what, who and
##                 when - and in a career where the player's boxer stands:
##                 his title defences, wins and knockouts against everyone.
##   HALL OF FAME  the greats, inducted when they retire.
##
## Layout (1280 x 800 frame):
##   y  16  HALL OF FAME                                           [BACK]
##   y  80  [CHAMPIONS][RECORDS][HALL OF FAME]
##   y 136  the page (1248 x 648)
##
## BACK returns to GameState.hall_back (where it was opened from).

enum Tab { CHAMPIONS, RECORDS, HALL }

const FRAME_SIZE := Vector2(1280, 800)
const PAD := 16
const TAB_Y := 80
const TAB_SIZE := Vector2(256, 40)
const TAB_GAP := 16
const TAB_NAMES: Array[String] = ["CHAMPIONS", "RECORDS", "HALL OF FAME"]
const PAGE := Rect2(16, 136, 1248, 648)
const QUIET_BORDER := Color(0.55, 0.58, 0.70, 0.45)
## CHAMPIONS: a column of reign cards for each division.
const COLUMN_X: Array[int] = [16, 440, 864]
const COLUMN_W := 400
const REIGN_H := 72
const REIGN_GAP := 8
## RECORDS: a two-line row for each record, then the player's box.
const RECORD_ROW_H := 64
const YOU_H := 120
## HALL OF FAME: a two-line row for each man.
const HALL_ROW_H := 64

var _frame: Control
var _page: Control
var _tabs: Array[Button] = []


func _ready() -> void:
	theme = UiTheme.get_theme()
	set_anchors_preset(Control.PRESET_FULL_RECT)
	var bg := UiTheme.block(Palette.UI_BACKGROUND, 0, 0, 0, 0)
	add_child(bg)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	_frame = Control.new()
	_frame.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_frame.set_anchors_preset(Control.PRESET_CENTER)
	_frame.offset_left = -FRAME_SIZE.x / 2.0
	_frame.offset_top = -FRAME_SIZE.y / 2.0
	_frame.offset_right = FRAME_SIZE.x / 2.0
	_frame.offset_bottom = FRAME_SIZE.y / 2.0
	add_child(_frame)

	_frame.add_child(UiTheme.place(UiTheme.label("HALL OF FAME", UiTheme.TITLE, Palette.UI_GOLD), 24, 24, 640, UiTheme.TITLE))
	var back := Button.new()
	back.text = "BACK"
	back.focus_mode = Control.FOCUS_ALL
	UiTheme.place(back, FRAME_SIZE.x - 16 - 192, 16, 192, 48)
	back.pressed.connect(_go_back)
	_frame.add_child(back)
	for i in TAB_NAMES.size():
		var tab := Button.new()
		tab.text = TAB_NAMES[i]
		tab.focus_mode = Control.FOCUS_ALL
		UiTheme.place(tab, PAGE.position.x + i * (TAB_SIZE.x + TAB_GAP), TAB_Y, TAB_SIZE.x, TAB_SIZE.y)
		tab.pressed.connect(_show.bind(i))
		_frame.add_child(tab)
		_tabs.append(tab)
	_show(int(GameState.options.get("tab", Tab.CHAMPIONS)))
	back.grab_focus()

	if GameState.options.has("capture") and GameState.options.get("show", "") == "hall":
		_capture(GameState.options["capture"])


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_go_back()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_go_back()


func _go_back() -> void:
	var to := GameState.hall_back if not GameState.hall_back.is_empty() else GameState.back_scene
	get_tree().change_scene_to_file(to)


func _show(which: int) -> void:
	for i in _tabs.size():
		_style_tab(_tabs[i], i == which)
	if _page != null:
		_page.queue_free()
	_page = Control.new()
	_page.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_frame.add_child(UiTheme.place(_page, 0, 0, FRAME_SIZE.x, FRAME_SIZE.y))
	match which:
		Tab.CHAMPIONS:
			_build_champions()
		Tab.RECORDS:
			_build_records()
		_:
			_build_hall()


# ============================================================================
#  Champions
# ============================================================================

func _build_champions() -> void:
	var history := GameState.season.history
	for d in Divisions.count():
		var x: float = COLUMN_X[d]
		_page.add_child(UiTheme.place(UiTheme.label(Divisions.division_name(d).to_upper(), UiTheme.LARGE, Palette.UI_GOLD), x, PAGE.position.y, COLUMN_W, UiTheme.LARGE))
		var scroll := ScrollContainer.new()
		scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
		_page.add_child(UiTheme.place(scroll, x, PAGE.position.y + 40, COLUMN_W + 8, PAGE.size.y - 40))
		var column := VBoxContainer.new()
		column.add_theme_constant_override("separation", REIGN_GAP)
		scroll.add_child(column)
		var reigns := history.reigns_of(d)
		if reigns.is_empty():
			column.add_child(_sized(UiTheme.label("NO CHAMPION YET", UiTheme.BODY, Palette.UI_TEXT_DIM), COLUMN_W, UiTheme.ROW_H))
		for r in reigns:
			column.add_child(_reign_card(r))


## One reign: the champion (gold while it lasts), then "JAN 2027 - NOW",
## how it ended, and his defences.
func _reign_card(r: Dictionary) -> Control:
	var card := Control.new()
	card.custom_minimum_size = Vector2(COLUMN_W, REIGN_H)
	var now := int(r["to"]) < 0
	card.add_child(UiTheme.panel(0, 0, COLUMN_W, REIGN_H, Palette.UI_PANEL, Palette.UI_GOLD if now else QUIET_BORDER, 2))
	var name := UiTheme.label(str(r["name"]), UiTheme.BODY, Palette.UI_GOLD if now else Palette.UI_TEXT)
	name.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	card.add_child(UiTheme.place(name, PAD, 12, COLUMN_W - PAD * 2, UiTheme.ROW_H))
	var span := "%s - %s" % [_date(int(r["from"])), "NOW" if now else _date(int(r["to"]))]
	if not now and not str(r["how"]).is_empty():
		span += " (%s)" % r["how"]
	card.add_child(UiTheme.place(UiTheme.label(span, UiTheme.CAPTION, Palette.UI_TEXT_DIM), PAD, 44, COLUMN_W - PAD * 2 - 112, UiTheme.CAPTION))
	var defences := int(r["defences"])
	var d_text := "%d DEFENCE%s" % [defences, "" if defences == 1 else "S"]
	card.add_child(UiTheme.place(UiTheme.label(d_text, UiTheme.CAPTION, Palette.UI_TEXT, HORIZONTAL_ALIGNMENT_RIGHT), COLUMN_W - PAD - 112, 44, 112, UiTheme.CAPTION))
	return card


# ============================================================================
#  Records
# ============================================================================

func _build_records() -> void:
	var history := GameState.season.history
	var player := GameState.season.player
	var list_h := PAGE.size.y - (YOU_H + PAD if player != null else 0)
	_page.add_child(UiTheme.panel(PAGE.position.x, PAGE.position.y, PAGE.size.x, list_h, Palette.UI_PANEL, QUIET_BORDER, 2))
	var y := PAGE.position.y + 8
	for i in History.RECORDS.size():
		var row: Array = History.RECORDS[i]
		var rec := history.record(row[0])
		if i % 2 == 1:
			_page.add_child(UiTheme.block(Color(1, 1, 1, 0.04), PAGE.position.x + 8, y, PAGE.size.x - 16, RECORD_ROW_H))
		var x := PAGE.position.x + PAD * 2
		var w := PAGE.size.x - PAD * 4
		_page.add_child(UiTheme.place(UiTheme.label(row[1], UiTheme.BODY, Palette.UI_TEXT_DIM), x, y + 8, 560, UiTheme.ROW_H))
		var value := "-" if rec.is_empty() else str(rec["text"])
		_page.add_child(UiTheme.place(UiTheme.label(value, UiTheme.LARGE, Palette.UI_GOLD, HORIZONTAL_ALIGNMENT_RIGHT), x + w - 400, y + 6, 400, UiTheme.LARGE))
		var who := "NOT SET YET" if rec.is_empty() else str(rec["who"])
		var who_label := UiTheme.label(who, UiTheme.BODY, Palette.UI_TEXT if not rec.is_empty() else Palette.UI_TEXT_DIM)
		who_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		_page.add_child(UiTheme.place(who_label, x, y + 34, w - 192, UiTheme.ROW_H))
		if not rec.is_empty():
			_page.add_child(UiTheme.place(UiTheme.label(_date(int(rec["month"])), UiTheme.BODY, Palette.UI_TEXT_DIM, HORIZONTAL_ALIGNMENT_RIGHT), x + w - 192, y + 34, 192, UiTheme.ROW_H))
		y += RECORD_ROW_H + 8
	if player != null:
		_build_you(player, PAGE.position.y + list_h + PAD)


## Where the player's boxer stands: his title defences, wins and knockouts,
## each with his place among every boxer there has been (ranked and retired).
func _build_you(me: BoxerData, y: float) -> void:
	_page.add_child(UiTheme.panel(PAGE.position.x, y, PAGE.size.x, YOU_H, Palette.UI_PANEL, Palette.UI_GOLD, 2))
	_page.add_child(UiTheme.place(UiTheme.label("YOUR CAREER - " + me.display_name().to_upper(), UiTheme.CAPTION, Palette.UI_GOLD), PAGE.position.x + PAD, y + 10, 640, UiTheme.CAPTION))
	var everyone: Array[BoxerData] = []
	for table in GameState.rankings:
		everyone.append_array(table.boxers)
	everyone.append_array(GameState.season.retired)
	var history := GameState.season.history
	var stats := [
		["TITLE DEFENCES", func(b: BoxerData) -> int: return history.titles_of(b)[1]],
		["WINS", func(b: BoxerData) -> int: return b.wins],
		["KNOCKOUTS", func(b: BoxerData) -> int: return b.kos],
	]
	var cell_w := (PAGE.size.x - PAD * 2) / 3.0
	for i in stats.size():
		var get_value: Callable = stats[i][1]
		var mine: int = get_value.call(me)
		var place := 1
		for b in everyone:
			if b != me and int(get_value.call(b)) > mine:
				place += 1
		var x := PAGE.position.x + PAD + i * cell_w
		_page.add_child(UiTheme.place(UiTheme.label(stats[i][0], UiTheme.CAPTION, Palette.UI_TEXT_DIM), x, y + 36, cell_w - PAD, UiTheme.CAPTION))
		_page.add_child(UiTheme.place(UiTheme.label(str(mine), UiTheme.LARGE, Palette.UI_TEXT), x, y + 56, cell_w - PAD, UiTheme.LARGE))
		var where := "NO. %d OF ALL TIME" % place if mine > 0 else "-"
		_page.add_child(UiTheme.place(UiTheme.label(where, UiTheme.BODY, Palette.UI_GOLD if place <= 10 and mine > 0 else Palette.UI_TEXT_DIM), x, y + 88, cell_w - PAD, UiTheme.ROW_H))


# ============================================================================
#  Hall of Fame
# ============================================================================

func _build_hall() -> void:
	var hall := GameState.season.history.hall
	_page.add_child(UiTheme.panel(PAGE.position.x, PAGE.position.y, PAGE.size.x, PAGE.size.y, Palette.UI_PANEL, QUIET_BORDER, 2))
	if hall.is_empty():
		var none := UiTheme.label("NOBODY YET - THE GREATS GO IN WHEN THEY RETIRE.", UiTheme.BODY, Palette.UI_TEXT_DIM, HORIZONTAL_ALIGNMENT_CENTER)
		_page.add_child(UiTheme.place(none, PAGE.position.x, PAGE.position.y + 48, PAGE.size.x, UiTheme.ROW_H))
		return
	var scroll := ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_page.add_child(UiTheme.place(scroll, PAGE.position.x, PAGE.position.y + 8, PAGE.size.x, PAGE.size.y - 16))
	var rows := Control.new()
	rows.custom_minimum_size = Vector2(PAGE.size.x - 16, hall.size() * HALL_ROW_H)
	scroll.add_child(rows)
	var list := hall.duplicate()
	list.reverse()   # Newest first.
	for i in list.size():
		var h: Dictionary = list[i]
		var y := i * HALL_ROW_H
		if i % 2 == 1:
			rows.add_child(UiTheme.block(Color(1, 1, 1, 0.04), 8, y, PAGE.size.x - 32, HALL_ROW_H))
		rows.add_child(UiTheme.place(UiTheme.label(str(h["name"]), UiTheme.BODY, Palette.UI_GOLD), PAD * 2, y + 10, 560, UiTheme.ROW_H))
		var record := "%s  (%d KO)" % [h["record"], int(h["kos"])]
		rows.add_child(UiTheme.place(UiTheme.label(record, UiTheme.BODY, Palette.UI_TEXT, HORIZONTAL_ALIGNMENT_RIGHT), PAGE.size.x - PAD * 2 - 400, y + 10, 400, UiTheme.ROW_H))
		rows.add_child(UiTheme.place(UiTheme.label(str(h["why"]), UiTheme.CAPTION, Palette.UI_TEXT_DIM), PAD * 2, y + 40, 720, UiTheme.CAPTION))
		var when := "INDUCTED %s  -  EARNED %s" % [_date(int(h["month"])), Purse.money_text(int(h["earnings"]))]
		rows.add_child(UiTheme.place(UiTheme.label(when, UiTheme.CAPTION, Palette.UI_TEXT_DIM, HORIZONTAL_ALIGNMENT_RIGHT), PAGE.size.x - PAD * 2 - 400, y + 40, 400, UiTheme.CAPTION))


# ============================================================================
#  Helpers
# ============================================================================

## "MAR 2027".
static func _date(month: int) -> String:
	return "%s %d" % [Season.short_month(month), Season.START_YEAR + floori(month / 12.0)]


static func _sized(c: Control, w: float, h: float) -> Control:
	c.custom_minimum_size = Vector2(w, h)
	return c


func _style_tab(tab: Button, selected: bool) -> void:
	var bg := Palette.UI_PANEL if selected else Palette.UI_PANEL_DARK
	var border := Palette.UI_BORDER if selected else Color(Palette.UI_TEXT_DIM, 0.5)
	var text := Palette.UI_GOLD if selected else Palette.UI_TEXT_DIM
	for state in ["normal", "hover", "pressed"]:
		tab.add_theme_stylebox_override(state, UiTheme.box(bg if state != "hover" else bg.lightened(0.08), border, 2))
	tab.add_theme_color_override("font_color", text)
	tab.add_theme_color_override("font_hover_color", Palette.UI_GOLD)
	tab.add_theme_color_override("font_focus_color", text)


func _capture(path: String) -> void:
	await get_tree().create_timer(0.8).timeout
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png(path)
	print("Captured ", path)
	get_tree().quit()
