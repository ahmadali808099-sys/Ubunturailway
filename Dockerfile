FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive \
    TZ=Etc/UTC \
    PORT=6080 \
    VNC_DISPLAY=:1 \
    VNC_GEOMETRY=1280x800 \
    VNC_DEPTH=24

RUN apt-get update && apt-get install -y --no-install-recommends \
    xfce4 xfce4-goodies \
    tigervnc-standalone-server tigervnc-common \
    novnc websockify \
    dbus-x11 x11-xserver-utils xterm \
    curl wget git sudo nano vim \
    ca-certificates tzdata \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Firefox ESR is installed from Ubuntu's available packages where possible.
RUN apt-get update && (apt-get install -y --no-install-recommends firefox || true) \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

COPY scripts/start.sh /usr/local/bin/start-desktop
RUN chmod +x /usr/local/bin/start-desktop \
    && mkdir -p /root/.vnc

EXPOSE 6080
HEALTHCHECK --interval=30s --timeout=5s --start-period=90s --retries=3 \
  CMD curl -fsS "http://127.0.0.1:${PORT}/vnc.html" >/dev/null || exit 1

CMD ["/usr/local/bin/start-desktop"]
