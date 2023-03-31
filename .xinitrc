#!/bin/bash
case $(tty | cut -b9-) in
	(2) exec xfce4-session;;
	(4) exec i3;;
	(5) exec openbox-session;;
	(6) [ "$DESKTOP_SESSION" = plasma ] && (export DESKTOP_SESSION=plasma; exec startplasma-x11);;
	(7) exec openbox-session;;
esac
