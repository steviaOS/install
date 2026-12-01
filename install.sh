echo "tiny menu items"
defaults -currentHost write -globalDomain NSStatusItemSpacing -int 0
defaults -currentHost write -globalDomain NSStatusItemSelectionPadding -int 0
echo "move window with trackpad/mouse without having to target the small titlebar. Move windows by hitting Command-Control and clicking anywhere in the window. Log to take effect."
defaults -currentHost write -g NSWindowShouldDragOnGesture -bool true
echo "Window animations are slow by default. Moving windows left, right and zooming are sped up."
defaults -currentHost write -g NSWindowResizeTime -float 0.065
echo "faster dock reveal speed"
defaults write com.apple.dock autohide-time-modifier -float 0.4; killall Dock

echo "finder by default show hidden files"
defaults write com.apple.finder AppleShowAllFiles yes
echo "finder quittable via the Finder menu or cmd-Q"
defaults write com.apple.finder QuitMenuItem -bool true

echo "installing brew..."
# Homebrew: [user types in password & hits enter]
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" # -f fails silently on HTTP errors    -s hides progress bars    -S shows errors if -s fails    -L follows redirects
echo "installing brew formulae and casks"
brew install cmake sqlite ffmpeg tmux  # standard
brew install neovim nginx fzf zoxide ripgrep # personal preference
brew install cliclick duti # automation
brew install ketch # ai
# gui
brew install vlc iterm2 ttyd
brew install --cask firefox@developer-edition keycastr

echo "setting default apps with duti..."
duti -s com.googlecode.iterm2 sh all
#duti -s com.apple.automator.Open-with-Vim public.data all
#duti -s com.apple.automator.Open-with-Vim xml all
#duti -s com.apple.automator.Open-with-Vim plist all
#duti -s com.apple.automator.Open-with-Vim js all
#duti -s com.apple.automator.Open-with-Vim css all
#duti -s com.apple.automator.Open-with-Vim ts all
#duti -s com.apple.automator.Open-with-Vim tsx all
#duti -s com.apple.automator.Open-with-Vim py all
#duti -s com.steventheworker.vlcwrapper mp3 all # org.videolan.vlc
#duti -s com.steventheworker.vlcwrapper mp4 all # org.videolan.vlc
#duti -s com.steventheworker.vlcwrapper webm all # org.videolan.vlc

echo "steviaOS install.sh completed successfully. Log out/reboot to see tiny menu items and use ctrl+command+drag windows."