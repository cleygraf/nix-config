# .profile
#
# last modified by christoph@leygraf 2018-07-27

# User specific aliases and functions

# modified by christoph@leygraf.de 2018-07-27
# if [ -f ~/.bashrc ]; then
# 	. ~/.bashrc
# fi
echo "\nLoading user .profile at $(date +"%Z %Y-%m-%d %H:%M:%S")"
# Source system wide profile
if [ -f /etc/profile ]; then
	. /etc/profile
fi

# if [ -f ~/.clenv ]; then
# 	source ~/.clenv
# fi

# Flatpak
export XDG_DATA_DIRS=$XDG_DATA_DIRS:/usr/share:/var/lib/flatpak/exports/share:$HOME/.local/share/flatpak/exports/share