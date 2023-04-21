.PHONY: install
install:

#REL_ROOT := $(shell python -c "import os.path; print os.path.relpath('$(CURDIR)', '$(HOME)')")
REL_ROOT = $(shell pwd)/

DOTFILES := Xmodmap
DOTFILES += Xresources
DOTFILES += bash_aliases
DOTFILES += bash_colors
DOTFILES += bashrc
DOTFILES += colordiffrc
DOTFILES += editorconfig
DOTFILES += gitconfig
DOTFILES += gitfiles
DOTFILES += gtkrc-2.0
DOTFILES += goobookrc
DOTFILES += inputrc
DOTFILES += mostrc
DOTFILES += muttrc
DOTFILES += notion
DOTFILES += vim
DOTFILES += vrapperrc
DOTFILES += xsessionrc

install: $(addprefix $(HOME)/.,$(DOTFILES))

$(HOME)/.%: %
	@ ! test -e "$@" || rm -rf -- "$@"
	@ echo '$@ -> $(REL_ROOT)$<'
	@ ln -sf "$(REL_ROOT)$<" "$@"

