# Changelog

Every build bumps the last number of the version while the game is a
prototype. The version lives in `project.godot` (`application/config/version`)
and is shown on the main menu.

## 0.1.61

* Ring walks (TODO 7): a big fight - a title fight, a grudge match, the
  player's own fight once he is a professional, or two famous men -
  starts with the lights going down and a spotlight following each man
  in from outside the ring to his corner, challenger first ("IN THE BLUE
  CORNER" over his name in his corner's colour), then the champion ("THE
  IBC HEAVYWEIGHT CHAMPION"), who raises the belt over his head as the
  crowd roars; a grudge match's villain is booed instead. About seven
  seconds, then the tale of the tape; tap to skip. `--show=ringwalk`
  captures one.

## 0.1.60

* Hall of Fame and records (TODO 8): the season keeps its history
  (scripts/world/history.gd, saved with a career): every IBC title reign
  (when it began and ended, how, and its defences), the all-time records
  (fastest knockout, best fight, most knockdowns in a fight, biggest purse,
  most title defences, longest reign), and the Hall of Fame - a man goes in
  when he retires if he held the title, or won 30 fights at 80% or better
  (the paper reports it). A new HALL OF FAME screen (CHAMPIONS, RECORDS,
  HALL OF FAME tabs), opened from the career page or POUND FOR POUND; in a
  career its RECORDS page also shows where the player's boxer stands among
  everyone there has been (title defences, wins, knockouts). Older saves
  start their history from the month they were saved.

## 0.1.59

* Popularity and fans (TODO 3; scripts/world/fans.gd). Every boxer has a
  fan base (the champion of a new world about 600K, the bottom man about
  1K, the player's boxer 300; new prospects 400 - 1,500). Wins grow it
  (8%, 14% by knockout, plus 40% for winning a title), exciting fights
  (8+) add 10% for both men and dull ones (under 4) cost 5%, a defeat
  costs 10%, and it fades 1% in a month without a fight. Fame (a log scale
  from 1K to 1M fans) makes purses up to 30% bigger, the crowd up to 4 dB
  louder, and for the player more sponsor offers and up to 50% more pay.
  Shown on the career page (under OVERALL), in the news after each of his
  fights, and on every profile ("MIDDLEWEIGHT - 1 OF 30 - 600K FANS").
  Older saves get fan bases by standing when loaded.

## 0.1.58

* Mandatory challengers (TODO 4). Each champion's mandatory challenger is
  the best of the top three contenders he hasn't fought in 18 months
  (usually the No. 1). Nine months after he last faced him (or won the
  title) the mandatory defence is due and is booked as soon as both are
  free (marked MANDATORY on the fight card and the tale of the tape, and
  in the paper's title story). A protective manager may duck a challenger
  clearly better than his man; a champion still without his mandatory 12
  months on is stripped and the title goes vacant (the paper reports it).
  The player as champion is warned in the news and on the career page,
  and the challenger offers him the fight; if he lets it run out he is
  stripped. In a three-year test each division had two or three
  mandatory defences, each against a different man, and with protective,
  weaker champions two were stripped.
* Fight cards: a title fight's top line is "IBC TITLE - GRAND ARENA" (or
  "MANDATORY TITLE DEFENCE"), which always fits.
* Saves keep when each champion last faced his mandatory challenger
  (older saves start the count from the month they were saved).

## 0.1.57

* The newspaper looks like a newspaper: dark ink on an off-white sheet,
  with a shadow, laid over the screen. THE RINGSIDE GAZETTE masthead sits
  between double rules with the issue number, date and price. The front
  page has the headline, a sepia "photo" of the main fight (the winner with
  his arms up and the loser hanging his head; two men who drew; two rivals
  squaring up before a grudge match - drawn with the game's own boxers)
  beside its story, and the round-up as a printed list (six lines, four
  under a long story; the rest are inside). The other stories and IN BRIEF
  run down a side column. The player's name is in red ink, and YOUR FIGHT
  over his story. RESULTS is a printed table: WINNER BT LOSER, the result
  and its kind, rounds, purse and rating, title fights marked, on one page.
  The paper now records who is in its photo (older papers pick their main
  fight).
* FixtureTable, no longer used, is gone.

## 0.1.56

* The career page, redesigned to look cleaner and more modern: the menu
  is a column of quiet buttons down the left, with NEXT WEEK (or FIGHT
  NIGHT) as a gold button at its foot; the boxer's panel has his portrait
  and name with six tiles (OVERALL, RANKING and his level, RECORD and his
  knockouts, HEALTH, MONEY and his earnings, SPONSOR and any offers); his
  skills are bars with this week's gains; the training panel shows his gym
  and rent and the latest three lines of news (was one); and the panels
  have quiet borders, gold kept for what matters.

## 0.1.55

* The Fixtures screen is now a fight-night board: a column for each
  division (lightest first, with how many fights it has), each fight a
  card (FightCard) instead of a row of a table. A card has the rounds and
  venue (and the month, on BOOKED) along the top, each corner on its own
  line with a red or blue mark, his ranking, name and record, and the
  purse along the bottom; once fought, the winner is gold and the loser
  dim, with the excitement rating ("8.7/10") and the result as a badge -
  red for a knockout or stoppage. Title fights and the player's fight have
  a gold border (the belt, or YOUR FIGHT), and his fight comes first in its
  column. With 9 - 10 fights a month everything is on one screen (no more
  pages); BOOKED scrolls down each column.

## 0.1.54

* Fewer fights a month: each division's fight night has room for three
  fights (Matchmaker.MONTH_FIGHTS; the player's own comes on top), so a
  month has 9 (10 with the player's) instead of 10 - 18 (13 on average).
  A boxer now fights two or three times a year. When more men want a fight
  than there is room for, a champion whose defence is due goes first, then
  whoever has waited longest. In three trial careers the player's
  middleweight became champion in months 67, 82 and 128.
* To-do list: seven new ideas (a commentary ticker, popularity and fans,
  mandatory challengers, a weigh-in and press conference, training camp
  focus, ring walks, a Hall of Fame), and the open list renumbered easiest
  first.

## 0.1.53

* Special punches (TODO 3): the OVERHAND RIGHT (looped over the top of the
  guard) and the WINDMILL (a wild, swinging haymaker), each with its own
  animation. Three or four men in each division have one (at most one
  each: the overhand mostly the hard punchers, the windmill showboats and
  brawlers), and now and then a new prospect. Both hit hard and are likely
  to land big, but are slow and tiring, and the other man sees them coming
  (he reacts to them and slips them more often). A boxer throws his now
  and then from range, more when the other man is hurt or on KNOCK HIM
  OUT; a landed one shows "OVERHAND!" or "WINDMILL!" over him and lifts
  the crowd. Against his double without one, a man with a special wins 51 -
  59% of the time. The player's boxer learns one from his trainer once his
  power reaches 65 with three knockout wins (the windmill for a Brawler or
  Showboat, the overhand for anyone else). Shown on the profile (SPECIAL,
  in place of FIGHTS, which the record already gives), on the tale of the
  tape (SLUGGER + OVERHAND) and on the career page. The pose sheet has a
  new row for them.
* `--show=special` (with `--specials`: red has the overhand, blue the
  windmill) captures a special punch landing.

## 0.1.52

* To-do list renumbered: the five open items are now 1 - 5, easiest first
  (earlier changelog entries use the old numbers), and the finished ones
  are listed by build.

## 0.1.51

* Division balance: easier at the bottom, harder at the top. (TODO 19)
  * Each division starts spread out by ability: its best man about 74
    overall and its worst about 42, each keeping his own strengths and
    weaknesses (BoxerGenerator.SPREAD_*). Before, everyone was rolled
    around 60 and the weakest man was 53 - 55, well above a new boxer
    (about 45). Now places 21 - 30 average 46 - 48 at the start.
  * The prospects who replace retired men arrive raw (about 46 overall,
    was about 60) and grow from there, so the bottom of a division stays
    beatable: in trial careers places 21 - 30 average 51 - 58 after seven
    to ten years (was 59 - 69).
  * The champion and the top five train like men in the best gyms (1.8
    times the gains, and still climbing until a skill reaches 70 rather
    than 60; Training.TOP_*), so the top keeps pace with a well-trained
    player: the top five average 79 - 85 after seven to ten years (was
    76 - 80). The player's boxer reached the title in four trial careers
    (months 69 - 81), with more defeats on the way than before.
* `tools/trial_career.gd --field`: prints the strength of his division each
  year (the champion, places 1-5, 6-10, 11-20, 21-30 and the weakest man).

## 0.1.50

* Screenshots updated for the 0.1.49 style changes.
* A check of 0.1.49 with `tools/trial_career.gd` (three ambitious
  middleweight Boxers): all three became champion, in months 69, 104 and
  147 (contender in months 50, 76 and 141). In 0.1.44 they took 71, 88 and
  101 - but 0.1.47's new names also made a new world, so the two are not a
  like-for-like comparison. One of the three had a much harder climb
  (25-17-1); TODO 19 (easier at the bottom, harder at the top) is the next
  step for the career's difficulty.

## 0.1.49

* Style balance below world class. At skill 60 Sluggers won 88% of their
  fights and Brawlers 71%, while Counter and Evasive boxers won 24 - 28%:
  the careful styles' defence needs ring sense a novice hasn't got, and
  the Brawler's toughness and Slugger's power bonuses made trading pay.
  Now a style grows into its full character with the boxer's overall
  rating (in full from 85, world class; FightSim.style_growth): below that
  every style is a little nearer the others in how keen it is to throw,
  its favourite distance and its punch mix (BoxerAI.NOVICE_PULL), the
  toughness and power bonuses count for less, and Counter and Evasive
  boxers slip more punches (FightSim.NOVICE_SLIP, fading out by world
  class). In `tools/style_matrix.gd` every style now wins 44 - 58% of its
  fights at skill 60 and 44 - 56% at skill 45; world class is unchanged
  (42 - 57%). (TODO 16)

## 0.1.48

* Rivalries and hype (`scripts/world/rivalries.gd`). Two men who have
  fought build up bad blood (more for a close decision or a draw,
  knockdowns, a title fight and every rematch; it fades by half over 18
  months), worked out from their fights so saves are unchanged. Enough of
  it makes their next fight a grudge match: a purse up to 50% bigger (the
  schedule's offer says so), a bigger venue, a "BAD BLOOD" story in the
  paper the month before with their series and trash talk, GRUDGE MATCH
  and a TRASH TALK row on the tale of the tape, and a crowd that boos the
  villain (the man who leads their series) when he walks out, lands a big
  punch or scores a knockdown - a new synthesized boo, and "BOOO!" over
  his head. (TODO 14)
* Screenshots updated for the new names (0.1.47).

## 0.1.47

* Names: every country has many more first names and surnames (24 - 56
  each, was 6 - 15), and a boxer's first name is never one already used in
  his division where his country's list allows (new prospects too). Over
  five different worlds there are now 82 - 85 different first names among
  the 90 boxers (was 69 - 74), no repeats inside a division (was 3 - 8) and
  no name more than three times (was up to five). Well-known boxers'
  surnames were left out so the mix can't make up a real champion's name,
  and no full name is longer than before (22 letters). The world's boxers
  have new names as a result. (TODO 20)

## 0.1.46

* Arranging a fight: the reply to an offer (HE SAYS YES! / HE SAYS NO) is
  now all at full size. It used to be one line of news shrunk to fit, so
  the long "fight arranged" line came out smaller than "turned down". Now
  it shows his name, then on separate lines when and where the fight is
  (or that it is for the title), the purse and your stake, and the head to
  head; or the offer he turned down and that he won't talk again this
  week. (TODO 17)

## 0.1.45

* To-do list: four new items (17 - 20: the fight offer reply's text size,
  special punches, easier bottoms and harder tops to the divisions, fewer
  repeated first names), and the list is now one table of open items,
  quickest first, with the finished ones listed under it.
* A check of 0.1.44 with `tools/trial_career.gd`: three ambitious
  middleweight Boxers became contenders in months 63, 76 and 80 and all
  three became champion (months 71, 88 and 101); before the change one of
  three did (month 71).

## 0.1.44

* Style balance: the Boxer style is no longer the weakest at the top. Like
  the Brawler's toughness and the Slugger's power, it now has strengths of
  its own: a snapping jab (15% more damage, and so more points with the
  judges), slicker defence (4% more chance to slip a punch), a shorter
  pause after punching (0.4 - 0.8 s, was 0.6 - 1.2), a little more distance
  (he works from the end of his range, 0.60 body heights, was 0.52) and a
  better chance to counter after blocking or slipping a punch. In
  `tools/style_matrix.gd` (two copies of one boxer, only the style
  different), at world class (skill 85) a Boxer now wins 57% of his fights
  at middleweight and 52% at lightweight (was 35% and 31%), and every style
  is between 42% and 59%. Other styles' pairings are unchanged. (TODO 6)
* Found on the way: below world class (skill 60) Sluggers (88%) and
  Brawlers (71%) still beat every careful style; a Boxer is up from 36% to
  44%. Added to the to-do list as item 16.
* `tools/style_matrix.gd`: `--only=<style>` fights just that style's
  pairings, and a KO LOST column.

## 0.1.43

* Added `tools/style_matrix.gd`: every fighting style against every other
  with nothing else different (two copies of one boxer, same skills and
  size), each pairing fought both ways round, with each style's win share
  and output (punches thrown and landed, big punches, clean punches taken).
  For checking the Boxer style's weakness (TODO 6).

## 0.1.42

* Added `tools/trial_career.gd`: plays whole careers for the player's boxer
  with no graphics - an ambitious manager (the highest-ranked man he may
  fight, the best gym he can afford) or a casual one - and reports the
  month he becomes a contender and the champion, so the career balance can
  be re-checked after any change (--division, --style, --careers, --seed,
  --months, --yearly for his overall and ranking each year). The other two
  divisions' fights are called off by default (--whole-world keeps them),
  which makes it three times as fast. (TODO 12)
* A first check with it: three ambitious middleweight Boxers became
  contenders in months 62, 65 and 72, and one became champion in month 71 -
  in line with the 0.1.33 checks.

## 0.1.41

* The newspaper gives the player's own fight a story of its own, marked
  YOUR FIGHT, with his name picked out in gold: a headline from his side
  ("RICCI STOPS FONSECA IN FOUR", "HUANG HANDS RICCI HIS FIRST DEFEAT"),
  how it went, his share of the purse, what it did to his ranking ("AND
  CLIMBS FROM NO. 25 TO NO. 21 IN THE LIGHTWEIGHT RANKINGS") and his record
  now, plus the head to head for a rematch. It leads the paper unless there
  is a title fight or a feature, and otherwise comes straight after the
  main story; a title fight of his is told as the title story, with his
  record added. Before, his fight was just the first line of the round-up.
  (TODO 9)

## 0.1.40

* Saved careers can be renamed and deleted (CAREER > CONTINUE SAVED
  CAREER). RENAME gives a save a name of your own (up to 32 letters),
  which later saves of that career keep; an empty name goes back to the
  boxer's name. DELETE asks first. (TODO 8)
* The list of saves is wider, with the name on the left and the month
  right-aligned in its own column (long names used to push the month off
  the end), and double-clicking a save loads it.

## 0.1.39

* Knockout times read true: during a count the round clock now runs at
  real speed (a count of ten takes ten seconds off it), not three times
  as fast as in the rest of the round. Before, any man knocked down in a
  round's last 30 seconds was recorded as stopped at 3:00 - over a third
  of all knockouts (36% in a test of 180 ten-round fights). Now it is
  only those counted out as the bell goes (14%), and the rest show the
  real time on the results band, the fight stats and the fixtures archive.
  Knockouts are no more or less common (69 and 71 of the 180). (TODO 4)

## 0.1.38

* Pound for pound: each row is now a button (it lights up like the Boxers
  list) that opens that boxer's profile. From there PREV and NEXT step
  through the top ten ("HEAVYWEIGHT - POUND FOR POUND NO. 3") and BACK
  returns to the list, on the row you came from. (TODO 7)

## 0.1.37

* New boxer: HEIGHT and WEIGHT pickers under the portrait, with DIVISION
  and STYLE. Height moves an inch at a time and weight a pound (5 lb at
  heavyweight), always inside his division's range; changing division
  picks a new size inside the new range. A taller boxer has a longer
  reach in the ring. The picture loses some empty spotlight at the top to
  make room (the boxer is drawn the same size), and the size line under
  OVERALL has gone, since the pickers show it. (TODO 3)

## 0.1.36

* Career page: the date is now a large line across the top (WEEK 2 OF
  JANUARY 2027), with the weeks to fight night on the right - and FIGHT
  NIGHT itself in the last week of the month. (TODO 2)
* Career page: his six skills are shown at the top of the training panel,
  three to a row, with what this week's session added beside each one in
  green. The caption under the chosen session now only shows what the
  strip can't (RECOVERY +0.7, HEALTH +12%), so it no longer runs over.
  (TODO 1)
* Career page: the next fight's date line no longer shrinks to fit
  ("MARCH 2027 - 6 ROUNDS - $593"; was "END OF MARCH 2027 ...").
* The menu buttons are a little shorter (48 px) to make room.

## 0.1.35

* The STRENGTH skill is now shown as TOUGHNESS everywhere on screen (new
  boxer, profile, tale of the tape, the WEIGHTS session and its gains): it
  is how well he takes punishment, not how hard he hits. (TODO 5)

## 0.1.34

* Added `TODO.md`: the to-do list, each item ranked by effort (XS - XL) -
  the requested changes, items left over from earlier, and ideas.

## 0.1.33

* The computer's boxers no longer all become world class: their monthly
  gains (training and youth) shrink as a skill climbs past 60, so a
  prospect improves quickly while he is raw but levels off in the 70s
  unless he was gifted to begin with. Before, every young prospect kept
  climbing, and after five years each division's top ten averaged 88-90
  overall (best 94-97) - far beyond what the player's boxer can reach.
  Now they average about 77 (best 83-88), so a well-trained boxer can
  rise above the pack.
* Screenshots updated for the 0.1.32 monster changes.

## 0.1.32

* Training: a skill that is still low improves faster (a catch-up bonus
  for any skill under 70, was under 62) and a high one more slowly (the
  last points before world class come harder), so a boxer gets going
  sooner but gains less later in his career. Moving up a gym every couple
  of years he is about 66 overall at 22 (was 64) and 85-86 from 30 (was
  87-88).
* Lightweight and middleweight monsters can be beaten: they have a little
  less chin and strength (chin 70-82 / 72-84, was 78-92) and only a
  quarter of the monster punch and aggression bonuses (heavyweights keep
  them all). A world-class challenger (88 overall) now beats them about
  one fight in three; before, never.
* A new career's boxer starts with recovery 50 (was 35). Recovery, how
  much his corner gets back between rounds, isn't on the setup screen, and
  starting low left him fading late in fights.

## 0.1.31

* The Performance Centre costs $2,000 a week (was $4,000), so a successful
  semi-pro can afford it for the last push into the professional ranks.

## 0.1.30

* Professional purses are smaller: $2M - $60M (was $5M - $100M), most
  between $2M and $20M; only a heavyweight title fight between the
  champion and the number 1 reaches $60M.
* Professional sponsors pay a quarter of a usual purse for three months
  (was half); semi-pros 40%, amateurs still half.
* A new lightweight also starts with stamina 40 (as well as speed 45): the
  lighter men go the distance more often, so fitness counts for more.

## 0.1.29

* The purse is paid by the venue: the player puts up a stake of 5% (LOW
  offer) to 10% (HIGH offer) of it, paid when the fight is agreed (was:
  half the purse had to be in the bank). Calling a fight off loses the
  stake (was: a quarter of the purse). The offer shows each stake.
* Sponsors pay in step with purses: three months is worth about half the
  usual purse for a fight at his ranking (six months 1.8 times, a year 3.2
  times), instead of fixed bands that jumped from thousands to millions.
  Local, regional, national and global sponsors now follow his level.
* Ladder rankings: beating a higher-ranked man takes his place and one more
  (two more by knockout), and any other win moves a boxer up one place
  (was: only a win over a higher-ranked man counted, and only up to his
  place). Applies to every boxer.
* Training takes longer to make a boxer world class: the higher a skill,
  the slower it improves, and the gyms' boosts are smaller (x1.25, x1.5,
  x1.8, x2.2; were x1.3, x1.7, x2.2, x3.0). A raw beginner still catches up
  quickly (about 64 overall after two years, level with the amateurs
  around him), but moving up a gym every couple of years he is about 80 at
  26 and 85 at 28 (was 93 at 26 and 96 at 28); at the Local Gym alone
  about 82 at 28 (was 94).
* Gyms and recovery centres cost less, roughly in line with each level's
  purses now that sponsors pay less: Boxing Club $100 a week (was $400),
  Fight Academy $600 ($2.5K), Performance Centre $4K ($12K), Olympic
  Complex $20K ($50K); Physio Clinic $75 ($300), Sports Injury Clinic $500
  ($2K), Private Hospital $3K ($9K), Elite Medical Institute $15K ($40K).


* Pound for pound: P4P TOP 10 on the Boxers screen lists the ten best
  boxers in the IBC across all three divisions. Each is rated on his record
  (wins and knockouts against losses, counting for more the higher he
  stands in his division) and on this season's fights, where a win or a
  knockout over a higher-ranked man is worth more and a loss to a
  lower-ranked one costs more. The list shows division, ranking, record,
  knockouts, best win this season (where that man was ranked, and how) and
  the score.

## 0.1.27

* New boxer screen: GLOVES and BOOTS colours to choose as well as TRUNKS.
  He wears his own gloves in the ring whichever corner he is in (the
  computer's boxers keep their corner's red or blue). DIVISION and STYLE
  moved under his portrait (a little smaller) to make room.
* Starting skills by division: a lightweight starts with speed 45, a
  middleweight with speed 40 and power 40, a heavyweight with power 45
  (the rest 35). Points already spent stay with him if he changes
  division.
* Fixed: the month only moved on if you read the paper after fight night.
  Now it ends the moment the last fight is done (on fight night - the
  fights can't be fought earlier in the month), and READ THE PAPER is just
  for reading it.
* The player's own fight is always fought in the ring: on fight night the
  fixtures button reads YOUR FIGHT and goes to the ring; PLAY MONTH (which
  never simulates his fight) comes after.
* In his own fights the player is in his boxer's corner:
  * Between rounds, ORDERS for the next round (the bell waits): HANDS UP,
    STAY SAFE / STICK TO THE PLAN / TURN UP THE HEAT / TAKE HIM OUT.
  * Once a round, a shout for 15 seconds (buttons along the bottom of the
    ring, or A / D / K): ATTACK! (about 50% more punches), DEFEND! (about a
    third fewer, more guarding and slipping, fewer big shots taken) or
    KNOCK HIM OUT! (as many punches as ATTACK!, more power punches, about
    three times the big punches - and about three times the big counters
    coming back).
* All trainers' corner advice uses the same words (TURN UP THE HEAT!,
  HANDS UP, STAY SAFE!, STICK TO THE PLAN!, TAKE HIM OUT!).
* Developer: `--manage=<0|1>` puts the player in a corner of any fight,
  and `--show=orders` captures the orders between rounds.


* Smaller venues have quieter crowds: the cheering, the roars and the
  crowd's reaction to the judges' scores are 11 dB quieter at the Small
  Town Gym, 7 dB at the City Gym and 3.5 dB at the Boxing Hall than at the
  Grand Arena (the murmur was already quieter in small venues).

## 0.1.25

* The crowd reacts a moment after the punch: its roars and cheering now
  start 0.25 - 0.4 seconds after the thud (a little different each time),
  instead of on the same instant.

## 0.1.24

* Less blood on big punches: 8 - 13 drops a punch (was 14 - 22), fewer of
  them the bigger 2-pixel drops (30%, was 45%), and at most 60 stains on
  the canvas (was 90).

## 0.1.23

* Fixed: a tall boxer could spend a whole fight walking forward without
  throwing a punch (seen with Kassymov against Watanabe). His walk out of
  the corner only ended at his favourite distance, which shrinks while he
  waits to throw; for a big man it could shrink below how close two boxers
  can stand, so he never got there. The walk out now also ends as soon as
  he can land a punch. Kassymov now stops Watanabe in 2 - 4 rounds;
  knockout rates overall are about where they were.
* The tale of the tape has BACK and FIGHT! buttons. BACK (or Esc) goes back
  to where the fight was chosen - the fixtures, the exhibition picker or
  the menu - with nothing recorded.
* Esc during a fight no longer walks out of it: it pauses, with RESUME,
  SKIP TO RESULT (the rest of the fight is fought at once, then the
  verdict) and, for a fight that counts for nothing, QUIT FIGHT. A season
  fight can't be abandoned and re-watched for a different result. Esc after
  the verdict goes to the fight stats.
* Developer: `--show=pause` captures the pause menu.


* Results pages: the small type under each result is shorter - UD, SD or
  MD under POINTS, UNANIMOUS / MAJORITY / SPLIT under DRAW, 3 KNOCKDOWNS
  under a TKO, and nothing under a KO - and stays inside the RESULT column.

## 0.1.21

* Round-up: a decision now reads "(POINTS)" instead of UD / SD / MD, and a
  draw is just "DREW".
* Results pages (the newspaper's RESULTS and the Fixtures' LAST MONTH): the
  RESULT column says KO 7, TKO 3, POINTS or DRAW, with the full verdict in
  small type underneath for the record: UNANIMOUS / SPLIT / MAJORITY
  DECISION, UNANIMOUS / MAJORITY / SPLIT DRAW, KNOCKOUT or TECHNICAL
  KNOCKOUT. The RESULT column is a little wider (PURSE a little narrower).

## 0.1.20

* The round-up's rules between fights are gone again.
* Every round-up result fits on one line (at most 49 characters; the
  longest names make 43), and says how it ended more clearly: "COTE BEAT
  SMITH (KO R3).", "(TKO R10)", "(UD)", "ZHANG AND WILLIAMS DREW
  (SPLIT).". A rematch adds the series from the winner's side when it
  fits: "COLON BEAT LYSENKO (KO R2), LEADS 2-0." (or LEVEL / TRAILS).

## 0.1.19

* The newspaper's round-up has a faint rule between each fight, so every
  result (and any two-line one) reads on its own.

## 0.1.18

* The Ringside Gazette's date line moves up to sit midway between the
  masthead and the tabs (13 px above, 10 px below; it was 2 px from the
  tabs).


* Head to head records, from every fight the two men have had this season
  (exhibitions don't count):
  * Schedule: a VS YOU column with your record against each man (your wins
    first, gold if you lead, "-" if you have never met), and the purse
    offer says FIRST MEETING, YOU LEAD 2-0, HE LEADS 1-0 or ALL SQUARE.
  * Tale of the tape: a HEAD TO HEAD row with each man's wins, or FIRST
    MEETING (the tape is a row taller).
  * Newspaper: a rematch says so ("IT WAS THEIR SECOND MEETING: MURRAY
    LEADS THEIR SERIES 2-0."), in the round-up just the series. The
    player's own fight now always heads the round-up.
* Developer option `--career=<path>` loads a saved career (a fight scene
  then shows his next fight).


* New boxer screen: POINTS AVAILABLE (was POINTS LEFT) now sits at the top
  of the SKILLS box, level with NAME and SURNAME, so the six skills line up
  with the six pickers beside them (DIVISION to TRUNKS).
* Bigger amateur purses: the amateur range is now $1.2K - $5K (was $200 -
  $10K), before the usual cuts for a non-title fight and the division. The
  bottom fight of all, two lightweights, pays about $500 (was about $85);
  at heavyweight about $850. The best amateur fights now pay the same as
  the lowest semi-pro ones, so purses climb steadily up the rankings.


* New boxer screen tidied: the BOXER and SKILLS boxes are the same height
  and their rows line up (POINTS LEFT sits level with TRUNKS); NICKNAME and
  FROM start and end level, and the lists show whole rows only (no half
  rows when they scroll).
* Fewer fight offers at the start: offers piled up over the warm-up before
  January (five at the start of a career). Now only January's count, a
  manager who fancies the new man only sometimes makes the offer, and no
  more than two offer in a month. Sponsor offers for an unknown are rarer
  too. In a test of four new careers over four months: 0-1 fight offers
  and 0-2 sponsor offers a month.
* A new career no longer starts with everyone around him booked for months
  ahead: their fights after January are called off so he has men to
  approach in Schedule.
* Developer options for the career screenshots: `--train=<0-4>` and
  `--offers=<n>`.
* Training has a fifth choice, RECOVERY: no skill gains, but extra health
  back that week (more at a better recovery centre).
* The training buttons are tinted steel blue so they stand apart from the
  menu buttons below.
* Fight offers read "OFFERING A FIGHT", in columns: ranking (right-aligned),
  name, then the offer. The Schedule list uses the same words.
* A new boxer starts with every skill at 35 (was 25) and 45 points to spend
  (was 40), and with $5,000 (was $20,000).

## 0.1.14

* Main menu: START is now **EXHIBITION** and SEASON is now **CAREER**.
* **Exhibition**: the Boxers list in pick mode. Choose the red corner, then
  the blue (any division), or RANDOM to let the computer choose, then
  FIGHT!. Exhibitions are 3 rounds and count for nothing: no record, purse
  or ranking change. After the fight, NEW EXHIBITION picks again.
* **Career** pops up START NEW CAREER, and CONTINUE SAVED CAREER when
  there are saved careers (a list, newest first).
* **New boxer** screen: a random look to start with; name and surname;
  division (Lightweight by default), style, skin, hair colour, haircut and
  trunks colour with < and >; a nickname from ten made up for him or none;
  scrolling lists of countries and their cities; every skill at 25 with a
  pool of 40 points to spend with - and +.
* **Career page**: the boxer's portrait, overall rating, ranking, level,
  record, health, money ($20,000 to start), earnings, sponsor and rent; his
  next fight and the fight offers; the week's training (WEIGHTS, SPEED,
  STAMINA or PUNCHING, one a week, the rest greyed out); and SCHEDULE,
  FACILITIES, FIXTURES, NEWS, BOXERS, SAVE, MAIN MENU and NEXT WEEK (FIGHT
  NIGHT in the last week of the month).
* **Facilities**: five gyms from the free Local Gym to the Olympic Complex
  and five recovery centres from the Local Day Spa to the Elite Medical
  Institute, rented by the week; and sponsors - a long list of made-up
  firms, from local shops to global brands, offering a one-off payment
  for 3, 6 or 12 months depending on how valuable the boxer is.
* **Schedule**: the men he may fight (4 above to 6 below in his division,
  free, plus anyone who has asked), five purse offers from LOW to HIGH
  (half the purse must be in the bank), keen men nearly always accept and
  unsure ones are swayed by the money; one fight at a time, with CANCEL
  FIGHT for a forfeit of a quarter of the purse.
* A boxer who isn't fully recovered starts a fight with less health.
* Careers are saved in `user://careers/`: at the start, at every month
  end, on SAVE and when going back to the main menu.

## 0.1.13

* The new IBC belt, design B (Classic): a black strap, lit along its top
  edge and stitched in silver so it stands out on the dark screens. It has
  a big oval silver centre plate, engraved with a ring and a star, and a
  smaller riveted silver plate either side. It is drawn a little bigger:
  64 x 24 on the name plates and fixtures, 96 x 36 in the Boxers list and
  128 x 48 on the profile.

## 0.1.12

* Developer tool: `scenes/debug/belt_sheet.tscn` shows the current IBC
  belt and four candidate designs (Classic, Crest, Globe, Jewel) at the
  sizes the game uses and in a Boxers list row, so one can be chosen. The
  pictures are in `docs/design/`. The game itself is unchanged.

## 0.1.11

* Big punches spray blood instead of flashing: drops fly off away from the
  puncher and leave spots on the canvas for the rest of the fight.
* Between rounds, once a boxer sits down in his corner his health and
  energy bars climb to where his corner can get him. They move quickly at
  first, then ease. Stamina and the recovery stat decide how far they go,
  and the corner does less in later rounds.
* The crowd cheers longer: a cheering loop swells for significant strikes,
  one-twos and big punches, longest for knockdowns (through the count) and
  the winner's name, and holds a while before it dies away.
* Monsters: two of the best boxers in each division are knockout artists.
  They have huge power, a granite chin and records with 90-100% KOs. They
  hit harder, land more big punches, knock men down more often and come
  forward looking for the finish.
* Glass jaws: one boxer per division looks and punches like a monster but
  has a poor chin. A significant punch on it is more than twice as likely
  to put him down, and he is slower to get up.
* Knockdowns and damage are scaled by fight length, so 10- and 12-round
  fights no longer end early most of the time.
* Excitement ratings re-centred to suit.
* Managers no longer arrange a rematch within 9 months unless there is no
  one else to fight.

## 0.1.10

* The season. SEASON on the main menu opens the Fixtures screen,
  starting in January 2027.
  - Each month the managers arrange fights two months ahead. That is the
    training camp, where the boxer trains 50% harder.
  - Everyone fights three or four times a year, at least three months
    apart, and about a quarter of the boxers fight in any month.
  - Opponents follow the challenge rules: no more than 4 places above or
    6 below in his own division, only the bottom two available men of the
    division above, only the top three of the division below.
  - Each manager picks by type: the biggest purse, the weakest man, or
    anyone at all.
* Champions defend often, and at least once a year. A retiring champion
  leaves the title vacant, and the two best contenders fight for it.
* Fight night is the end of the month. Watch any fixture in the ring, or
  PLAY MONTH to have the rest fought: every fight is a full simulation by
  the same fight engine, run in the background with results filling in
  as they come. BOOKED and LAST MONTH tabs show what's coming and what
  happened.
* Month end: boxers train and age (young men improve, from 32 skills
  fade), old boxers retire and young prospects replace them.
* The monthly newspaper, THE RINGSIDE GAZETTE.
  - Title fights make the main headline (new champions first), with more
    stories under it.
  - Professional fights rated 9 out of 10 or better, with a top-ten man in
    them, get a feature.
  - A round-up of the other results.
  - IN BRIEF: rankings climbers in the player's division (middleweight for
    now), retirements and new faces.
  - A results page with every fight's rating.
* Excitement ratings: every fight is rated out of 10. Most fall between 3
  and 7, 9+ is rare and 10 is next to impossible.
* Post-fight stats: after the verdict, CONTINUE opens a full screen of
  both boxers' numbers side by side (thrown, landed, accuracy, jabs, power
  punches, significant strikes, big punches, one-twos, punches avoided,
  knockdowns, health). It also shows the result, purse, ranking changes
  and the match rating.
* Purses never go past their level's top figure ($100M at the most).

## 0.1.9

* Rankings: every division is ranked from top to bottom and split into
  thirds, which are the boxers' levels. The top third is Professional
  (12-round fights), the middle Semi-Pro (10 rounds) and the bottom
  Amateur (6 rounds).
* The IBC title: one per division, held to begin with by the division's
  best man. The champion is listed as "C" with his belt (black, with a
  silver centre plate and a smaller silver plate either side) beside his
  name: in the Boxers list, on his profile and on his name plate in the
  ring (under his record). His ranking is shown in gold on the tale of the
  tape.
* Title fights end with "...AND STILL IBC HEAVYWEIGHT CHAMPION" or
  "...AND NEW IBC HEAVYWEIGHT CHAMPION" as the winner's name is called.
  A drawn title fight leaves the champion with his belt.
* Purses: each fight is worth an amount set by the two boxers' level and
  rankings. Amateur fights pay a few hundred dollars ($10K at most),
  Semi-Pro mostly $5K-$25K ($50K at most), and Professional fights tens of
  millions, up to $100M for a heavyweight title fight. Fights without a
  title pay 70%, middleweight fights 80% and lightweight fights 60%. The
  winner takes 60% and the loser 40%. The purse is shown on the tale of
  the tape.
* Career earnings: every boxer has them (on his profile), with starting
  figures that fit his ranking and career so far.
* Managers: every boxer has his own, of one of three types: Money Man,
  Protective or Old School. They are shown on the profile and are ready
  for arranging fights in the next build.
* Two ranking systems, as asked (`--ranking=ladder`, the default, or
  `--ranking=points`); see the README for how each works.
* START now picks an opponent ranked near the first boxer (no more than 4
  places above or 6 below). The length, purse and venue suit their level.
  A fight involving the champion is for his title, at the Grand Arena.
  Results move both boxers in the rankings.
* The Boxers list has RANK and LEVEL columns (CM made way, as height is on
  the profile) and an ORDER button to switch between overall rating and
  ranking order. The profile has a new CAREER panel: ranking, level,
  earnings and manager.

## 0.1.8

* Thirty boxers in every division (was ten). The Boxers list shows them
  best first by overall rating, ten to a page, with arrows beside the tabs
  (or Page Up / Page Down) to turn the pages. PREV and NEXT on a profile
  step through the division in the same order, and BACK returns to the
  page he is on. Each division has two or three showboats.
* The one-two: skilled boxers now throw a jab followed straight away by a
  cross, and counter-punchers fire one back after slipping or blocking a
  punch. If the jab lands clean, the cross does 25% more damage and is a
  little likelier to be a big punch. A landed one-two shows "ONE-TWO!"
  over the boxer and gets a roar from the crowd.
* At the bell the boxers walk briskly to the middle of the ring, meeting
  in about 3 seconds instead of 8 or 9. A really defensive boxer (evasive,
  told to defend, or still badly hurt) still takes his time.
* The legs no longer look back to front. The front leg is now the long,
  nearly straight one, and the back leg is bent with the heel just off the
  floor, so the boxers stand in a proper stance.
* Knockdowns are a touch rarer, to keep stoppage rates where they were with
  the extra action (about 26% light, 37% middle, 53% heavy over six
  rounds).

## 0.1.7

* The game is now laid out for a 1280 x 800 window (was 1280 x 720), with
  16 px margins round the fight screen so it feels less squashed.
* The panels under the ring are taller and show THROWN again, on its own
  row, between ENERGY and LANDED, with SIG. STRIKES below.
* The Boxers list rows, the profile portrait and skills, and the main menu
  all use the extra height.

## 0.1.6

* Showboats show off much less often, at two levels: during the fight they
  now and then point a glove at the opponent or drop their hands and stick
  out the chin; in the second half, when on top, they throw both arms in
  the air. Half the time they also do it over a man they have knocked down.
* New stat, SIGNIFICANT STRIKES: hard, clean power shots that really hurt
  (about one landed punch in five in every division). The panels under the
  ring now show LANDED as landed/thrown and SIG. STRIKES under it. Each
  judge has a secret liking for them: some weight them heavily, others
  count them like any other landed punch.
* The ring aprons have no lettering, and the hall's back banner is a blank
  box for now.

## 0.1.5

* Scorecards for every fight length: 3 rounds (exhibition), 6 (amateur),
  10 (semi-pro) and 12 (professional). Each round is a box coloured by who
  won it (red, blue, grey for even, gold edge for a 10-8 round) with the
  round numbers above, sized so every length fills the card neatly. The
  pundit's card and the full-width official card both use it, and totals
  have room for three digits (12-round cards go past 100).
* Fight length is now a setting of each fight (6 rounds for now;
  `--rounds=3|6|10|12` to test the others). The tale of the tape shows the
  length and level, e.g. "6 ROUNDS - AMATEUR - ...".

## 0.1.4

* Fights are now 6 rounds. The pundit's card shows the rounds in two rows
  of three beside the total; at the verdict a full-width official card
  (all six rounds for each judge) takes over the bottom of the screen.
* Balance for the longer fights: the late-round damage boost is spread over
  the whole fight, boxers shake off 12-28% of their damage in the corner
  (by their recovery stat, now shown on the profile), knockdowns are a
  little less likely and earlier knockdowns slow the count less.
* Fix: two cautious boxers (e.g. a counter-puncher against an evasive
  boxer) could stand out of range for whole rounds. A boxer who has not
  thrown for a couple of seconds now edges closer.
* In simulation, stoppages now end about 28% of lightweight, 38% of
  middleweight and 51% of heavyweight six-round fights.
* Face-on boxers: narrower, lower, more natural shoulders without the
  rounded "pads".
* Profile: every line is now the same 16 px size (the hometown has its own
  row, the style description is full size and shortened to fit).

## 0.1.3

* Sound: the start-of-round bell is a single shorter, lower, softer ring;
  the end-of-round bell is a little quieter.
* The judges' read-out is a second slower per judge and has no ding; the
  crowd gives a small cheer for a fair-looking score and an "oooh" for one
  that seems wrong.
* Boxers list: the line-up picture is gone and the table fills the screen,
  with taller rows and more room for nicknames. Columns are evenly spaced,
  W / L / D / KO are centred under their headings, styles are shortened
  (BRL, SLG, BOX, CNR, EVA, SHW), the individual skills are replaced by the
  overall rating, and the RECORD heading sits clear of its rule.
* New boxer profile screen: choose a boxer in the list to see his portrait,
  details and all six skills, with PREV / NEXT through the division.
* New style, SHOWBOAT (one or two per division): quick reactions and good
  at slipping punches, but drops his guard and taunts a lot, so he gets
  caught.
* The trainers are no longer drawn between rounds; their advice bubbles
  point down to the corners.

## 0.1.2

* Fight screen name plates are bigger (520 x 56): the record and nickname
  are now 16 px like the name. The name and record share the top line and
  the nickname sits under the name. To make room, the score bug is narrower
  and the panels under the ring are 8 px shorter.
* The winner is announced with his nickname between his first name and
  surname, e.g. JAKE "MAMMOTH" HARRIS!

## 0.1.1

* Version numbering: every build from now on bumps the last number.

## 0.1.0

Everything up to this point, built up over the first prototype rounds:

* Main menu (START, BOXERS); fight screen with name plates, score bug,
  condition panels and scorecard; three 1-minute rounds shown as 3:00.
* Four venues: Small Town Gym, City Gym, Boxing Hall and Grand Arena.
* Procedural pixel-art boxers: build from height and weight, side-on fight
  rig with the full animation set, face-on rig for the weigh-in line-up and
  the verdict.
* Lightweight, middleweight and heavyweight divisions of ten boxers each,
  with records, skills, styles and unique nicknames.
* AI driven by skills and style; trainer advice between rounds; blocking,
  big punches, knockdowns and the count.
* Pool of 15 judges with public fairness and secret preferences; ringside
  pundit's card filled in after each round; verdict read out judge by judge
  while the referee waits to raise the winner's arm.
* Boxers screen with a tab per division; headless fight simulator for balance.
