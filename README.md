# steviaOS

**[Settings Checklist.md](./settings checklist.md)** (reference for fresh macOS install)
```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/steviaOS/install/HEAD/install.sh)"
```
what the script does
1. A few Finder/Dock/`defaults -currentHost write -globalDomain` tweaks
2. Install brew
3. Install dev environment / base apps with brew
4. Install steviaOS apps with brew
5. Use duti to change default applications for file types.
6. Installs ~/scripts 
7. Installs pi
8. Installs and builds llama.cpp from source
8. Install ~/scripts ([github.com/steventheworker/scripts](github.com/steventheworker/scripts)) and ~/.zshconfig ([github.com/steventheworker/zshconfig](github.com/steventheworker/scripts))
9. ~~Installs (jupyter) notebook-playground~~ soon

**soon:** picohook & plugins, framebundle, goop

&nbsp;
<hr>

**Now**, finish setting up macOS:

- Stop using password authentication for ssh (add entry to ~/.ssh/authorized_keys first)
  - `vi /etc/ssh/sshd_config`
PasswordAuthentication no, PubkeyAuthentication yes
- Migrate your `~/.pi` configuration
- 'Keep downloaded' the safari-userscripts/ folder in your iCloud folder & download Userscripts extension from app store.
  - symbolically link the build folder to the nginx root`ln -s ~/Library/Mobile\ Documents/com~apple~CloudDocs/safari-userscripts/Userscripts /opt/homebrew/var/www` —if using the installed Firefox Developer Edition
- Try the (built) llama.cpp: Ling 3 Tiny Download (6.97gb) `hf download hf://bartowski/Ling-3.0-tiny-GGUF/Ling-3.0-tiny-Q6_K_L.gguf --local-dir ~/proj/cpp/llama.cpp`

### Updating
```
steviaOS-update
```
or 
```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/steviaOS/install/HEAD/update.sh)"
```