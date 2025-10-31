#!/bin/sh
if [ -d $HOME/.nix-profile/bin ]
then
    echo "### $0: Adding \"\$HOME/.nix-profile/bin\"to \"\$PATH\"."
    PATH="$HOME/.nix-profile/bin:$PATH"
fi
if [ -d /nix/var/nix/profiles/default/bin ]
then
    echo "### $0: Adding \"/nix/var/nix/profiles/default/bin\"to \"\$PATH\"."
    PATH="/nix/var/nix/profiles/default/bin:$PATH"
fi

# Create links for dot files
dir=$PWD/user                    # dotfiles directory
files=".bashrc .zshrc .clenv .clenv_zsh .tmux.conf .ssh/config bin"  # list of files/folders to provide    
# Move existing files and copy new ones
for file in $files; do
    if [ -f $HOME/$file ]; then
        DATE=$(date +"%Y-%m-%d_%H-%M"
        )
        echo "### $0: Moving existing \"$HOME/$file\" to \"$HOME/$file.$DATE\""
        mv $HOME/$file $HOME/$file.$DATE || exit 1
    fi
    echo "### $0: Linking \"$HOME/$file\""
    ln -s $dir/$file $HOME/$file
done

# Configure git
echo "### $0: Starting to configure git client."
git config --global user.name "Christoph Leygraf" || exit 1
git config --global user.email chris@leygraf.de || exit 1
#git config --global push.default simple || exit 1
echo "### $0: Finished configuring of git client."

echo ""
echo "$0 finished $(date)"

exit 0
