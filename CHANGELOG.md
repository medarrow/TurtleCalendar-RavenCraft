# Changelog

All notable changes to TurtleCalendar for RavenCraft. Versions up to 1.4.1 are from
[sica42/TurtleCalendar](https://github.com/sica42/TurtleCalendar) (Turtle WoW).

## [1.5.2] - 2026-12-20

### Fixed
- Layout: a player saw the Darkmoon Faire box in the raid row, outside the window, with the world buff
  "Powered by" label over the Timbermaw Hold box. The layout now places boxes by type (raids in the first row;
  Battleground, Darkmoon Faire and Instances in the second), whatever order the saved list is in. It clears old
  anchors first, and it shows or hides the world buff bar before anything else.
- The saved box list is repaired at login: unknown and duplicate entries are dropped and missing boxes are added.
- The resize grip can no longer make the window smaller or larger than the calendar can scale to, and resizing
  before the first layout no longer errors.

- A box listed twice in the saved settings no longer anchors to itself (which left it with no position).
- Raid 20 now counts down to Zul'Gurub's reset (every 3 days, 05:00 realm time) from the realm's timer data, instead
  of "Reset time not known yet" until you got a ZG lockout.

### Added
- Each countdown shows the weekday and time of the reset in your own time zone, such as "Tue 10:00 PM"
  (with the date in front when "Show dates" is on). Turn it off with "Show reset day and time" in the right-click menu.
- If drawing the calendar fails, the first error of the session is printed to chat with a link to report it
  (the 1.12 client hides Lua errors by default).

## [1.5.1] - 2026-12-07

### Changed
- World buffs: the world buff bar and its right-click option only appear when [PizzaWorldBuffs](https://github.com/acid9000/PizzaWorldBuffs) is
  loaded (world buffs are removed on entering a raid on RavenCraft, so many players skip them). The timers are now read
  from PizzaWorldBuffs instead of TurtleCalendar's own copy of its old network code, so TurtleCalendar no longer joins
  the `LFT` channel or broadcasts timers. That old code couldn't read the timer format PizzaWorldBuffs 2.0 sends and
  would have shown garbled timers.
- Darkmoon Faire is shown again: RavenCraft uses the Turtle WoW schedule (Mulgore and Elwynn Forest in turn,
  moving on Sunday). Characters that 1.5.0 hid it on get it back once.
- Raid boxes use RavenCraft's short names: Raid 40 lists MC/BWL/AQ40/Naxx/ES/K40, and the Onyxia and Karazhan
  boxes show Ony and K10.
- README: install from the release ZIP, and a table of every raid with its short name, size, reset and phase.

## [1.5.0] - 2026-12-07

First RavenCraft release, forked from TurtleCalendar 1.4.1.

### Added
- Reset timers for RavenCraft's **Medivh** realm, taken from [timers.ravencraft.io](https://timers.ravencraft.io/):
  - Raid 40 (Molten Core, Blackwing Lair, AQ40, Naxxramas, Emerald Sanctum, Tower of Karazhan): every 7 days, Wednesday 05:00 realm time.
  - Onyxia's Lair and Lower Karazhan Halls: every 5 days, 05:00 realm time.
  - Raid 20 (Zul'Gurub, Ruins of Ahn'Qiraj): every 3 days. Timbermaw Hold: every 7 days.
- Phase openings: raids that aren't out yet count down to their phase launch and show "Opens with Phase N"
  (Zul'Gurub and Edge of Madness: Phase 2, 19 December 2026; Timbermaw Hold: Phase 4, 17 April 2027).
- Reset times learned from lockouts: when a character is saved to a raid whose schedule isn't built in, the addon
  remembers that reset and projects the next ones from it, shared by every character on the realm.

### Changed
- Times are worked out from real UTC timestamps and the realm's Central European time zone (with daylight saving),
  so countdowns no longer depend on the player's own time zone. The old version shifted the clock by an hour based on
  whether the player's PC was on daylight saving time.
- Unknown realms fall back to Medivh's timers instead of Nordanaar's, and lockouts are now saved under the real
  realm name rather than the fallback one.
- Edge of Madness, Battleground of the day and Darkmoon Faire are hidden by default (once per character) because
  their Turtle WoW schedules are not confirmed on RavenCraft. Turn them back on from the right-click menu.
- Removed the Turtle WoW realms (Nordanaar, Tel'Abim, Ambershire).
- Addon title, notes, author and website point to the RavenCraft fork.

## [1.4.1] - 2026-04-16 (upstream)
- Fix memory leak.
- Move Timbermaw Hold to a separate box with the correct reset time.
- Battlegrounds: remove Sunnyglade Valley, add Thorn Gorge.
- Add Timbermaw Hold raid.

## Earlier upstream changes
- Raid lockouts for all characters on the realm (character dropdown in the title bar).
- Red border on fully locked raid boxes; instance IDs for Onyxia and Karazhan 10.
- Tower of Karazhan (Kara40) added to the Raid 40 box; weekly quest reminder.
- Chinese (zhCN/zhTW) localization fixes and fonts, contributed by orange-pig.
- Daylight saving fix and manual instance reset fix.

See the [upstream commit history](https://github.com/sica42/TurtleCalendar/commits/main) for details.
