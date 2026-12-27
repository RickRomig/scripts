#!/usr/bin/env bash
##########################################################################
# Script Name  : checkinit.sh
# Description  : Checks what init system is being used.
# Dependencies : None
# Arguments    : None
# Author       : Copyright (C) 2022, Richard B. Romig, Mosfanet
# Email        : rick.romig@gmail.com | rick.romig@mymetronet.net
# Created      : 07 Sep 2022
# Updated      : 27 Dec 2026
# Version      : 3.1.26361
# Comments     : Checks for OpenRC, Runit, and SystemD, SysV
# TODO (Rick)  :
# License      : GNU General Public License, version 2.0
# License URL  : https://github.com/RickRomig/scripts/blob/main/LICENSE
###############################################################################
# This program is free software; you can redistribute it and/or modify it under
# the terms of the GNU General Public License as published by the Free Software
# Foundation; either version 2 of the License, or (at your option) any later
# version.
#
# This program is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
# FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
###############################################################################

get_init() {
	local init_sys
	if [[ -f /sbin/openrc ]]; then
		printf "OpenRC\n"
	else
		init_sys=$(< /proc/1/comm)
		case "$init_sys" in
			init ) printf "SysV\n" ;;
			runit ) printf "Runit\n" ;;
			systemd ) printf "SystemD\n" ;;
			* ) printf "Undetermined\n"
		esac
	fi
	return 0
}

main() {
	local -r script="${0##*/}"
	local -r version="3.1.26361"
	printf "Init System: %s\n" "$(get_init)"
	printf "(%s %s)\n" "$script" "$version"
	exit
}

main "$@"
