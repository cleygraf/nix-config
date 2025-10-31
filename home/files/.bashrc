# .bashrc
echo "\nLoading user .bashrc at $(date +"%Z %Y-%m-%d %H:%M:%S")"
# If in terminal try to switch to zsh
[ -t 0 ] && [ -x /bin/zsh ] && /bin/zsh && exit 0

# Source global definitions
if [ -f /etc/bashrc ]; then
	. /etc/bashrc
fi

# Added by christoph@leygraf.de 2019-02-8
#
if [ -f ~/.clenv ]; then
	. ~/.clenv
fi

# Allow ctrl-S ctrl-Q in terminals:
#stty -ixon


case ${TERM} in

    linux|xterm*|rxvt*)
        export PROMPT_COMMAND='echo -ne "\033]0;${HOSTNAME%%.*}: ${PWD##*/}\007"'
        ;;

    screen*)

        # user command to change default pane title on demand
        #function title { TMUX_PANE_TITLE="$*"; }

        # function that performs the title update (invoked as PROMPT_COMMAND)
        #function update_title { printf "\033]2;%s\033\\" "${1:-$TMUX_PANE_TITLE}"; }

        # default pane title is the name of the current process (i.e. 'bash')
        #TMUX_PANE_TITLE=$(ps -o comm $$ | tail -1)

        # Reset title to the default before displaying the command prompt
        #PROMPT_COMMAND=${PROMPT_COMMAND:+$PROMPT_COMMAND; }'update_title'   

        # Update title before executing a command: set it to the command
        #trap 'update_title "$BASH_COMMAND"' DEBUG

	export PROMPT_COMMAND='echo -ne "\033k${HOSTNAME%%.*}: ${PWD##*/}\033\\" '
        ;;

esac

if ! [ -z ${WSLENV+x} ]; 
then
	export ZSH_DISABLE_COMPFIX="true"
fi

# Vagrant command completion
if [ -f /opt/vagrant/embedded/gems/2.2.10/gems/vagrant-2.2.10/contrib/bash/completion.sh ]; then
    . /opt/vagrant/embedded/gems/2.2.10/gems/vagrant-2.2.10/contrib/bash/completion.sh
fi
#
