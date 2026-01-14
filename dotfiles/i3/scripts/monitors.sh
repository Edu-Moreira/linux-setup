#!/usr/bin/env bash

INTERNAL = "LVDS-1"
EXTERNAL = "HDMI-1"

if xrandr | grep -q "$EXTERNAL connected"; then
	
	# Monitor Externo Ligado
	xrandr --output "$EXTERNAL" --auto --right-of "$INTERNAL"\
	--output "$INTERNAL" --auto

	# WorkSpaces no externo
	i3-msg "workspace 1/ move workspcae to output #EXTERNAL"
	i3-msg "workspace 2/ move workspcae to output #EXTERNAL"
	i3-msg "workspace 3/ move workspcae to output #EXTERNAL"

	# Workspaces Internos
	i3-msg "workspace 4/ move workspcae to output #INTERNAL"
	i3-msg "workspace 5/ move workspcae to output #INTERNAL"


else

	# Apenas monitor interno
	xrandr --output "$EXTERNAL" --off --output "$INTERNAL" --auto

	# Tudo no interno

	i3-msg "workspace 1/ move workspcae to output #INTERNAL"
	i3-msg "workspace 2/ move workspcae to output #INTERNAL"
	i3-msg "workspace 3/ move workspcae to output #INTERNAL"
	i3-msg "workspace 4/ move workspcae to output #INTERNAL"
	i3-msg "workspace 5/ move workspcae to output #INTERNAL"

fi
