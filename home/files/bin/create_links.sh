#!/bin/bash
############################
#
# This script creates symlinks from the home directory to any desired dotfiles in ~/dotfiles
#
# from http://blog.smalleycreative.com/tutorials/using-git-and-github-to-manage-your-dotfiles/
#
# modified by chris@leygraf.de 2012-05-19; 2012-08-21
#
############################
echo "$0 started $(date)"

########## Variables

dir=~/dotfiles                    # dotfiles directory
olddir=~/dotfiles_old             # old dotfiles backup directory
files="profile bashrc custom_prompt zshrc zsh tmux.conf screenrc gvimrc vimrc mackup.cfg clenv"    # list of files/folders to symlink in homedir

##########

# create dotfiles_old in homedir
if ! [ -d $olddir ]; then
	echo "Creating $olddir for backup of any existing dotfiles in ~"
	mkdir -p $olddir
	echo "...done"
fi

# change to the dotfiles directory
echo "Changing to the $dir directory"
cd $dir
echo "...done"

# move any existing dotfiles in homedir to dotfiles_old directory, then create symlinks
for file in $files; do
    if [ -h ~/.$file ]; then
	echo "Removing existing softlink \"~/.$file\""
        rm ~/.$file  || exit 1
    elif [ -f ~/.$file ]; then
    	echo "Moving existing \".$file\" from ~/ to $olddir"
    	mv ~/.$file ~/dotfiles_old/ || exit 1
    fi
    echo "Creating symlink to $file in home directory."
    ln -s $dir/$file ~/.$file
done
echo ""
echo "$0 finished $(date)"

exit 0
