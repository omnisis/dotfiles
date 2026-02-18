PLUGINS=(dotfiles)

for plug in ${PLUGINS[*]}; do
	source ${plug}.zsh
done
