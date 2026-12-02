# XFCE Browser Desktop for Railway

Ubuntu 22.04 + XFCE + TigerVNC + noVNC. Open the desktop in a browser at
`https://YOUR-RAILWAY-DOMAIN/vnc.html`. This is browser-based VNC, not Microsoft's
native RDP protocol.

## Railway deployment

1. Create a new GitHub repository and upload these files, keeping the paths unchanged.
2. In Railway, create a project and deploy the GitHub repository as a service.
3. In the service Variables tab, add:
   - `VNC_PASSWORD` = a strong, private password (at least 8 characters).
   - `PORT` = `6080`.
   - Optional: `VNC_GEOMETRY` = `1366x768` or `1600x900`.
   - Optional: `VNC_DEPTH` = `24`.
4. In Settings → Networking, generate a public domain and set the target port to `6080`
   if Railway asks for one.
5. Open `https://YOUR-RAILWAY-DOMAIN/vnc.html`, connect, and enter your VNC password.

Railway terminates HTTPS at its edge. The container listens on HTTP at port 6080.
Do not expose the internal VNC port 5901 publicly.

## Included

- Ubuntu 22.04 base
- XFCE desktop and common XFCE utilities
- TigerVNC with password authentication
- noVNC browser gateway on port 6080
- xterm, nano, vim, curl, wget, git, sudo
- Container health check

## Important security notes

- Never use an empty or shared password. Anyone who can reach the public URL can see
  the login page, so use a strong password and keep the domain private.
- Do not store personal files unless you attach a Railway Volume. Container filesystem
  data can be lost when a deployment is replaced.
- This is a single-user desktop container, not a full VM. Do not expect systemd,
  privileged Docker, nested virtualization, or kernel-level VM features.
- For persistent home files, attach a Railway Volume at `/root`.
- Browser availability depends on the Ubuntu package selected by the image build.
  If Firefox is unavailable in the image, install a browser package supported by the
  chosen Ubuntu base or add it to the Dockerfile.

## Local Docker test

```bash
docker build -t xfce-web-desktop .
docker run --rm -p 6080:6080 -e PORT=6080 -e VNC_PASSWORD='ChangeThisPassword123' xfce-web-desktop
```

Then open `http://localhost:6080/vnc.html`.

## Environment variables

| Variable | Default | Purpose |
|---|---:|---|
| `PORT` | `6080` | noVNC HTTP/WebSocket port |
| `VNC_PASSWORD` | required | VNC login password, minimum 8 characters |
| `VNC_GEOMETRY` | `1280x800` | Desktop resolution |
| `VNC_DEPTH` | `24` | Display color depth |
| `VNC_DISPLAY` | `:1` | VNC display |

## Repository layout

```text
.
├── Dockerfile
├── railway.toml
├── README.md
├── .dockerignore
└── scripts/
    └── start.sh
```
