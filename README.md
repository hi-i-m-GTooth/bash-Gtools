# gtools
Efficient self-defined tools for development in Linux

## Install
Clone the repo and source `.bash_aliases` from your `~/.bashrc`:
```bash
git clone https://github.com/hi-i-m-GTooth/bash-Gtools.git ~/bash-Gtools
echo '[ -f ~/bash-Gtools/.bash_aliases ] && . ~/bash-Gtools/.bash_aliases' >> ~/.bashrc
```
Open a new terminal (or run `. ~/.bashrc`) to start using them. Run `git pull` in the clone to update.

Tab completion for the git aliases uses git's own bash completion script, which most distributions ship with git (or the `bash-completion` package).

## Intro
### Git
All git aliases support tab completion, like the `git` subcommand they stand for.
* **gits** - `git status`.
* **gitp** - `git push`.
* **gitpl** - `git pull`.
* **gitc** - `git commit`.
* **gitca** - `git commit --amend`.
* **gitch** - `git checkout`.
* **gitb** - `git branch`.
* **gitl** - `git log --oneline --graph --decorate`.
### Others
* **ccup** - Update Claude Code to the latest version from npm (uses `sudo` only when the global npm directory needs it).
