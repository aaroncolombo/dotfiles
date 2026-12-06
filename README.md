# Dotfiles

## Set up a new Mac

Install Git, Oh My Zsh, and tmux. Replace `REPO_URL` with the Git clone URL. Move any existing `~/.zshrc` and `~/.tmux.conf` to backup names before linking.

```sh
git clone 'git@github.com:aaroncolombo/dotfiles.git' ~/.dotfiles
ln -s ~/.dotfiles/zsh/.zshrc ~/.zshrc
ln -s ~/.dotfiles/tmux/.tmux.conf ~/.tmux.conf
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Open a new shell and run `tmux` if it hasn't started automatically. Press `Ctrl+A`, then capital `I`, to install the plugins. Create `~/Code` to enable automatic attachment in Apple Terminal. The optional `Ctrl+A`, then capital `H`, shortcut needs Glow and your own `~/.config/cheatsheet.md`.

Put machine-specific aliases and environment setup in `~/.zshrc.local`. Keep Homebrew login setup in `~/.zprofile` and credentials in a credential manager. When a tool offers to edit `~/.zshrc`, put its setup in `~/.zshrc.local` instead.

Edit the linked configs as usual and review changes with `git -C ~/.dotfiles diff` before committing.
