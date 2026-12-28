.PHONY: *

# utility
ARCH_PKGS += base-devel stow cotp openssh gnupg pacman-contrib
# GUI
ARCH_PKGS += i3 dmenu xorg xorg-xinit xclip dunst autorandr slock
# fonts
ARCH_PKGS += adobe-source-han-sans-cn-fonts ttf-ibmplex-mono-nerd
# browser
ARCH_PKGS += firefox firefox-tridactyl
# input method
ARCH_PKGS += ibus-rime rime-double-pinyin rime-emoji
# driver
ARCH_PKGS += pipewire-pulse iwd dhcpcd pavucontrol
# programming
ARCH_PKGS += clang jdk-openjdk maven mise git-lfs rust-analyzer
# terminal
ARCH_PKGS += ghostty kitty fish
# password manager
ARCH_PKGS += pass

arch:
	sudo pacman -S $(ARCH_PKGS)

stow:
	stow -t ~ -v -S git/ pip/ npm/ nvim/ tmux/ maven/ fish/ uv/ mise/ ripgrep/ dsh/ \
		i3/ x/ ibus/ tridactyl/ ranger/ kitty/ ghostty/
	# sudo stow -t /etc/X11/xorg.conf.d/ -v -S x11/

# run after stow, which links the mise config
mise:
	mise install

monitor:
	autorandr # see current
	# autorandr --save xiaomi # save and it could auto change monitor:)

wptcl:
	wpctl set-volume @DEFAULT_SINK@ 0.15

# DISPLAY=":0"
# XAUTHORITY="/home/xxgj/.Xauthority"
# XDG_RUNTIME_DIR="/run/user/1000"
# DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus
# * * * * * num=`/usr/bin/task +OVERDUE count`; if [ $num -gt "0" ]; then /usr/bin/notify-send "${num} tasks to be done"; fi
