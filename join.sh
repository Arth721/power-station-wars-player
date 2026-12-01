#!/bin/sh
# Power Station Wars - join the host's game as player 2 or 3 (macOS / Linux)
#
#     ./join.sh Bob                   find the host on the network
#     ./join.sh Bob 192.168.0.106     ... or name the host's address
#
# Needs Python 3 with tkinter and pyserial:  python3 -m pip install -r requirements.txt
cd "$(dirname "$0")" || exit 1
NAME="${1:-Player}"
if command -v uv >/dev/null 2>&1; then
    RUN="uv run"
else
    RUN="python3"
fi
if [ -n "$2" ]; then
    exec $RUN tools/station/station.py --join "$2" --name "$NAME"
else
    exec $RUN tools/station/station.py --join --name "$NAME"
fi
