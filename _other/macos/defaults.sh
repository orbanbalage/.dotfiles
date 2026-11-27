# Avoid creating .DS_Store files on network or USB volumes
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# Hot Corners
# tl (top left), tr (top right), bl (top left), and br(bottom right)
defaults write com.apple.dock wvous-bl-corner -int 13	# Lock Screen
defaults write com.apple.dock wvous-br-corner -int 4	# Desktop
defaults write com.apple.dock wvous-tl-corner -int 5	# Start screen saver
defaults write com.apple.dock wvous-tr-corner -int 3	# Show application windows

# Enable Full Keyboard Access
defaults write -g AppleKeyboardUIMode -int 2


# see for more: https://github.com/mathiasbynens/dotfiles/blob/master/.macos
# Finder
defaults write com.apple.finder ShowPreviewPane -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true


# this is only after Ventura (Tahoe, possibly sooner)
# defaults read -g NSRequiresAquaSystemAppearance

# no auto-Dark Mode, as that is tied to Night Light
# defaults write -g NSRequiresAquaSystemAppearance -bool true

