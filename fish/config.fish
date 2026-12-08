if status is-interactive
    # Commands to run in interactive sessions can go here
end

fish_add_path $HOME/.bin/
fish_add_path /opt/homebrew/bin/
fish_add_path $HOME/.composer/vendor/bin/
fish_add_path $HOME/.local/bin/
fish_add_path $HOME/Library/Application\ Support/JetBrains/Toolbox/scripts
fish_add_path $HOME/.local/bin
fish_add_path /Applications/Postgres.app/Contents/Versions/18/bin

set -gx EDITOR vim
set -gx VISUAL vim
