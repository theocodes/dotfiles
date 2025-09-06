# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source ~/.local/share/omarchy/default/bash/rc

alias e="$EDITOR"
alias ll="exa -la"
alias rel="exec $SHELL"

export GOPATH=~/Go
export GOBIN=$GOPATH/bin

export PATH=$PATH:$GOBIN

source ~/.secrets
