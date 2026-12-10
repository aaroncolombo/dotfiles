# Terminal Cheat Sheet

## tmux

### Navigation

* `Ctrl+a` + Arrow — move between panes
* `Ctrl+a Ctrl+a` — cycle to next pane
* `Ctrl+a a` — send literal `Ctrl+a`

### Panes & windows

* `Ctrl+a %` — split left/right
* `Ctrl+a "` — split top/bottom
* `Ctrl+a c` — new window
* `Ctrl+a H` — open this cheat sheet

### Config

* `Ctrl+a r` — reload tmux config
* `Ctrl+a [` — enter copy mode

### Copy mode

* `v` — start selection
* `y` — copy selection and exit
* `q` — exit copy mode

---

## Vim

### Markdown plugin

* `Space mp` — open the current Markdown file as a rendered Glow preview; press `q` to return to Vim
* `Space Space p` — start the live browser preview; repeat to toggle it off
* `]]` / `[[` — move to the next / previous heading
* `ge` — open the Markdown link under the cursor in Vim
* `gx` — open the link under the cursor in a browser
* `:Toc` — open a navigable table of contents
* `:Toch` / `:Toct` — open the table of contents horizontally / in a new tab
* `:InsertToc` — insert a table of contents at the cursor
* `:TableFormat` — format the table under the cursor

### Normal mode

Use this for navigation and commands.

#### Navigation

* `h` — left
* `j` — down
* `k` — up
* `l` — right
* `w` — next word
* `b` — previous word
* `0` — start of line
* `$` — end of line
* `gg` — top of file
* `G` — bottom of file

#### Editing

* `dd` — delete line
* `yy` — copy line
* `p` — paste
* `u` — undo
* `Ctrl+r` — redo
* `x` — delete character

#### Change mode

* `i` — enter insert mode
* `a` — insert after cursor
* `o` — open new line below
* `O` — open new line above
* `v` — enter visual mode
* `V` — visual line mode
* `:` — enter command mode

### Insert mode

Use this for typing text.

* `Esc` — return to normal mode
* `Ctrl+[ ` — also return to normal mode

### Visual mode

Use this for selecting text.

* `h j k l` — extend selection
* `w` — extend by word
* `y` — copy selection
* `d` — delete selection
* `c` — change selection
* `Esc` — return to normal mode

### Command mode

Start from normal mode with `:`.

#### Save & quit

* `:w` — save
* `:q` — quit
* `:wq` — save and quit
* `:x` — save and quit
* `:q!` — quit without saving

#### Search

* `/text` — search forward
* `?text` — search backward
* `n` — next match
* `N` — previous match

---

## Shell

### Navigation

* `pwd` — show current directory
* `ls` — list files
* `cd <dir>` — change directory
* `cd ..` — go up one directory
* `cd ~` — go home
* `cd -` — go to previous directory

### Files & directories

* `mkdir <dir>` — create directory
* `touch <file>` — create file
* `cp <src> <dst>` — copy
* `mv <src> <dst>` — move or rename
* `rm <file>` — remove file
* `rm -r <dir>` — remove directory recursively

### Viewing files

* `cat <file>` — print file
* `less <file>` — view file interactively
* `head <file>` — first lines
* `tail <file>` — last lines
* `tail -f <file>` — follow file updates

### Search

* `grep "text" <file>` — search inside a file
* `grep -r "text" .` — search recursively
* `find . -name "file"` — find files
* `history` — show command history

### Processes

* `ps` — show processes
* `top` — live process view
* `kill <PID>` — stop a process
* `Ctrl+c` — interrupt current command
* `Ctrl+z` — suspend current command
* `jobs` — show suspended/background jobs
* `fg` — bring job to foreground
* `bg` — continue job in background

### Useful shell shortcuts

* `Ctrl+a` — beginning of line
* `Ctrl+e` — end of line
* `Ctrl+u` — delete to beginning of line
* `Ctrl+k` — delete to end of line
* `Ctrl+r` — search command history
* `Tab` — autocomplete

---

## Git

### Status

* `git status` — show current state
* `git diff` — show unstaged changes
* `git diff --staged` — show staged changes

### Stage & commit

* `git add <file>` — stage file
* `git add .` — stage all changes
* `git commit -m "message"` — create commit

### History

* `git log --oneline` — compact history
* `git log --graph --oneline --all` — graph view
* `git show <commit>` — inspect commit

### Branches

* `git branch` — list branches
* `git switch <branch>` — switch branch
* `git switch -c <branch>` — create and switch branch

### Remote

* `git fetch` — fetch remote changes
* `git pull` — fetch and merge/rebase
* `git push` — push commits

---

## Codex CLI

Enter slash commands in the Codex prompt.

* `/status` — show session and account usage, including the five-hour limit and reset time when available
* `/help` — list available commands and features
* `/model` — view or change the model and reasoning effort
* `/permissions` — view or change approval and sandbox settings
* `/compact` — summarize the conversation to make room for more work
* `/new` — start a new conversation
* `/resume` — resume a previous conversation
* `/quit` — exit Codex

---

## SSH

### Connect

* `ssh user@host` — connect to remote host
* `ssh -p <port> user@host` — connect on custom port

### Copy files

* `scp file user@host:path` — copy file to remote
* `scp user@host:path file` — copy file from remote
* `scp -r dir user@host:path` — copy directory recursively

### Keys

* `ssh-keygen` — create SSH key
* `ssh-add` — add key to SSH agent

---

## Homebrew

* `brew search <package>` — search package
* `brew install <package>` — install package
* `brew uninstall <package>` — remove package
* `brew update` — update Homebrew metadata
* `brew upgrade` — upgrade packages
* `brew list` — list installed packages

---

## Quick reminders

* tmux prefix is `Ctrl+a`
* `Ctrl+a H` opens this cheat sheet
* in Vim, press `Esc` if unsure which mode you are in
* in tmux copy mode, `q` exits
* in Glow, `q` closes the cheat-sheet pane

