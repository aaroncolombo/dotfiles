# Dotfiles

## Set up a new Mac

Install Git, Oh My Zsh, tmux, and Vim. Move any existing `~/.zshrc`, `~/.tmux.conf`, `~/.vimrc`, and `~/.vim/pack/markdown/start` to backup names before linking.

```sh
git clone 'git@github.com:aaroncolombo/dotfiles.git' ~/.dotfiles
git -C ~/.dotfiles submodule update --init --recursive
ln -s ~/.dotfiles/zsh/.zshrc ~/.zshrc
ln -s ~/.dotfiles/tmux/.tmux.conf ~/.tmux.conf
ln -s ~/.dotfiles/vim/.vimrc ~/.vimrc
mkdir -p ~/.vim/pack/markdown
ln -s ~/.dotfiles/vim/pack/markdown/start ~/.vim/pack/markdown/start
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Open a new shell and run `tmux` if it hasn't started automatically. Press `Ctrl+A`, then capital `I`, to install the plugins. Create `~/Code` to enable automatic attachment in Apple Terminal. Install Glow and link the tracked cheat sheet for easy access from `~/.config`:

```sh
brew install glow
mkdir -p ~/.config
ln -s ~/.dotfiles/cheatsheet.md ~/.config/cheatsheet.md
```

Press `Ctrl+A`, then capital `H`, to open the cheat sheet in a rendered Glow pane.

The Vim setup uses Vim's native package loading for `vim-markdown` and its `tabular` dependency, plus vim-plug for `markdown-preview.nvim`. The preview plugin requires Node.js; its vim-plug install hook builds the app. Open a Markdown file and press `Space`, `Space`, `p` for a live browser preview, or `Space`, `m`, `p` for a rendered Glow preview. The browser preview listens on localhost only. See `cheatsheet.md` for more Markdown commands.

Put machine-specific aliases and environment setup in `~/.zshrc.local`. Keep Homebrew login setup in `~/.zprofile` and credentials in a credential manager. When a tool offers to edit `~/.zshrc`, put its setup in `~/.zshrc.local` instead.

Edit the linked configs as usual and review changes with `git -C ~/.dotfiles diff` before committing.
