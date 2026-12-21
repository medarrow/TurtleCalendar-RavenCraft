# TurtleCalendar for RavenCraft

**Version:** 1.5.2
**Game version:** RavenCraft, 1.12.1 client (Interface 11200)

An in-game calendar of raid reset timers for the [RavenCraft](https://ravencraft.io/) realm **Medivh**.
This is a fork of [TurtleCalendar](https://github.com/sica42/TurtleCalendar) by sica, which was made for Turtle WoW,
with RavenCraft's reset schedule and content phases.

It shows:
* Countdowns to the next reset of every raid, with a box per reset group
* Raids that aren't out yet, counting down to the phase that opens them
* Raid lockouts and instance IDs for all your characters on the realm
* Your 5-per-hour instance lockout timers
* Darkmoon Faire location (Mulgore or Elwynn Forest)
* World buff timers, if you have [PizzaWorldBuffs](https://github.com/acid9000/PizzaWorldBuffs) installed

Use `/tc` or `/turtlecalendar` to open the calendar, or assign a key in Key Bindings. Right-click the calendar for options.

<img width="1351" height="577" alt="TurtleCalendar (screenshot from the original Turtle WoW version)" src="https://github.com/user-attachments/assets/e6369d2e-5b78-4df3-b1f4-e0968873019c" />

---

## ⏰ RavenCraft reset times

Raids reset at **05:00 realm time** (Central European Time, CET/CEST). The calendar works this out from UTC, so the
countdowns are right whatever time zone your PC is in. Under each countdown the calendar shows the day and time of the
reset in **your own** time zone, e.g. "Tue 10:00 PM" for the Wednesday 05:00 reset seen from US Central time. To compare, see the live timers at
[timers.ravencraft.io](https://timers.ravencraft.io/).

| Box | Raid | Short | Size | Resets every | Opens |
| --- | --- | --- | --- | --- | --- |
| Raid 40 | Molten Core | MC | 40 | 7 days (Wednesday) | Out |
| Raid 40 | Blackwing Lair | BWL | 40 | 7 days (Wednesday) | Phase 3, 20 February 2027 |
| Raid 40 | Emerald Sanctum | ES | 40 | 7 days (Wednesday) | Out (Phase 2) |
| Raid 40 | Ahn'Qiraj Temple | AQ40 | 40 | 7 days (Wednesday) | Phase 4, 17 April 2027 |
| Raid 40 | Naxxramas | Naxx | 40 | 7 days (Wednesday) | Phase 5, 19 June 2027 |
| Raid 40 | Tower of Karazhan | K40 | 40 | 7 days (Wednesday) | Phase 6, 21 August 2027 |
| Onyxia | Onyxia's Lair | Ony | 40 | 5 days | Out |
| Karazhan | Lower Karazhan Halls | K10 | 10 | 5 days | Out |
| Raid 20 | Zul'Gurub | ZG | 20 | 3 days | Out (Phase 2) |
| Raid 20 | Ruins of Ahn'Qiraj | AQ20 | 20 | 3 days | Phase 4, 17 April 2027 |
| Timbermaw Hold | Timbermaw Hold | TH | 20 | 7 days | Phase 4, 17 April 2027 |

The Raid 40 box counts down to the weekly reset all of these share. The Raid 20 box counts down to Zul'Gurub's reset,
which Ruins of Ahn'Qiraj is expected to share.

Until a raid opens, its box counts down to the phase launch and reads "Opens with Phase N".
For raids whose first reset isn't built into the addon yet (Timbermaw Hold), the box reads
"Reset time not known yet" until one of your characters gets saved there; the addon then remembers that reset for
every character on the realm and keeps projecting it forward.

## 🎪 Darkmoon Faire

The Faire takes turns between **Mulgore** (Thunder Bluff) and **Elwynn Forest** (Goldshire), moving every week on Sunday,
with Wednesday as its day off. The box shows where it is now and counts down to its next move.

## 🍕 World buffs

World buffs are less useful on RavenCraft than on Blizzard's servers, because they are removed when you enter a raid.
The world buff bar (Onyxia and Nefarian head timers for Stormwind and Orgrimmar) therefore only appears when
[PizzaWorldBuffs](https://github.com/acid9000/PizzaWorldBuffs) (2.0.0 or later) is installed and enabled. TurtleCalendar reads the timers PizzaWorldBuffs has
collected, so the bar always matches it. TurtleCalendar itself never joins a chat channel or shares timers. Without
PizzaWorldBuffs, the bar and its right-click option are hidden.

> [!NOTE]
> **Edge of Madness** and **Battleground of the day** still use Turtle WoW's schedules, which are not confirmed on
> RavenCraft, so they are hidden by default. Turn them on from the right-click menu if you want them.
> If you know RavenCraft's schedule for either, please [open an issue](https://github.com/medarrow/TurtleCalendar-RavenCraft/issues).

If you are grouped and the group leader does a "Reset all instances", you have to reset the current instance timer
yourself with `/tc reset`. You don't need to if the group leader also has TurtleCalendar.

---

## 🧰 Slash commands

- `/tc` - Toggle the calendar.
- `/tc help` - Show all slash commands.
- `/tc reset` - Manually reset the current instance timer.
- `/tc minimap` - Toggle the minimap button.
- `/tc dateformat [format]` - Set the date format used when "Show dates" is on.

The date format uses Lua `date()` syntax; the default is `%d.%m.%Y`.
See https://documentation.help/Manuale_LUA/dateformat.htm for the options.

## ⚙️ Options (right-click the calendar)

- Show or hide each box, and the world buff bar (with PizzaWorldBuffs)
- Condensed timers (drop days and hours when they are zero)
- Show timers and/or reset dates
- Show reset day and time (on by default): the weekday and 12-hour time of each reset, in your time zone
- Weekly quest reminder

---

## 📦 Installation

1. Download **`TurtleCalendar-RavenCraft-vX.Y.Z.zip`** from the [latest release](https://github.com/medarrow/TurtleCalendar-RavenCraft/releases/latest).
   Use the attached ZIP, not the "Source code" downloads.
2. Extract it into `<your WoW folder>\Interface\AddOns\`. It contains a ready-named `TurtleCalendar` folder.
3. Restart WoW, or log out to the character screen and back in.

To update, delete the old `Interface\AddOns\TurtleCalendar` folder and extract the new release the same way. Your settings
are saved in the `WTF` folder and are kept.

> [!IMPORTANT]
> The folder must be named `TurtleCalendar`. The "Source code" downloads and the green **Code** button unpack to
> `TurtleCalendar-RavenCraft-...`; with that name the addon's textures and fonts won't load.

With git, for development:
```
cd "<your WoW folder>\Interface\AddOns"
git clone https://github.com/medarrow/TurtleCalendar-RavenCraft.git TurtleCalendar
```

Coming from the Turtle WoW version: replace the folder; settings are kept. Edge of Madness and Battleground of the day
are hidden once on each character's first login; turn them back on from the right-click menu if you want them.

---

## 🤝 Credits

- [sica](https://github.com/sica42) wrote TurtleCalendar for Turtle WoW.
- [orange-pig](https://github.com/orange-pig) contributed the Chinese localization.
- RavenCraft reset times and phase dates come from [timers.ravencraft.io](https://timers.ravencraft.io/) and the
  RavenCraft content roadmap.

See [CHANGELOG.md](CHANGELOG.md) for what changed.

## 📄 License

MIT License, see [LICENSE.md](LICENSE.md).
