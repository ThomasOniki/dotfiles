#!/bin/sh

if [ -x /usr/bin/notify-send ]; then
	notify-send SSH "$(ps -o pid=P,args= | sed -n "s/^$PPID [ ]*\(.*\)/\1/pg")"
else
	osascript -e "display notification \"$(ps $PPID -o args=)\" with title \"SSH\""
fi

if ssh-add -l >/dev/null 2>&1; then
	nc "$1" "$2"
	exit
fi

if ! pgrep KeePassXC >/dev/null; then
	if [ -x /usr/bin/swaymsg ]; then
		swaymsg exec keepassxc
	else
		open -a KeePassXC
	fi
	sleep 1
fi

if [ -x /usr/bin/swaymsg ]; then
	swaymsg '[app_id="org.keepassxc.KeePassXC"]' focus
else
	open -a KeePassXC
fi

until ssh-add -l >/dev/null 2>&1; do
	sleep 1
done

nc "$1" "$2"
