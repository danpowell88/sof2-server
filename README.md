# sof2-server

Docker image for a Soldier of Fortune II: Double Helix multiplayer server. It runs **your own** `SoF2MP.exe` (Gold / 1.03, e.g. from GOG) in dedicated mode under Wine with a virtual display (the Win32 dedicated server opens a console window). No game files are included.

Mount your game folder read-only at `/gamedata` (it needs `SoF2MP.exe`, its DLLs and `base/` with the pk3s). `/sof2` is the home path (configs, logs) and holds the Wine prefix.

- Runs as an unprivileged user and needs no capabilities.
- `base/server.cfg` is created only if missing: Infiltration with a 10-map rotation, PunkBuster off.
- Maps only support some game types (each map's `.arena` file lists them). CTF maps: mp_air1, mp_col1, mp_col2, mp_hk2, mp_jor1, mp_kam2-5, mp_pra2, mp_shop2. Infiltration maps: mp_air1, mp_col1, mp_col2, mp_finca, mp_hk1, mp_hk2, mp_hos2, mp_jor1, mp_kam3-5, mp_pra2, mp_raven, mp_shop, mp_shop2.
- GitHub Actions builds `ghcr.io/danpowell88/sof2-server:latest` on every push and weekly.

```sh
docker run -d --name sof2 -p 20100:20100/udp \
  -v /path/to/SoF2:/gamedata:ro -v /path/to/sof2-data:/sof2 \
  --read-only --tmpfs /tmp --cap-drop=ALL --security-opt=no-new-privileges:true \
  -e HOSTNAME="My SoF2 server" ghcr.io/danpowell88/sof2-server:latest
```

| Variable | Default | Purpose |
|---|---|---|
| `PORT` | `20100` | UDP port |
| `HOSTNAME` | `Soldier of Fortune II` | Server name |
| `GAMETYPE` | `inf` | dm, tdm, elim, inf, ctf |
| `START_MAP` | `mp_shop` | First map |
| `MAXCLIENTS` | `20` | Player slots |
| `EXTRA_ARGS` | | Extra `+set`/`+exec` arguments |
