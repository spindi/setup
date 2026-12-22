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
| Built-in keyboard | `§` → `` ` ``, and Shift+`§` → `~` (UK layout fix) |
| Built-in keyboard | Fn+`§` → `§`, and Fn+Shift+`§` → `±` (the key's own characters) |
| Pebble K380s | `§` → `` ` `` (UK layout fix) |
| Pebble K380s | Right Command → Ctrl+Globe, for the window shortcuts (its own Fn key never reaches the Mac) |
| Pebble K380s | F4 → Fn+⌃F (Fill, the macOS default shortcut) |
| Pebble K380s | Dictation key → ⌥Space |
| Pebble K380s | Screen Capture key → ⌃⇧⌘4 (area to clipboard) |
| Pebble K380s | ⌘⇧4 → ⌃⇧⌘4, so the Screen Capture key still copies to the clipboard when HID++ is not active |
| Pebble K380s | Search key → ⌘Space (Spotlight) |
| Built-in keyboard and K380s | Right Option → ⌥⌘V (paste tool) |

The K380s keys, including its UK fix, are under its `devices` entry. Its own Fn key never reaches
the Mac, so it has no Fn+`§` mapping.

HID++ often fails to activate after the K380s reconnects (the core service log shows "no HID++
reply after 3 attempts"). The Screen Capture key then sends its default ⌘⇧4, which saves a file to
the Desktop. The ⌘⇧4 rule catches that, so the key copies to the clipboard either way. This also
means typing ⌘⇧4 on the K380s copies to the clipboard.

The built-in keyboard's `§` mappings, the paste rule and the ⌘⇧4 rule are complex modifications, limited with a
`device_if` condition. `is_built_in_keyboard` matches the built-in keyboard on both Macs, though
each reports different vendor and product IDs.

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
