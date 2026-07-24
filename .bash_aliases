alias gits='git status'
alias gitp='git push'
alias gitpl='git pull'
alias gitc='git commit'
alias gitca='git commit --amend'
alias gitch='git checkout'
alias gitb='git branch'

# __git_complete is defined in git's bash completion script, which bash-completion
# loads lazily. Source it explicitly so the calls below work at shell startup.
if declare -f __git_complete &>/dev/null || { [ -f /usr/share/bash-completion/completions/git ] && . /usr/share/bash-completion/completions/git; }; then
    __git_complete gitch _git_checkout
    __git_complete gitb _git_branch
fi
alias gitl='git log --oneline --graph --decorate'
alias ccup='sudo npm update -g @anthropic-ai/claude-code'
