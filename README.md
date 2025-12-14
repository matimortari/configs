# Configs & Dotfiles

Configuration files for my development tools and system customization.

## Layout

```text
├── code/                            # VS Code configuration
│   ├── extensions.txt               # VS Code extensions (one ID per line)
│   ├── keybindings.json             # VS Code keyboard shortcuts
│   └── settings.json                # VS Code settings
├── git/
│   └── .gitconfig                   # Git version control configuration
├── starship/
│   └── starship.toml                # Starship prompt (symlink to ~/.config/starship.toml)
├── zsh/
│   └── .zshrc                       # Zsh shell configuration
```

## Prerequisites

Commands assume Ubuntu/Debian.

1. Install zsh, git and the build tools:

   ```bash
   sudo apt update && sudo apt install -y zsh git curl build-essential xz-utils fontconfig
   ```

2. Install Rust, which provides `cargo`:

   ```bash
   curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
   . "$HOME/.cargo/env"
   ```

3. Install a [**Nerd Font**](https://www.nerdfonts.com/font-downloads) (Iosevka here, any other works) and select it in the terminal settings:

   ```bash
   mkdir -p ~/.local/share/fonts
   curl -fsSL https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Iosevka.tar.xz | tar -xJ -C ~/.local/share/fonts
   fc-cache -f
   ```

4. Install [**VS Code**](https://code.visualstudio.com/docs/setup/linux) and make sure the `code` command is available.

## Setup

```bash
# Change this path to clone the repo somewhere else
REPO=~/configs

git clone https://github.com/matimortari/configs.git "$REPO"
```

### Zsh

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
P=~/.oh-my-zsh/custom/plugins
git clone https://github.com/zsh-users/zsh-autosuggestions "$P/zsh-autosuggestions"
git clone https://github.com/zsh-users/zsh-syntax-highlighting "$P/zsh-syntax-highlighting"
git clone https://github.com/jirutka/zsh-shift-select "$P/zsh-shift-select"
cargo install atuin pay-respects --locked
ln -sf "$REPO/zsh/.zshrc" ~/.zshrc
chsh -s "$(which zsh)"
```

### Starship

```bash
cargo install starship --locked
mkdir -p ~/.config
ln -sf "$REPO/starship/starship.toml" ~/.config/starship.toml
```

### Git

```bash
git config --global include.path "$REPO/git/.gitconfig"
```

### VS Code

```bash
mkdir -p ~/.config/Code/User
ln -sf "$REPO/code/settings.json" ~/.config/Code/User/settings.json
ln -sf "$REPO/code/keybindings.json" ~/.config/Code/User/keybindings.json
xargs -n1 code --install-extension < "$REPO/code/extensions.txt"
code --list-extensions | sort -f > "$REPO/code/extensions.txt"
```

## Contact

Feel free to reach out to discuss collaboration opportunities or to say hello!

- [**My Email**](mailto:matheus.felipe.19rt@gmail.com)
- [**My LinkedIn Profile**](https://www.linkedin.com/in/matheus-mortari-19rt)
- [**My GitHub Profile**](https://github.com/matimortari)
