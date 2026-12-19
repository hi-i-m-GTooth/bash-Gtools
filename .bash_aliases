# shellcheck shell=bash
#
# gtools - shortcuts for everyday development on Linux.
#
# Meant to be sourced by an interactive bash, e.g. from ~/.bashrc:
#     [ -f /path/to/bash-Gtools/.bash_aliases ] && . /path/to/bash-Gtools/.bash_aliases
# Safe to source more than once.

# ---------------------------------------------------------------------------
# Git
# ---------------------------------------------------------------------------
alias gits='git status'
alias gitp='git push'
alias gitpl='git pull'
alias gitc='git commit'
alias gitca='git commit --amend'
alias gitch='git checkout'
alias gitb='git branch'
alias gitl='git log --oneline --graph --decorate'

# Tab completion for the git aliases. Completion is only useful in an
# interactive shell, so skip the work everywhere else.
if [[ $- == *i* ]]; then
    # __git_complete comes from git's completion script. bash-completion loads
    # that script lazily (on the first `git <Tab>`), and ~/.bashrc usually
    # sources this file before bash-completion anyway, so load it here.
    if ! declare -F __git_complete >/dev/null; then
        for __gtools_f in \
            /usr/share/bash-completion/completions/git \
            /usr/share/git/completion/git-completion.bash \
            /usr/share/git-core/contrib/completion/git-completion.bash \
            /etc/bash_completion.d/git \
            "$HOME/.git-completion.bash"; do
            if [[ -r $__gtools_f ]]; then
                # shellcheck source=/dev/null
                . "$__gtools_f"
                break
            fi
        done
        unset __gtools_f
    fi

    if declare -F __git_complete >/dev/null; then
        __git_complete gits  _git_status
        __git_complete gitp  _git_push
        __git_complete gitpl _git_pull
        __git_complete gitc  _git_commit
        __git_complete gitca _git_commit
        __git_complete gitch _git_checkout
        __git_complete gitb  _git_branch
        __git_complete gitl  _git_log
    fi
fi

# ---------------------------------------------------------------------------
# Others
# ---------------------------------------------------------------------------

# Update Claude Code to the latest version from npm. sudo is used only when the
# global npm prefix is not writable by the current user, so the command also
# works with user-level node installs such as nvm, where `sudo npm` would fail.
unalias ccup 2>/dev/null
ccup() {
    local prefix dir
    prefix=$(npm prefix -g) || return
    dir=$prefix/lib/node_modules
    [[ -d $dir ]] || dir=$prefix

    if [[ -w $dir ]]; then
        npm install -g @anthropic-ai/claude-code@latest
    else
        sudo npm install -g @anthropic-ai/claude-code@latest
    fi
}
