echo "\nLoading user .zprofile at $(date +"%Z %Y-%m-%d %H:%M:%S")"
#
# Added by christoph@leygraf.de 2018-07-31
#
# Setup '$PATH'
# moved from .profile by chris@leygraf.de 2022-07-23
if [ -d /usr/local/bin ]; then
	export PATH=/usr/local/bin:$PATH
fi
if [ -d /usr/local/sbin ]; then
	export PATH=/usr/local/sbin:$PATH
fi
if [ -d ~/bin ]; then
	export PATH=~/bin:$PATH
fi
if [ -d ~/local/bin ]; then
	export PATH=~/local/bin:$PATH
fi
# For pipx
if [ -d ~/.local/bin ]; then
	export PATH=~/.local/bin:$PATH
fi
# Include snap in $PATH
if [ -d /snap/bin ];
then
    PATH="/snap/bin:$PATH"
fi
# Homebrew
if [ -f /opt/homebrew/bin/brew ]; 
then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi
# Check for homebrew on LINUX
test -d ~/.linuxbrew && eval "$(~/.linuxbrew/bin/brew shellenv)"
test -d /home/linuxbrew/.linuxbrew && eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
# Add Nix paths ny chris@leygraf.de 2022-09-17
OLD_PATH=$PATH && PATH=""
if [ -d /nix/var/nix/profiles/default/bin ]; then
	export PATH=/nix/var/nix/profiles/default/bin:$PATH
fi
if [ -d ~/.nix-profile/bin ]; then
	export PATH=~/.nix-profile/bin:$PATH
fi
# Nix home manager
if [ -f $HOME/.nix-profile/etc/profile.d/hm-session-vars.sh ]; then
  source $HOME/.nix-profile/etc/profile.d/hm-session-vars.sh
fi
# Nix-darwin /etc/static/bashrc
if [ -f /etc/static/bashrc ]; then
  source /etc/static/bashrc > /dev/null 2>&1
fi
export PATH=$OLD_PATH:$PATH
