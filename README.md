# TurtleCalendar for RavenCraft

**Version:** 1.5.0
**Game version:** RavenCraft, 1.12.1 client (Interface 11200)

An in-game calendar of raid reset timers for the [RavenCraft](https://ravencraft.io/) realm **Medivh**.
This is a fork of [TurtleCalendar](https://github.com/sica42/TurtleCalendar) by sica, which was made for Turtle WoW,
with RavenCraft's reset schedule and content phases.

It shows:
* Countdowns to the next reset of every raid, with a box per reset group
* Raids that aren't out yet, counting down to the phase that opens them
* Raid lockouts and instance IDs for all your characters on the realm
* Your 5-per-hour instance lockout timers
* World buff timers

Use `/tc` or `/turtlecalendar` to open the calendar, or assign a key in Key Bindings. Right-click the calendar for options.

<img width="1351" height="577" alt="TurtleCalendar (screenshot from the original Turtle WoW version)" src="https://github.com/user-attachments/assets/e6369d2e-5b78-4df3-b1f4-e0968873019c" />

---

## ⏰ RavenCraft reset times

Raids reset at **05:00 realm time** (Central European Time, CET/CEST). The calendar works this out from UTC, so the
countdowns are right whatever time zone your PC is in. To compare, see the live timers at
[timers.ravencraft.io](https://timers.ravencraft.io/).

| Box | Raids | Resets every | Opens |
| --- | --- | --- | --- |
| Raid 40 | Molten Core, Blackwing Lair, AQ40, Naxxramas, Emerald Sanctum, Tower of Karazhan | 7 days (Wednesday) | Molten Core is out; the rest open with their phases |
| Onyxia | Onyxia's Lair | 5 days | Out |
| Karazhan | Lower Karazhan Halls | 5 days | Out |
| Raid 20 | Zul'Gurub, Ruins of Ahn'Qiraj | 3 days | Phase 2, 19 December 2026 |
| Timbermaw Hold | Timbermaw Hold | 7 days | Phase 4, 17 April 2027 |

Until a raid opens, its box counts down to the phase launch and reads "Opens with Phase N".
For raids whose first reset isn't built into the addon yet (Raid 20 and Timbermaw Hold), the box reads
"Reset time not known yet" until one of your characters gets saved there; the addon then remembers that reset for
every character on the realm and keeps projecting it forward.

> [!NOTE]
> **Edge of Madness**, **Battleground of the day** and **Darkmoon Faire** still use Turtle WoW's schedules, which are
> not confirmed on RavenCraft, so they are hidden by default. Turn them on from the right-click menu if you want them.
> If you know RavenCraft's schedule for any of them, please [open an issue](https://github.com/medarrow/TurtleCalendar-RavenCraft/issues).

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

- Show or hide each box, and the world buff bar
- Condensed timers (drop days and hours when they are zero)
- Show timers and/or reset dates
- Weekly quest reminder

---

## 📦 Installation

The folder **must be named `TurtleCalendar`**, not `TurtleCalendar-RavenCraft`, or the addon's textures and fonts won't load.

With git:
```
cd "<your WoW folder>\Interface\AddOns"
git clone https://github.com/medarrow/TurtleCalendar-RavenCraft.git TurtleCalendar
```

Manual install:
1. Download the ZIP from the green **Code** button on GitHub and extract it into `Interface\AddOns\`.
2. Rename the extracted folder from `TurtleCalendar-RavenCraft-main` to `TurtleCalendar`.
3. Restart WoW.

Updating from the Turtle WoW version: replace the folder. Your settings are kept. Edge of Madness, Battleground of the day
and Darkmoon Faire are hidden once on each character's first login; turn them back on from the right-click menu if you want them.

---

## 🤝 Credits

- [sica](https://github.com/sica42) wrote TurtleCalendar for Turtle WoW.
- [orange-pig](https://github.com/orange-pig) contributed the Chinese localization.
- RavenCraft reset times and phase dates come from [timers.ravencraft.io](https://timers.ravencraft.io/) and the
  RavenCraft content roadmap.

See [CHANGELOG.md](CHANGELOG.md) for what changed.

## 📄 License

MIT License, see [LICENSE.md](LICENSE.md).
