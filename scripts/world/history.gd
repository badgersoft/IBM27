class_name History
extends RefCounted
## The season's history, kept as plain data (saved with the season): every
## title reign, the all-time records, and the Hall of Fame.
##
##   reigns   [{"division", "id", "name", "from", "to" (-1 while it lasts),
##            "defences", "how" ("" won, "RETIRED", "STRIPPED" or "LOST")}]
##   records  {key: {"value", "text", "who", "month"}}, see RECORDS
##   hall     [{"id", "name", "division", "record", "kos", "reigns",
##            "defences", "earnings", "month", "why"}]
##
## A boxer goes into the Hall of Fame when he retires if he held the IBC
## title, or won HALL_WINS fights at HALL_WIN_RATE or better.

## [key, title, more is better?] - the order they are shown in.
const RECORDS: Array = [
	["fastest_ko",  "FASTEST KNOCKOUT",           false],
	["best_fight",  "BEST FIGHT",                 true],
	["knockdowns",  "MOST KNOCKDOWNS IN A FIGHT", true],
	["purse",       "BIGGEST PURSE",              true],
	["defences",    "MOST TITLE DEFENCES",        true],
	["reign",       "LONGEST REIGN",              true],
]
const HALL_WINS := 30
const HALL_WIN_RATE := 0.8

var reigns: Array = []
var records: Dictionary = {}
var hall: Array = []


## The champions there are at the start of a world: their reigns begin now.
func begin(rankings: Array[Rankings], month: int) -> void:
	for table in rankings:
		if table.champion != null:
			_open(table.division, table.champion, month)


## After a season fight [param f] (fought in [param month]): the title,
## and any records it set.
func after_fight(f: Fixture, month: int) -> void:
	if f.title:
		if f.summary.get("new_champion", false):
			close(f.division, month, "LOST")
			_open(f.division, f.winner(), month)
		elif f.summary.get("retained", false):
			var r := current(f.division)
			if not r.is_empty():
				r["defences"] += 1
				_beat("defences", r["defences"], "%d DEFENCES" % r["defences"], r["name"], month)
	var winner := f.winner()
	var names := "%s V %s" % [f.red.display_name().to_upper(), f.blue.display_name().to_upper()]
	var method: String = f.result.get("method", "")
	if winner != null and method in ["KO", "TKO"]:
		var parts: PackedStringArray = str(f.result.get("time", "3:00")).split(":")
		var seconds := (int(f.result.get("round", 1)) - 1) * int(FightSim.GAME_ROUND_SECONDS) + int(parts[0]) * 60 + int(parts[1])
		var text := "%s, ROUND %d" % [f.result.get("time", ""), int(f.result.get("round", 1))]
		_beat("fastest_ko", seconds, text, "%s KO %s" % [winner.display_name().to_upper(), f.opponent_of(winner).display_name().to_upper()], month)
	_beat("best_fight", f.excitement, "%.1f/10" % f.excitement, names, month)
	var downs := int(f.summary.get("knockdowns", 0))
	if downs > 0:
		_beat("knockdowns", downs, str(downs), names, month)
	_beat("purse", f.purse, Purse.money_text(f.purse), names, month)


## Ends [param division]'s current reign in [param month] ([param how]: the
## champion LOST, RETIRED or was STRIPPED), and checks it for the records.
func close(division: int, month: int, how: String) -> void:
	var r := current(division)
	if r.is_empty():
		return
	r["to"] = month
	r["how"] = how
	var length := month - int(r["from"])
	_beat("reign", length, "%d MONTHS" % length, r["name"], month)


## The reign going on in [param division], or {} if the title is vacant.
func current(division: int) -> Dictionary:
	for i in range(reigns.size() - 1, -1, -1):
		var r: Dictionary = reigns[i]
		if int(r["division"]) == division and int(r["to"]) < 0:
			return r
	return {}


## [param division]'s reigns, newest first.
func reigns_of(division: int) -> Array:
	var out := reigns.filter(func(r: Dictionary) -> bool: return int(r["division"]) == division)
	out.reverse()
	return out


## How many reigns and defences [param b] has had: [reigns, defences].
func titles_of(b: BoxerData) -> Array[int]:
	var out: Array[int] = [0, 0]
	for r in reigns:
		if int(r["id"]) == b.id:
			out[0] += 1
			out[1] += int(r["defences"])
	return out


## A boxer retiring in [param month]: into the Hall of Fame if he earned it.
## Returns true if he went in.
func retired(b: BoxerData, month: int) -> bool:
	var titles := titles_of(b)
	var fights := b.total_fights()
	var great := titles[0] > 0 or (b.wins >= HALL_WINS and b.wins >= fights * HALL_WIN_RATE)
	if not great:
		return false
	var why := "IBC %s CHAMPION" % Divisions.division_name(b.division).to_upper()
	if titles[0] > 1:
		why = "%d-TIME IBC %s CHAMPION" % [titles[0], Divisions.division_name(b.division).to_upper()]
	if titles[0] == 0:
		why = "%d WINS, %d BY KNOCKOUT" % [b.wins, b.kos]
	elif titles[1] > 0:
		why += ", %d DEFENCE%s" % [titles[1], "" if titles[1] == 1 else "S"]
	hall.append({"id": b.id, "name": b.display_name().to_upper(), "division": b.division, "record": b.record(),
			"kos": b.kos, "reigns": titles[0], "defences": titles[1], "earnings": b.earnings, "month": month, "why": why})
	return true


## A record's entry, or {} if nobody holds it yet.
func record(key: String) -> Dictionary:
	return records.get(key, {})


func _open(division: int, b: BoxerData, month: int) -> void:
	reigns.append({"division": division, "id": b.id, "name": b.display_name().to_upper(),
			"from": month, "to": -1, "defences": 0, "how": ""})


## Sets record [param key] if [param value] beats it.
func _beat(key: String, value: float, text: String, who: String, month: int) -> void:
	var more := true
	for row in RECORDS:
		if row[0] == key:
			more = row[2]
	var old: Dictionary = records.get(key, {})
	if not old.is_empty() and (value <= float(old["value"]) if more else value >= float(old["value"])):
		return
	records[key] = {"value": value, "text": text, "who": who, "month": month}


func to_dict() -> Dictionary:
	return {"reigns": reigns, "records": records, "hall": hall}


func load_dict(d: Dictionary) -> void:
	reigns = (d.get("reigns", []) as Array).duplicate(true)
	records = (d.get("records", {}) as Dictionary).duplicate(true)
	hall = (d.get("hall", []) as Array).duplicate(true)
