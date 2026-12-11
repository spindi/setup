#!/bin/bash
# Make held keys repeat sooner and faster than System Settings' sliders allow. Values are in
# units of 15 ms. Safe to re-run. Log out and back in afterwards.
#
# To go back to the macOS defaults, delete both settings:
#   defaults delete -g InitialKeyRepeat; defaults delete -g KeyRepeat

# Delay until repeat: 13 = 195 ms (the slider's shortest is 15, 225 ms)
defaults write -g InitialKeyRepeat -int 13
# Repeat rate: 1 = every 15 ms (the slider's fastest is 2, 30 ms)
defaults write -g KeyRepeat -int 1
