# Soldier of Fortune II: Double Helix multiplayer dedicated server: your own SoF2MP.exe (Gold / 1.03) under Wine.
# No game files are included.
FROM debian:trixie-slim
LABEL org.opencontainers.image.title="Soldier of Fortune II dedicated server (Wine)" \
      org.opencontainers.image.source="https://github.com/danpowell88/sof2-server"
RUN dpkg --add-architecture i386 && apt-get update && \
    apt-get install -y --no-install-recommends wine wine32:i386 xvfb xauth tini && \
    rm -rf /var/lib/apt/lists/* && \
    useradd -r -u 10001 -m -d /sof2 -s /usr/sbin/nologin sof2
COPY entrypoint.sh server.cfg /opt/
RUN chmod 755 /opt/entrypoint.sh
ENV PORT=20100 \
    HOSTNAME="Soldier of Fortune II" \
    GAMETYPE=inf \
    START_MAP=mp_shop \
    MAXCLIENTS=20 \
    WINEDEBUG=-all \
    EXTRA_ARGS=""
# /sof2: home path (configs, logs) and the Wine prefix - persisted. /gamedata: read-only folder with SoF2MP.exe and base/.
VOLUME ["/sof2"]
USER sof2
EXPOSE 20100/udp
ENTRYPOINT ["/usr/bin/tini", "--", "/opt/entrypoint.sh"]
