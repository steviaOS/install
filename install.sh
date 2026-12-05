function progressLog() {
  echo "\n(stevia log): $1\n"
}
progressLog "tiny menu items"
defaults -currentHost write -globalDomain NSStatusItemSpacing -int 0
defaults -currentHost write -globalDomain NSStatusItemSelectionPadding -int 0
progressLog "move window with trackpad/mouse without having to target the small titlebar. Move windows by hitting Command-Control and clicking anywhere in the window. Log to take effect."
defaults -currentHost write -g NSWindowShouldDragOnGesture -bool true
progressLog "Window animations are slow by default. Moving windows left, right and zooming are sped up."
defaults -currentHost write -g NSWindowResizeTime -float 0.065
progressLog "faster dock reveal speed"
defaults write com.apple.dock autohide-time-modifier -float 0.4; killall Dock

progressLog "finder by default show hidden files"
defaults write com.apple.finder AppleShowAllFiles yes
progressLog "finder quittable via the Finder menu or cmd-Q"
defaults write com.apple.finder QuitMenuItem -bool true

progressLog "installing brew..."
# Homebrew: [user types in password & hits enter]
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" # -f fails silently on HTTP errors    -s hides progress bars    -S shows errors if -s fails    -L follows redirects
progressLog "installing brew formulae and casks"
brew install ffmpeg sqlite uv cmake tmux  # standard
brew install neovim nginx fzf zoxide ripgrep # personal: editor, web server, find
brew install cliclick duti # macos automation
# gui
brew install vlc iterm2 ttyd
brew install --cask firefox@developer-edition karabiner-elements keycastr godot steam openemu

progressLog "installing steviaOS apps"
brew tap steviaOS/tap && brew trust steviaos/tap
brew install --cask steviaos-dockalttab steviaos-dock-expose steviaos-recents steviaos-goop steviaos-mactabletmode steviaos-dock-profiles steviaos-framebundle steviaos-picohook

progressLog "setting default apps with duti..."
duti -s com.googlecode.iterm2 sh all
#duti -s com.apple.automator.Open-with-Vim public.data all
#duti -s com.apple.automator.Open-with-Vim xml all
#duti -s com.apple.automator.Open-with-Vim plist all
#duti -s com.apple.automator.Open-with-Vim js all
#duti -s com.apple.automator.Open-with-Vim json all
#duti -s com.apple.automator.Open-with-Vim css all
#duti -s com.apple.automator.Open-with-Vim ts all
#duti -s com.apple.automator.Open-with-Vim tsx all
#duti -s com.apple.automator.Open-with-Vim py all
#duti -s com.steventheworker.vlcwrapper mp3 all # org.videolan.vlc
#duti -s com.steventheworker.vlcwrapper mp4 all # org.videolan.vlc
#duti -s com.steventheworker.vlcwrapper webm all # org.videolan.vlc

progressLog "create karabiner config (tap caps lock = esc, hold caps lock = ⌃)"
KARABINER_DIR="$HOME/.config/karabiner"
KARABINER_CONFIG="$KARABINER_DIR/karabiner.json"
mkdir -p "$KARABINER_DIR"
if [ ! -f "$KARABINER_CONFIG" ]; then
  cat > "$KARABINER_CONFIG" <<'EOF'
{
  "profiles": [
    {
      "name": "Default profile",
      "selected": true,
      "complex_modifications": {
        "rules": [
          {
            "description": "Caps Lock: tap for Escape, hold for Control",
            "manipulators": [
              {
                "type": "basic",
                "from": {
                  "key_code": "caps_lock",
                  "modifiers": {
                    "optional": ["any"]
                  }
                },
                "to": [
                  {
                    "key_code": "left_control",
                    "lazy": true
                  }
                ],
                "to_if_alone": [
                  {
                    "key_code": "escape"
                  }
                ],
                "to_if_held_down": [
                  {
                    "key_code": "left_control"
                  }
                ],
                "parameters": {
                  "basic.to_if_alone_timeout_milliseconds": 250,
                  "basic.to_if_held_down_threshold_milliseconds": 200
                }
              }
            ]
          }
        ]
      }
    }
  ]
}
EOF
fi

mkdir -p ~/proj
progressLog "cloning & building ~/proj/py/notebook-playground env"
mkdir -p ~/proj/py && mkdir -p ~/proj/py/notebook-playground
# git clone
# build
progressLog "<todo>"

progressLog "installing pnpm via get.pnpm.io, then installing node LTS"
curl -fsSL https://get.pnpm.io | sh -
source .zshrc
pnpm runtime set node lts -g

progressLog "cloning & building steventheworker/safari-userscripts to icloud folder"
mkdir -p "$HOME/Library/Mobile Documents/com~apple~CloudDocs/safari-userscripts"
git clone https://github.com/steventheworker/safari-userscripts.git "$HOME/Library/Mobile Documents/com~apple~CloudDocs/safari-userscripts"
pushd "$HOME/Library/Mobile Documents/com~apple~CloudDocs/safari-userscripts" && pnpm install && pnpm build && popd
progressLog "finished installing safari-userscripts. please open finder then ⌘+⇧+I -> right click safari-userscripts -> keep downloaded"

progressLog "cloning & building steventheworker/ttyd-iframe-tabs to ~/proj/web/ts/ttyd-iframe-tabs"
mkdir -p ~/proj/web && mkdir -p ~/proj/web/ts && mkdir -p ~/proj/web/ts/ttyd-iframe-tabs
# git clone
# build
progressLog "<todo>"

progressLog "writing nginx.conf & starting web server for (localhost /ttyd-iframe-tabs /userscripts (make userscripts available on firefox: symbolically link Userscripts directory to /opt/homebrew/var/www or add a postbuild action to the package.json to copy them there)"
cp "$HOME/Library/Mobile Documents/com~apple~CloudDocs/safari-userscripts/nginx.conf.macos" /opt/homebrew/etc/nginx/nginx.conf
brew services start nginx

progressLog "setting up ai... installing hugging face cli & ketch via brew"
brew install hf ketch # ai

progressLog "installing pi via pnpm (@earendil-works/pi-coding-agent)"
pnpm add -g --ignore-scripts @earendil-works/pi-coding-agent

progressLog "cloning & building llama.cpp to ~/proj/cpp/llama.cpp"
mkdir -p ~/proj/cpp && mkdir -p ~/proj/cpp/llama.cpp
git clone https://github.com/ggml-org/llama.cpp "$HOME/proj/cpp/llama.cpp"
pushd "$HOME/proj/cpp/llama.cpp"
cmake -B build \
  -DCMAKE_BUILD_TYPE=Release \
  -DBUILD_SHARED_LIBS=OFF \
  -DGGML_METAL=ON
cmake --build build \
  --config Release \
  --parallel 4 \
  --target llama-cli llama-mtmd-cli llama-server llama-gguf-split
#cmake -B build -DGGML_METAL=ON && cmake --build build -j --config Release # builds default collection of tools, examples, tests, (all) targets rather than just specified --target's
grep GGML_METAL build/CMakeCache.txt
ls -lh build/bin/llama-cli \
       build/bin/llama-mtmd-cli \
       build/bin/llama-server \
       build/bin/llama-gguf-split
popd

progressLog "cloning steventheworker/scripts into ~/scripts"
mkdir -p ~/scripts
git clone https://github.com/steventheworker/scripts.git "$HOME/scripts"
# ~/scripts/shell/compile-all-applescripts.sh

progressLog "cloning steventheworker/zshconfig into ~/.zshconfig"
mkdir -p ~/.zshconfig
git clone https://github.com/steventheworker/zshconfig.git "$HOME/.zshconfig"
cat > "$HOME/.zprofile" <<'EOF'
  export ZDOTDIR=$HOME/.zshconfig
EOF
mv ~/.zsh_history ~/.zshconfig/.zsh_history
touch "$HOME/scripts/config/gotomodel" "$HOME/scripts/config/LOCALHOST_AI_MACHINE_NAME"
cp ~/scripts/config/ai-settings.example ~/scripts/config/ai-settings
source ~/.zprofile

progressLog "steviaOS install.sh completed successfully. Log out/reboot to see tiny menu items and use ctrl+command+drag windows."
