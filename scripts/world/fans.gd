class_name Fans
extends RefCounted
## Popularity: every boxer has a fan base (BoxerData.fans, a number of
## people). It grows when he wins (more by knockout, far more for a title)
## and when his fights are exciting, shrinks after a defeat or a dull night,
## and fades a little each month (FADE) between fights.
##
## His FAME (0 - 1) is how far up he is from FAME_FROM fans to FAME_FULL on
## a log scale, and pays for itself:
##   * purses: up to PURSE_BONUS more when both men are famous
##   * crowds: up to CROWD_DB louder (the fight screen)
##   * sponsors: more offers and up to SPONSOR_BONUS more pay (PlayerCareer)

const FAME_FROM := 1000.0
const FAME_FULL := 1000000.0
const PURSE_BONUS := 0.30
const CROWD_DB := 4.0
const SPONSOR_BONUS := 0.5
## A fight's effect on each man's fans: a share of what he has, plus a
## base number of new fans (so a nobody can get going).
const WIN := 0.08
const KO_WIN := 0.14
const TITLE_WIN := 0.40
const LOSS := -0.10
const DRAW := 0.02
const EXCITING := 8.0                ## An excitement rating this high...
const EXCITING_GAIN := 0.10          ## ...wins both men this share more.
const DULL := 4.0                    ## One this low...
const DULL_LOSS := -0.05             ## ...loses them this share.
const BASE_GAIN := 250
const FADE := 0.01                   ## A month without a fight.
const MIN_FANS := 100
## Starting fan bases: from FAME_FROM / 2 for the bottom man up to about
## START_TOP for the champion, more for a knockout artist.
const START_TOP := 600000.0
const PLAYER_START := 300
const PROSPECT_FANS := Vector2i(400, 1500)


## 0 - 1: how famous [param b] is.
static func fame(b: BoxerData) -> float:
	if b == null or b.fans <= FAME_FROM:
		return 0.0
	return clampf(log(b.fans / FAME_FROM) / log(FAME_FULL / FAME_FROM), 0.0, 1.0)


## How much bigger a fight between [param a] and [param b] pays.
static func purse_factor(a: BoxerData, b: BoxerData) -> float:
	return 1.0 + PURSE_BONUS * (fame(a) + fame(b)) / 2.0


## Extra crowd volume (dB) for a fight between [param a] and [param b].
static func crowd_db(a: BoxerData, b: BoxerData) -> float:
	return CROWD_DB * (fame(a) + fame(b)) / 2.0


## Starting fans for the man at [param index] of a [param count]-man division.
static func starting(b: BoxerData, index: int, count: int, rng: RandomNumberGenerator) -> int:
	var standing := 1.0 - float(index) / float(maxi(count - 1, 1))
	var ko_rate := float(b.kos) / maxf(b.wins, 1.0)
	var q := clampf(standing * 0.85 + ko_rate * 0.15 + rng.randf_range(-0.08, 0.08), 0.0, 1.0)
	return roundi(FAME_FROM / 2.0 * pow(START_TOP / (FAME_FROM / 2.0), q))


## Updates both men's fans after [param f] is fought (results and
## excitement known). Returns how many fans each gained or lost [red, blue].
static func after_fight(f: Fixture) -> Array[int]:
	var out: Array[int] = [0, 0]
	var winner := f.winner()
	var stoppage: bool = f.result.get("method", "") in ["KO", "TKO"]
	for corner in 2:
		var b := f.red if corner == 0 else f.blue
		var share := DRAW
		if winner == b:
			share = KO_WIN if stoppage else WIN
			if f.title and f.summary.get("new_champion", false):
				share += TITLE_WIN
		elif winner != null:
			share = LOSS
		if f.excitement >= EXCITING:
			share += EXCITING_GAIN
		elif f.excitement < DULL:
			share += DULL_LOSS
		var before := b.fans
		b.fans = maxi(roundi(b.fans * (1.0 + share)) + (BASE_GAIN if winner == b else 0), MIN_FANS)
		out[corner] = b.fans - before
	return out


## A month without a fight: a few drift away.
static func fade(b: BoxerData) -> void:
	b.fans = maxi(roundi(b.fans * (1.0 - FADE)), MIN_FANS)


## "450K FANS", "1.2M FANS", "800 FANS".
static func text(b: BoxerData) -> String:
	return "%s FANS" % count_text(b.fans)


static func count_text(n: int) -> String:
	if n >= 1000000:
		return "%.1fM" % (n / 1000000.0)
	if n >= 10000:
		return "%dK" % roundi(n / 1000.0)
	if n >= 1000:
		return "%.1fK" % (n / 1000.0)
	return str(n)
