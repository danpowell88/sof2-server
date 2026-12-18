# sof2-server

Docker image for a Soldier of Fortune II: Double Helix multiplayer server. It runs **your own** `SoF2MP.exe` (Gold / 1.03, e.g. from GOG) in dedicated mode under Wine with a virtual display (the Win32 dedicated server opens a console window). No game files are included.

Mount your game folder read-only at `/gamedata` (it needs `SoF2MP.exe`, its DLLs and `base/` with the pk3s). `/sof2` is the home path (configs, logs) and holds the Wine prefix.

- Runs as an unprivileged user and needs no capabilities.
- `base/server.cfg` is created only if missing: Infiltration with an 8-map rotation, PunkBuster off.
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
