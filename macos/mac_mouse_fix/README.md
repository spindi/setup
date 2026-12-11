# Mac Mouse Fix

Mouse settings for the Logitech Pebble M350s (any mouse works). Logi Options+ is not used.

## Install

```sh
./install.sh
```

The app is in the repo's `Brewfile`. This copies `config.plist` into
`~/Library/Application Support/com.nuebling.mac-mouse-fix/` and opens the app.

## What it does

| Middle button | Action |
|---|---|
| Click | Middle click |
| Double-click | Mission Control |
| Hold | Smart Zoom |
| Hold and drag | Two-finger swipe (switch Spaces, back/forward) |

Scrolling is smooth (high), reversed, with trackpad simulation. While scrolling:
⌘ zooms, ⌥ is precise, ⇧ scrolls sideways and ⌃ scrolls fast.

## Keeping it in sync

The config is copied, not linked, because the app rewrites the file when settings change.
After changing settings in the app, copy it back:

```sh
plutil -convert xml1 -o config.plist "$HOME/Library/Application Support/com.nuebling.mac-mouse-fix/config.plist"
```
