#!/bin/bash

# switch between root and normal user with the command 'op'
# 'op' stands for 'operator'
function op()
{
	if [ "`id -u`" = 0 ]; then
		exit
	else
		sudo su -
	fi
}

unalias -a

# Env
alias h='history'
alias j='jobs -l'
alias which='type -a'
alias path='echo -e ${PATH//:/\\n}'
alias libpath='echo -e ${LD_LIBRARY_PATH//:/\\n}'

function env() {
	if [ $# -eq 0 ]; then
		command env | sort
	else
		command env "$@"
	fi
}

# Pkg
alias f2pkg='dpkg -S'
alias pkg2f='dpkg -L'

function pkgfreeze() {
    # Compare apt initial-status VS current status
    comm -23 <(apt-mark showmanual | sort -u) <(zcat /var/log/installer/initial-status.gz | sed -n 's/^Package: //p' | sort -u)

    # Option 2:
    # (z)cat /var/log/apt/history.log(.*.gz)

    # Equivalent for python:
    # pip freeze
}

# Files
function utf8() {
	iconv -f ISO-8859-1 -t UTF-8 "$1" -o "$1"
}

function ff() {
	# fuzzy find (case insensitive)
	find . | grep -i $1
}


lsopt="-hF"
if command ls --time-style=iso &>/dev/null; then
	lsopt="$lsopt --time-style=iso"
fi
if command ls --color=auto &>/dev/null; then
	lsopt="$lsopt --color=auto"
fi
alias ls="ls $lsopt"
unset lsopt
alias l="ls -l"
alias la="l -A"
alias lt="l -t"
alias ll="ls -CF"

alias f='file'
alias c='cat'
alias b='bat'
alias t='tree'
alias td='tree -d'
alias imginfo='identify -verbose'
alias mkdir='mkdir -p'

alias g='git'
alias gg='git grep -n'
alias git-grep-all='git branch-local | xargs git grep'

alias grep='grep --color=auto'
alias cgrep='grep --color=always'
alias gr='grep -r'
alias gR='grep -R'

alias v="vim"
alias vi="vim"
alias e="emacs -nw"

# trailing space SHOULD trigger alias support for next word (aka the xargs cmd)
alias xargs="xargs "

if type colordiff >/dev/null 2>&1; then
	alias diff='colordiff -Nap'
	alias gdiff='colordiff -Naup'
else
	alias gdiff='diff -Naup'
fi

alias doc="sphinx-build . _doc/"

# Music
alias tag='mid3v2'
alias tags='tag -f'
alias untag='tag --delete-frames'
alias tag_subgenre='tag --TIT1'
alias tag_label='tag --TPUB'
alias tag_mood='tag --TMOO'
alias tag_riddim='tag --TCOMM'

#alias ydl='youtube-dl -x --audio-format mp3'
alias ydl='~/work/git/pub/youtube-dl/youtube-dl -x --audio-format mp3'

# System
alias du='du -kh'       # Makes a more readable output.
alias df='df -kTh'

#alias netsock='netstat -patun'
#alias iptables-dump='iptables -nvL --line-numbers'
#alias todo='iptables-save'

# Remote
#alias curlinfo='curl -I'
alias sshunsafe='ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null'
alias scpunsafe='scp -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null'
key=/aston/h_debit/deliveries/delivery/packager/master/ansible/FS/home/rbb/.ssh/robobuild
if [ -f $key ]; then
	alias sshrbb="ssh -i $key -l robobuild"
	alias scprbb="scp -i $key -o User=robobuild"
fi

# Help
# enable color in man pages: bold is CYAN, underline is GREEN
function man() {
	LESS_TERMCAP_md=$'\e[1;36m' \
	LESS_TERMCAP_me=$'\e[0m' \
	LESS_TERMCAP_us=$'\e[1;32m' \
	LESS_TERMCAP_ue=$'\e[0m' \
	command man "$@"
}

if type pinfo >/dev/null 2>&1; then
	alias info=pinfo
fi
