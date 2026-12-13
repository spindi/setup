# Karabiner-Elements

Keyboard remapping for the MacBook's built-in keyboard and a Logitech Pebble Keys 2 K380s.

## Install

Karabiner-Elements is in the repo's `Brewfile`. Open it once and grant the permissions it asks for (Input Monitoring, the driver extension, and
**Karabiner-Elements Privileged Daemons v3** under Background App Activity).

Needs **Karabiner-Elements 17.0.0 or later** for the K380s HID++ mappings.

## Use the config

```sh
./sync.sh --install  # copy this repo's config into ~/.config/karabiner (Karabiner reloads it)
./sync.sh            # copy the live config back here after changing settings in Karabiner
```

The config is a copy, not a link. Karabiner replaces `karabiner.json` when it saves, which breaks
a link to the file. Linking the whole `~/.config/karabiner` folder survives that, but Karabiner's
root service can't read files under `~/Documents` (macOS privacy protection), so remapping stops.

## What it does

Everything is set per device: nothing applies to other keyboards.

| Device | Mapping |
|---|---|
| Built-in keyboard | `§` → `` ` `` (UK layout fix) |
| Pebble K380s | `§` → `` ` `` (UK layout fix) |
| Pebble K380s | Right Command → Ctrl+Globe, for the window shortcuts (its own Fn key never reaches the Mac) |
| Pebble K380s | F4 → Fn+⌃F (Fill, the macOS default shortcut) |
| Pebble K380s | Dictation key → ⌥Space |
| Pebble K380s | Screen Capture key → ⌃⇧⌘4 (area to clipboard) |
| Pebble K380s | Search key → ⌘Space (Spotlight) |
| Built-in keyboard and K380s | Right Option → ⌥⌘V (paste tool) |

The UK fix and the K380s keys are under each device's `devices` entry. The built-in keyboard
reports different IDs on each Mac, so it has two entries: one with no vendor or product ID, and
one for the MacBook Air (M1), whose keyboard is vendor 1452, product 641. The paste rule is a complex modification
limited to those two keyboards with a `device_if` condition.

## K380s notes

- The K380s keys are remapped with Karabiner's Logitech HID++ support (`logitech_hidpp.buttons`, by control ID),
  not by key code. Without it, F4 and F12 both send Volume Down and can't be told apart.
- **Don't install Logi Options+.** It competes with Karabiner for the keyboard. The mouse uses Mac Mouse Fix instead.
- If the K380s keys stop working (F4 turns the volume down again), turn the keyboard off and on.
  Karabiner sometimes gets no HID++ reply when the keyboard connects and doesn't retry. Look for
  `logitech_hidpp_button` in `/var/log/karabiner/core_service.log`.
  Reported as [pqrs-org/Karabiner-Elements#4662](https://github.com/pqrs-org/Karabiner-Elements/issues/4662).
- A change to `logitech_hidpp` only reaches the keyboard after it reconnects.

| K380s key | HID++ control ID |
|---|---|
| F4 (Show Desktop) | 110 |
| Search | 212 |
| Dictation | 259 |
| Screen Capture | 266 |

## Reference

- [Karabiner-Elements configuration reference](https://karabiner-elements.pqrs.org/docs/json/)
