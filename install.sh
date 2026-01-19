#!/bin/bash

# Install or update Homebrew
which -s brew
if [[ $? != 0 ]] ; then
    # Install Homebrew
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    brew update
fi

# Install all the brews and casks from the Brewfile
brew bundle --file ~/.dotfiles/Brewfile

# Install the fish configuration
if [ ! -e ~/.config/fish ]; then
    echo "Linking the fish configuration"
    ln -s ~/.dotfiles/fish ~/.config/fish
else
    echo "Fish configurtion already linked"
fi

FISH_PATH="$(which fish)"

if ! grep "$FISH_PATH" /etc/shells; then
    echo "Adding $FISH_PATH to /etc/shells with sudo"

    sudo echo $FISH_PATH >> /etc/shells
else
    echo "$FISH_PATH was already added to /etc/shells"
fi

# Set fish as the default shell
if [ $FISH_PATH != $SHELL ]; then
    echo "Setting fish as the default shell"

    chsh -s $FISH_PATH
else
    echo "Fish is already set as the default shell"
fi

# Link and initialize the vim configuration
if [ ! -e ~/.config/vim ]; then
    echo "Linkgin the vim configuration"
    ln -s ~/.dotfiles/vim ~/.config/vim

    if [ ! -d ~/.config/vim/bundle/Vundle.vim ]; then
        echo "Installing vundle to install manage the plugins"
        git clone https://github.com/VundleVim/Vundle.vim.git ~/.config/vim/bundle/Vundle.vim
    fi

    echo "Installing the required vim plugins"
    vim +PluginInstall +qall
else 
    echo "Vim configuration already linked"
fi


# Link and install the tmux configuration
if [ ! -e ~/.config/tmux ]; then
    echo "Linking the vim configuration"
    ln -s ~/.dotfiles/tmux ~/.config/tmux

    if [ ! -d ~/.config/tmux/plugins/tpm ]; then
        echo "Installing the tmux plugin manager"
        git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
    fi
else
    echo "Tmux configuration already linked"
fi

# Install the required asdf plugins
asdf plugin add nodejs https://github.com/asdf-vm/asdf-nodejs.git
asdf plugin add ruby https://github.com/asdf-vm/asdf-ruby.git
asdf plugin add python https://github.com/asdf-community/asdf-python.git

# Link the git configuration
if [ ! -e ~/.config/git ]; then
    echo "Linking the git configuration"
    ln -s ~/.dotfiles/git ~/.config/git
else
    echo "Git configuration already linked"
fi
