# Power Station Wars: SOC3050 final project (lessons 19 and 20)

This repository holds the part of the SOC3050 ARM course this project needs:

- [`projects2026_arm/19_Final_Project`](projects2026_arm/19_Final_Project/): the
  final-project template.
- [`projects2026_arm/20_Drone_Shooting_Range`](projects2026_arm/20_Drone_Shooting_Range/):
  **Power Station Wars**, three players on three laptops, run by an STM32C031
  in Wokwi. Its README explains the game and the board.
- `projects2026_arm/_build`, `_lib`, `_startup`, `_targets`: the build engine,
  the shared libraries and the chip files both lessons use.
- `tools/arm-toolchain`, `tools/cmsis`: the compiler and the headers, included,
  so `build.bat` needs nothing installed.
- `tools/station`: the PC station that draws the game and joins it over the
  network.

Lessons 00-18 of the course are not included.

## Setup (once, on every laptop)

1. **Python 3.10+** from [python.org](https://www.python.org/downloads/). Tick
   *Add python.exe to PATH*.
2. In this folder:

   ```
   python -m pip install pyserial numpy
   ```

   With [uv](https://docs.astral.sh/uv/) instead, run `uv sync`.

## The host (the PC that runs the board in Wokwi)

Needs VS Code with the **Wokwi Simulator** extension and its licence.

```
cd projects2026_arm\20_Drone_Shooting_Range
simulate.bat Artur
```

1. In VS Code: F1 → **Wokwi: Select Config File** →
   `projects2026_arm/20_Drone_Shooting_Range/wokwi.toml`, then F1 →
   **Wokwi: Start Simulator**. Keep the Wokwi tab visible.
2. When Windows asks about Python and the firewall, **allow** it (private
   networks): the other laptops reach this PC on TCP and UDP port 4100.
3. When everyone is in, type `start` in the station's console box. Type
   `test` to play alone.

## Players 2 and 3 (the other two laptops)

```
cd projects2026_arm\20_Drone_Shooting_Range
join.bat Bob                         finds the host on the network
join.bat Bob 192.168.0.106           ... or name the host's address
```

Or, from this folder: `python tools\station\station.py --join --name Bob`.

The host's station prints its addresses when it starts. Click the 3D picture
so your keys fly your drone: **W A S D** fly, **arrows** aim, **Enter** fire,
**1-5 / Q E** altitude, **T** dance.

All laptops must be on the same network (or the same VPN, such as Radmin), and
on the same version of this repository: run `git pull` before playing.
