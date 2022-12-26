#-------------------------------------------------------------
# Some settings
#-------------------------------------------------------------

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
export HISTFILESIZE=4000

# Share the history amongst all terminals
# This tells bash to save the history after *each* command
# default behaviour is to save history on terminal exit
shopt -s histappend histreedit histverify
__prompt_command() {
	# append history lines from this session to the history file
	history -a
	# read all history lines not already read from the history file and
	# append them to the history list
	history -n
	# set terminal title to the current directory
	echo -en "\e]0;bash: ${PWD/#$HOME/\~}\a"
}
export PROMPT_COMMAND='__prompt_command'

export EDITOR="vim"
export PAGER='less'
export LESS='-RS'
export TERM='xterm-256color'
export LC_ALL='en_US.utf-8'
export LANG=$LC_ALL
export PATH=$PATH:~/.cargo/bin

#--------------#
# shell prompt #
#--------------#
fancy_prompt() {
	local Z="\[\e[0m\]"		# unset all colors

	local y="\[\e[38;5;220m\]"	# prompt char: yellow 220
	local R="\[\e[1;38;5;196m\]"	# root username: bold red 196
	local r="\[\e[38;5;160m\]"	# root host: red 160
	local G="\[\e[1;38;5;39m\]"	# username: bold blue 39
	local g="\[\e[38;5;39m\]"	# host: blue 39
	local p="\[\e[38;5;197m\]"	# git: pink 197
	local c="\[\e[38;5;47m\]"	# current directory: green 47

	# My colors
	local RED="\[\e[1;38;5;88m\]"	# username: bold red 88
	local red="\[\e[38;5;88m\]"	# host: bold red 88
	local gold=$y			# current directory: yellow 220
	local GREEN=$"\[\e[1;38;5;34m\]"
	local green=$"\[\e[38;5;34m\]"	# git: green 34

	if [ `id -u` = 0 ]; then
		# custom color for 'root'
		export PS1="$R\u$Z$r@\h$Z:$c\w$Z$y\$$Z "
	else
		#export PS1="$G\u$Z$g@\h$Z:$c\w$Z$p\$(__git_ps1 ' %s')$Z$y\$$Z "
		export PS1="$RED\u$Z$red@\h$Z:$gold\w$Z$green\$(__git_ps1 ' %s')$Z$GREEN\$$Z "
	fi
}
fancy_prompt
unset -f fancy_prompt

if [ -f /usr/share/bash-completion/completions/git-prompt ]; then
	# bash-prompt-git
	# ub18.04 -> /usr/lib/git-core/git-sh-prompt
	source /usr/share/bash-completion/completions/git-prompt
fi

if [ -f /usr/share/bash-completion/completions/git ]; then
	# bash-completion-git
	source /usr/share/bash-completion/completions/git

	# Add git completion to aliases
	__git_complete g __git_main
	__git_complete gg _git_grep
fi

if [ -f ~/.bash_aliases ]; then
	. ~/.bash_aliases
fi

LS_COLORS='rs=0:di=01;34:ln=01;36:mh=00:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:mi=00:su=37;41:sg=30;43:ca=30;41:tw=30;102:ow=34;102:st=37;44:ex=01;92:*.tar=01;31:*.tgz=01;31:*.arc=01;31:*.arj=01;31:*.taz=01;31:*.lha=01;31:*.lz4=01;31:*.lzh=01;31:*.lzma=01;31:*.tlz=01;31:*.txz=01;31:*.tzo=01;31:*.t7z=01;31:*.zip=01;31:*.z=01;31:*.Z=01;31:*.dz=01;31:*.gz=01;31:*.lrz=01;31:*.lz=01;31:*.lzo=01;31:*.xz=01;31:*.zst=01;31:*.tzst=01;31:*.bz2=01;31:*.bz=01;31:*.tbz=01;31:*.tbz2=01;31:*.tz=01;31:*.deb=01;31:*.rpm=01;31:*.jar=01;31:*.war=01;31:*.ear=01;31:*.sar=01;31:*.rar=01;31:*.alz=01;31:*.ace=01;31:*.zoo=01;31:*.cpio=01;31:*.7z=01;31:*.rz=01;31:*.cab=01;31:*.wim=01;31:*.swm=01;31:*.dwm=01;31:*.esd=01;31:*.jpg=01;35:*.jpeg=01;35:*.mjpg=01;35:*.mjpeg=01;35:*.gif=01;35:*.bmp=01;35:*.pbm=01;35:*.pgm=01;35:*.ppm=01;35:*.tga=01;35:*.xbm=01;35:*.xpm=01;35:*.tif=01;35:*.tiff=01;35:*.png=01;35:*.svg=01;35:*.svgz=01;35:*.mng=01;35:*.pcx=01;35:*.mov=01;35:*.mpg=01;35:*.mpeg=01;35:*.m2v=01;35:*.mkv=01;35:*.webm=01;35:*.ogm=01;35:*.mp4=01;35:*.m4v=01;35:*.mp4v=01;35:*.vob=01;35:*.qt=01;35:*.nuv=01;35:*.wmv=01;35:*.asf=01;35:*.rm=01;35:*.rmvb=01;35:*.flc=01;35:*.avi=01;35:*.fli=01;35:*.flv=01;35:*.gl=01;35:*.dl=01;35:*.xcf=01;35:*.xwd=01;35:*.yuv=01;35:*.cgm=01;35:*.emf=01;35:*.ogv=01;35:*.ogx=01;35:*.aac=00;36:*.au=00;36:*.flac=00;36:*.m4a=00;36:*.mid=00;36:*.midi=00;36:*.mka=00;36:*.mp3=00;36:*.mpc=00;36:*.ogg=00;36:*.ra=00;36:*.wav=00;36:*.oga=00;36:*.opus=00;36:*.spx=00;36:*.xspf=00;36:';
export LS_COLORS
