.PHONY: *

debian:
	sudo apt update \
	&& sudo apt upgrade -y \
	&& sudo apt install git git-lfs build-essential stow \
	python3-distutils python3-venv -y \
	&& sudo apt autoremove -y && sudo apt clean -y \
	&& git lfs install

arch:
	sudo pacman -S \
	# utility
	base-devel stow unzip task kdeconnect ripgrep fd fzf jq cotp \
	# secure shell
	openssh \
	# encryption
	gnupg \
	# shell
	zsh \
	# windows manager
	i3 \
	# launcher
	dmenu \
	# X server
	xorg xorg-xinit xclip dunst autorandr \
	# fonts
	noto-fonts noto-fonts-cjk ttf-ibmplex-mono-nerd \
	# browser
	firefox firefox-tridactyl \
	# input method
	ibus-rime rime-double-pinyin rime-emoji \
	# driver
	pipewire-pulse iwd dhcpcd pavucontrol \
	# editor
	neovim \
	# programming
	python clang jdk-openjdk maven nodejs npm mise uv \
	# terminal
	ghostty tmux \
	# password manager
	pass \
	# proxy
	v2ray clash \
	# library
	python-sortedcontainers \
	# language server protocol
	lua-language-server autopep8 prettier ruff

	# proxy
	brew install sing-box basedpyright

cli:
	stow -t ~ -v -S git/ ssh/ pip/ npm/ task/ nvim/ tmux/ zsh/ maven/ fish/ uv/

gui:
	stow -t ~ -v -S i3/ x/ alacritty/ ibus/ tridactyl/ code/ ranger/ kitty/
	sudo stow -t /etc/X11/xorg.conf.d/ -v -S x11/

code:
	code --install-extension DavidAnson.vscode-markdownlint
	code --install-extension Lencerf.beancount
	code --install-extension ms-pyright.pyright
	code --install-extension vscodevim.vim

monitor:
	autorandr # see current
	# autorandr --save xiaomi # save and it could auto change monitor:)

wptcl:
	wpctl set-volume @DEFAULT_SINK@ 0.15

cron:
	# DISPLAY=":0"
	# XAUTHORITY="/home/xxgj/.Xauthority"
	# XDG_RUNTIME_DIR="/run/user/1000"
	# DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus
	# * * * * * num=`/usr/bin/task +OVERDUE count`; if [ $num -gt "0" ]; then /usr/bin/notify-send "${num} tasks to be done"; fi
