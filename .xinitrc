#!/bin/bash
case $(tty | cut -b9-) in
	(2) exec xfce4-session;;
	(5) exec i3;;
	(6) [ "$DESKTOP_SESSION" = plasma ] && (export DESKTOP_SESSION=plasma; exec startplasma-x11);;
	(7) exec openbox-session;;
esac
