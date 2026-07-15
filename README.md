# dotfiles

Terminal environment: **kitty + zsh (oh-my-zsh) + tmux + vim**

## Bootstrap

### 1. System packages

```bash
sudo apt install -y zsh kitty tmux vim nautilus python3-nautilus conky-all fcitx5 fcitx5-pinyin
```

### 2. oh-my-zsh

```bash
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
```

### 3. zsh plugins

```bash
ZSH_CUSTOM=${ZSH_CUSTOM:-~/.oh-my-zsh/custom}
git clone https://github.com/zsh-users/zsh-autosuggestions $ZSH_CUSTOM/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting $ZSH_CUSTOM/plugins/zsh-syntax-highlighting
```

### 4. Fonts

Download and install into `~/.local/share/fonts/`, then `fc-cache -fv`.

| Font | Source |
|---|---|
| LXGW WenKai | https://github.com/lxgw/LxgwWenKai/releases |
| LXGW WenKai Mono | https://github.com/lxgw/LxgwWenKaiMono/releases |
| Symbols Nerd Font | https://github.com/ryanoasis/nerd-fonts/releases |

### 5. Dotfiles repo update

```bash
./scripts/sync-dotfiles.sh dotfiles-list
```

## What's included

| File | Purpose |
|---|---|
| `.zshrc` | zsh config |
| `.vimrc` | vim config |
| `.tmux.conf` | tmux config |
| `.config/conky/` | desktop system monitor |
| `.config/fontconfig/` | per-app font overrides (LXGW WenKai, Nerd Font) |
| `.local/share/nautilus-python/extensions/open-tools` | right-click shortcuts |
| `.local/bin/kitty-fcitx` | helper file for kitty |
