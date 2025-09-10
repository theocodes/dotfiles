if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -U fish_greeting

set -gx EDITOR nvim
set -gx GOPATH ~/Go
set -gx GOBIN $GOPATH/bin

fish_add_path $GOBIN
fish_add_path ~/.cargo/bin
fish_add_path ~/dotfiles/bin

abbr e $EDITOR
abbr rel exec fish
abbr lg lazygit
abbr ll exa -la
abbr l exa -la
abbr t tree -L 2 

zoxide init fish | source
starship init fish | source
tv init fish | source
mise activate fish | source

# Source secrets file if it exists
if test -f ~/.secrets
    source ~/.secrets
end
