kitty:
	@ln -s kitty ~/.config/kitty

nvim:
	@ln -s nvim ~/.config/nvim

zsh:
	@ln -s .zshrc ~/.zshrc

all: nvim kitty zsh

.PHONY: kitty nvim zsh
