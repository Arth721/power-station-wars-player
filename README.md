# Power Station Wars: the player kit

This is what a **joining laptop** needs to play Power Station Wars as player 2
or 3. The game itself runs on the host's board (an STM32 in Wokwi). The host's
station passes your keys to the board and sends you the match, which this
station draws in 3D.

## 1. Install (once)

- **Python 3.10 or newer** from [python.org](https://www.python.org/downloads/).
  On Windows, tick *Add python.exe to PATH*. The installer includes tkinter,
  which the window needs.
- Then, in this folder:

```
python -m pip install -r requirements.txt
```

`pyserial` is required. `numpy` is only for the music; without it the game is
silent. With [uv](https://docs.astral.sh/uv/) installed instead, skip this
step: `join.bat` uses `uv run`, which installs both by itself.

## 2. Join

The host first starts the board and its station (`simulate.bat` on the host
PC). Then, in this folder:

```
join.bat Bob                         Windows: finds the host on the network
join.bat Bob 192.168.0.106           ... or name the host's address
./join.sh Bob                        macOS / Linux
```

Or run the station directly:

```
python tools\station\station.py --join --name Bob
python tools\station\station.py --join 192.168.0.106:4100 --name Bob
```

- The host's station prints its addresses when it starts. Use the one on your
  network, or the Radmin VPN address if you play over Radmin.
- The first two laptops to connect are **player 2 (Beeline)** and
  **player 3 (Ucell)**. A fourth laptop only watches, and takes a player's
  place if one leaves.
- **Click the 3D picture** so your keys go to your drone.

## Playing

| Keys | |
|---|---|
| **W A S D** | fly |
| **← →** | turn |
| **↑ ↓** | tilt the gun |
| **Enter** | fire (hold) |
| **1-5**, **Q E** | altitude 6-30 m; one band down / up |
| **T** | dance |

In the console box: `name <you>`, `team yandex|beeline|ucell` (in the lobby),
`watch`, `who`, `help`. Only the host can `start`, `test` or `reset`.

## If it does not connect

- All PCs must be on the same network, or the same VPN.
- On the **host**, Windows asks once whether to let Python through the
  firewall. It must be **allowed on private networks**: TCP and UDP port 4100.
- If finding the host fails (guest or school Wi-Fi often block broadcasts),
  give its address: `join.bat Bob <host address>`.
- If you see `waiting for $YOU` or no drones, this copy may be older than the
  host's. Run `git pull` to update it.

## What is here

- `tools/station/`: the ground station from the SOC3050 course repository.
  - `station.py` is the window, the link and the `--join` client.
  - `views/l20_arena.py` draws the city, with `scene3d.py`.
  - `views/arena_music.py` plays the music.
  - The other views are the course's other lessons. The station picks a view
    by the frames it receives.
- `join.bat`, `join.sh`: the commands above.
- `requirements.txt` / `pyproject.toml`: pyserial, numpy.

Keep this folder in step with the host's `tools/station`: the frames change
between versions.
