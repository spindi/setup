#!/bin/bash
# Turn off or shorten macOS's interface animations, so windows, the Dock, Mission Control and
# Finder respond straight away. Safe to re-run: each line sets a value rather than adding one.
# Log out and back in afterwards (the Dock and Finder are restarted at the end).
#
# To undo one, delete its setting, e.g. defaults delete -g NSWindowResizeTime

# Windows: opening and closing windows and popovers
defaults write -g NSAutomaticWindowAnimationsEnabled -bool false
# Windows: showing and hiding sheets, resizing preference windows, zooming windows, and resizing
# before and after the version browser. 0 doesn't work, so use the smallest value that does.
defaults write -g NSWindowResizeTime -float 0.001
defaults write -g NSDocumentRevisionsWindowTransformAnimation -bool false
# Windows: showing a toolbar or the menu bar in full screen
defaults write -g NSToolbarFullScreenAnimationDuration -float 0

# Scrolling: smooth scrolling, rubber-band bounce at the ends (not in web views), column views
defaults write -g NSScrollAnimationEnabled -bool false
defaults write -g NSScrollViewRubberbanding -bool false
defaults write -g NSBrowserColumnAnimationSpeedMultiplier -float 0

# Quick Look: opening and closing its window
defaults write -g QLPanelAnimationDuration -float 0

# Dock: bouncing icons when an app launches, and showing and hiding the Dock
defaults write com.apple.dock launchanim -bool false
defaults write com.apple.dock autohide-time-modifier -float 0
defaults write com.apple.dock autohide-delay -float 0

# Mission Control: showing and hiding it
defaults write com.apple.dock expose-animation-duration -float 0

# Launchpad: showing, hiding and changing pages
defaults write com.apple.dock springboard-show-duration -float 0
defaults write com.apple.dock springboard-hide-duration -float 0
defaults write com.apple.dock springboard-page-duration -float 0

# Finder: all of its animations, including the Get Info panes
defaults write com.apple.finder DisableAllAnimations -bool true

# Accessibility: Reduce Motion (cross-fades instead of sliding, e.g. switching Spaces) and
# Reduce Transparency (solid menus, sidebars and Dock). macOS only lets a script change these
# when the terminal has Full Disk Access, so fall back to saying where to turn them on.
if ! defaults write com.apple.universalaccess reduceMotion -bool true 2>/dev/null ||
   ! defaults write com.apple.universalaccess reduceTransparency -bool true 2>/dev/null; then
  echo "Couldn't set Reduce Motion and Reduce Transparency from here. Turn both on in"
  echo "System Settings > Accessibility > Display."
fi

killall Dock Finder
