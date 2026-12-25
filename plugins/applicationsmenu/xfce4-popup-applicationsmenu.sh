#!/sw/bash/bin/sh
#
# Copyright (C) 2010 Nick Schermer <nick@xfce.org>
#
# This library is free software; you can redistribute it and/or modify it
# under the terms of the GNU General Public License as published by the Free
# Software Foundation; either version 2 of the License, or (at your option)
# any later version.
#
# This library is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
# FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License for
# more details.
#
# You should have received a copy of the GNU Lesser General Public
# License along with this library; if not, write to the Free Software
# Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA
#

export TEXTDOMAIN="xfce4-panel"
export TEXTDOMAINDIR="@localedir@"

ATPOINTER="false"

case "$1" in
  -h|--help)
    echo $"Usage:"
    echo "  $(basename $0) ["$"OPTION""...]"
    echo
    echo $"Options:"
    echo "  -p, --pointer   "$"Popup menu at current mouse position"
    echo "  -h, --help      "$"Show help options"
    echo "  -V, --version   "$"Print version information and exit"
    exit 0
    ;;
  -V|--version)
    exec @bindir@/xfce4-panel -V "$(basename $0)"
    exit 0
    ;;
  -p|--pointer)
    ATPOINTER="true"
    ;;
esac

# try to open panel menu, if this fails try xfdesktop
@bindir@/xfce4-panel --plugin-event=applicationsmenu:popup:bool:$ATPOINTER || xfdesktop --menu

# vim:set ts=2 sw=2 et ai:
