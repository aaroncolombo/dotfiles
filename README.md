# Dotfiles

## Set up a new Mac

Install Git, Oh My Zsh, and tmux. Move any existing `~/.zshrc` and `~/.tmux.conf` to backup names before linking.

```sh
git clone 'git@github.com:aaroncolombo/dotfiles.git' ~/.dotfiles
ln -s ~/.dotfiles/zsh/.zshrc ~/.zshrc
ln -s ~/.dotfiles/tmux/.tmux.conf ~/.tmux.conf
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Open a new shell and run `tmux` if it hasn't started automatically. Press `Ctrl+A`, then capital `I`, to install the plugins. Create `~/Code` to enable automatic attachment in Apple Terminal. Install Glow and link the tracked cheat sheet for easy access from `~/.config`:

```sh
brew install glow
mkdir -p ~/.config
ln -s ~/.dotfiles/cheatsheet.md ~/.config/cheatsheet.md
```

Press `Ctrl+A`, then capital `H`, to open the cheat sheet in a rendered Glow pane.

Put machine-specific aliases and environment setup in `~/.zshrc.local`. Keep Homebrew login setup in `~/.zprofile` and credentials in a credential manager. When a tool offers to edit `~/.zshrc`, put its setup in `~/.zshrc.local` instead.

Edit the linked configs as usual and review changes with `git -C ~/.dotfiles diff` before committing.
