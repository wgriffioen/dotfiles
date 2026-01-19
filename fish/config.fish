if status is-interactive
    # Commands to run in interactive sessions can go here
end

fish_add_path $HOME/Library/Application\ Support/Herd/bin/
fish_add_path $HOME/.bin/
fish_add_path /opt/homebrew/bin/
fish_add_path $HOME/.composer/vendor/bin/
fish_add_path $HOME/.local/bin/
fish_add_path $HOME/Library/Application\ Support/JetBrains/Toolbox/scripts

set -Ux HERD_PHP_83_INI_SCAN_DIR "$HOME/Library/Application Support/Herd/config/php/83/"
set -Ux HERD_PHP_84_INI_SCAN_DIR "$HOME/Library/Application Support/Herd/config/php/84/"
set -Ux HERD_PHP_85_INI_SCAN_DIR "$HOME/Library/Application Support/Herd/config/php/85/"

alias artisan="php artisan"
alias editfish="vim ~/.config/fish/config.fish && . ~/.config/fish/config.fish"
alias nah="git reset --hard && git clean -df"

abbr -g ci 'composer install'
abbr -g pa 'php artisan'
