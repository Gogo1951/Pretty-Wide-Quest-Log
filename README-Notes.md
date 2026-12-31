# Pretty Wide Quest Log // Notes

> Where Pretty Wide Quest Log departs from the Gogo1951 add-on Style Guide, kept so no review raises it again.

## Exceptions

### Validate Data checks map art IDs

- **Departs from:** Build Reference → DIAGNOSTIC TOOLS → Validate Data, one kind per ID kind a client API can answer.
- **Instead:** The map reveal tables get a kind of their own, which checks each map art ID against the art the client's own maps are drawn on and flags one no map uses as `NO MAP`; the Data Review prunes a `NO MAP` row only when the client's `UiMapXMapArt` table on wago.tools has no map for that art either.
- **Why:** No client API looks up a map art ID, and a map reports only the art of the character's current phase, so the game alone can't tell a phased zone's other art from art the client lacks.

### Validate Data prints a single setting

- **Departs from:** Build Reference → DIAGNOSTIC TOOLS → Validate Data, a kind for each table of IDs in a data file.
- **Instead:** A data file holding one setting rather than a table gets a kind of its own, which prints the setting's value, or `TABLE MISSING` where this client's folder never set it.
- **Why:** A setting has no rows or IDs for the game to look up, yet every data file still needs its Validate Data row.

### Quest log window keeps Blizzard's layout

- **Departs from:** WINDOWS, the title at the left of the title bar.
- **Instead:** The quest log window centers its title on the title bar.
- **Why:** The window stands in for Blizzard's quest log, so it keeps that window's title placement.

### Quest giver windows restyled in place

- **Departs from:** COMPATIBILITY, writing nothing to a Blizzard panel.
- **Instead:** The add-on restyles Blizzard's quest giver and gossip windows on every client, and parents its own pieces, such as the quest ID and its Wowhead button, onto their pages.
- **Why:** Those windows are unprotected, and pieces that live on a scrolling page must be its children to scroll and clip with it.

### Quest Arrow hides Blizzard's quest tracker

- **Departs from:** COMPATIBILITY, writing nothing to a Blizzard panel.
- **Instead:** While the Quest Arrow is on and Questie is loaded, the add-on hides Blizzard's quest tracker on every client, in raid groups and instances too, and keeps it hidden when the game shows it again. It's never shown or hidden in combat, and Questie's own tracker is left alone.
- **Why:** The maintainer chose to hide it while the Quest Arrow is on, and to keep it hidden in raids and dungeons, where the arrow itself hides.

### Party whispers are fixed text

- **Departs from:** MESSAGES → Editable Messages, a message sent straight to one player is the player's to word.
- **Instead:** The Zone Share Offer whisper and the whisper sent when a quest share fails go out as the add-on's own localized text, with no message box, Send Messages In or Send Test to Me.
- **Why:** They are short, fixed notices about a quest share, not messages written in the player's voice.

### Per-character state on the Simple model

- **Departs from:** SAVED VARIABLES → The Two Models, an add-on storing per-character data uses Per-Character.
- **Instead:** Settings live on one shared profile, while what one character has done or chosen in play (its ignores and added pick-ups, Zone Info's picks, the flight paths and flight maps it knows, the party members it has offered quests, and its last route in each zone) lives in AceDB's per-character section, which Reset Profile doesn't clear.
- **Why:** Every character shares the same settings, but what a character has done in play belongs to that character alone.

### Quest Arrow, map marker, Quest ID and resize grip menus name every click

- **Departs from:** MINIMAP MENU → Button Clicks, at most one other click, a Right-Click, and no other row names a click.
- **Instead:** The Quest Arrow and the world map's route markers keep every click they answer to, and their menus name each one on its row's right in gray (Drag, Right-Click, Middle-Click). The menus on a Quest ID and on the quest log's resize grip name theirs the same way (Left-Click, Drag).
- **Why:** The maintainer keeps these clicks for players who use them mid-quest, and the menus are where they learn them.

### Quest menu names the quest in its level color

- **Departs from:** MENUS → The Header, the thing's name in C_TITLE.
- **Instead:** The quest list's right-click menu names the quest in its level color, as its row in the list does.
- **Why:** The maintainer picked Keep as is in the 2026-12-13 UX Review.

### Questie installs with the add-on

- **Departs from:** REQUIRED LIBRARIES → .pkgmeta, everything but `package-as` and the externals copied verbatim from Thanks for the Buff.
- **Instead:** The `.pkgmeta` lists Questie, QuestieDB and QuestieTrace as required dependencies, so the CurseForge app installs them alongside the add-on. The TOCs keep Questie under `OptionalDeps`: a player can turn Questie off and the add-on still loads.
- **Why:** The add-on's quest map, chains, tooltips and route read Questie's quest data, and the maintainer wants players to get Questie and its data add-ons with it. QuestieTrace stays required even though the add-on never uses it: more players running it means more reports for Questie's team. Installing is the point; turning it off afterward is the player's call.

## Rejected Ideas

Ideas the maintainer has turned down. No review, UX pass or feature prompt raises them again.

### Time to the next waypoint

- **Idea:** Show how long the walk to the next waypoint takes, beside or instead of the yards under the Quest Arrow ("62 Yards · 9 Sec"), or minutes left on the route.
- **Answer:** <u>**No, every time. The maintainer hates this feature. Never propose it, draw it or bring it up again, in any form.**</u>
- **Why:** The maintainer has said no in every review it came up in.

### Locked chests needing a key

- **Idea:** Teach the route that a quest chest needs a key from a mob first (Benedict's Chest in Tiragarde Keep needs Lieutenant Benedict's key), so it never sends the player to the chest before the kill.
- **Answer:** No. Not needed.
- **Why:** The maintainer turned it down on 2026-12-05. The route already kills Benedict before the chest, because a quest giver inside another quest's camp waits for that camp.

### Marks over the mobs you still need

- **Idea:** Put a gold mark, with or without the count still to go, over the nameplate of every mob a quest still needs, as QuestIcons and ForeverQuest do.
- **Answer:** Keep as is: plain nameplates.
- **Why:** The maintainer picked Keep as is in the 2026-12-06 UX Review.

### Hide the Quest Arrow in combat

- **Idea:** A Hide in Combat switch under the Quest Arrow's Hiding, beside the raid and instance ones.
- **Answer:** Keep as is: the arrow stays up through every fight.
- **Why:** The maintainer picked Keep as is in the 2026-12-06 UX Review.

### Reasons on the quest menu's gray rows

- **Idea:** A tooltip on every gray row of the quest log's right-click menu saying why: Track Quest when Questie can't track it, Abandon Quest when the game won't allow it.
- **Answer:** Keep as is: gray rows with no reason outside combat.
- **Why:** The maintainer picked Keep as is in the 2026-12-06 UX Review.

### The docked map's zone picker without its header

- **Idea:** Drop the zone picker's "Map … PWQL" header, and set the continents apart with a space instead of a line.
- **Answer:** Keep as is: the header, and the line above the continents.
- **Why:** The maintainer picked Keep as is in the 2026-12-06 UX Review.

### A sound when a quest is done

- **Idea:** A chime, with or without a chat line, when a quest's last objective is done, as Questie, QuestIcons and Social Quest do.
- **Answer:** Keep as is: the Quest Arrow's line turns to the turn-in, nothing else.
- **Why:** The maintainer picked Keep as is in the 2026-12-06 UX Review.

### The quest giver's model on Mists

- **Idea:** Show the quest giver's 3D model beside the quest log on Mists, under the map or beside the window, as Blizzard's own Mists quest log does.
- **Answer:** No. It was built and taken out on 2026-12-08.
- **Why:** The quest log redesign (one window on every version, with the map and Zone Info on the angled panel) leaves no place for it, and the maintainer chose to drop it rather than fit it in.

### Counts on Zone Info's headings

- **Idea:** A count at the right of Zone Info's Quests to Pick Up and Things to Bring headings.
- **Answer:** No. The headings carry only their names; taken out on 2026-12-08.
- **Why:** The maintainer never asked for them and doesn't want a summary on those lines.

### A marker click that hides its quest

- **Idea:** Bind a mouse click on a world map or minimap marker to Hide Quest, named on its menu row like Right-Click and Middle-Click.
- **Answer:** No. Hide Quest is a menu row only, with no click named on its right.
- **Why:** The maintainer chose menu row only on 2026-12-08, so a stray click on a marker never hides a quest.

### A key to skip the current waypoint

- **Idea:** A key binding that does what right-clicking the Quest Arrow does, leaving its current objectives off the route, with or without a second key for Reset Current Zone.
- **Answer:** Keep as is: Use Quest Item stays the only key.
- **Why:** The maintainer picked Keep as is in the 2026-12-13 UX Review.

### Track and Track All buttons in the quest log

- **Idea:** A Track / Untrack button on the quest log's bottom line beside Abandon Quest, or a Track All / Untrack All button on the toolbar line.
- **Answer:** No. Both were taken out on 2026-12-13; tracking a quest is in the quest list's right-click menu.
- **Why:** The right-click menu already tracks and untracks a quest, so the buttons were clutter.

### Every quest for an area before working it

- **Idea:** Hold back the work in an area until every quest planned there, up to five steps down its chain, has been picked up, so the area is done once.
- **Answer:** No. Taken out on 2026-12-16; the route works an area now unless taking a quest first saves the walk.
- **Why:** It sent players away from work they stood in to fetch quests elsewhere and come back, and pushed whole camps like the Witchwing harpies to the end of the route.

### Target buttons on the Quest Arrow

- **Idea:** A button beside each quest the Quest Arrow lists that targets the mob the quest still needs, with a Target Buttons switch in the arrow's menu.
- **Answer:** No. The unfinished switch and its buttons were taken out on 2026-12-31; the quest item buttons stay.
- **Why:** The maintainer chose to remove them.

### Replacing Questie

- **Idea:** Run the add-on on QuestieDB alone, with its own quest logic, map icons and party progress in place of Questie's.
- **Answer:** No.
- **Why:** The maintainer tried a build of it and doesn't want the full replacement. The simpler options and the smaller route dots were kept from it.

## Tabled

### Extras from the build that replaced Questie

- **Idea:** Completion sounds, Announce Progress, Available and Coming Soon quests on a quest giver's tooltip, Kill, Farm and Low Drop Rate switches, and Reputation Turn-Ins.
- **Answer:** Not for now. They were left behind with that build (Rejected Ideas → Replacing Questie).
- **Why:** The maintainer kept only the simpler options and the smaller route dots from it.

### Real walking paths from Shortest Path Forever

- **Idea:** With Shortest Path Forever installed, ask it for the real walk between waypoints, so the map line bends around cliffs, lifts and cave mouths and the route order counts the real walk.
- **Answer:** Not for now. Built and taken out on 2026-12-21.
- **Why:** In limited play testing it made little difference. An offline test on 8 quest sets in Mulgore, Thunder Bluff and Thousand Needles agreed: asking only for the legs already on the route saved 0–7% walking, made 3 of the 8 routes longer and reshuffled them several times. Asking for every walk up front first would save about 8–12% (15–20% around mesas), but the walk call can't ride lifts and doesn't cover the leg from the player. Its code is GPL-3, so only its in-game API may be called, never copied.
