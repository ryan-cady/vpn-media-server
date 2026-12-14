# VPN Media Server with Multiple Streaming Options

![Docker](https://img.shields.io/badge/docker-%230db7ed.svg?style=for-the-badge&logo=docker&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Plex](https://img.shields.io/badge/plex-%23E5A00D.svg?style=for-the-badge&logo=plex&logoColor=white)

A **complete, customizable, VPN-protected media automation server** with your choice of Plex, Emby, Jellyfin, or Channels DVR for streaming, plus **kill switch protection** to prevent IP leaks. Routes all torrent traffic through your VPN provider while keeping media streaming fast and direct.

## ✨ What Makes This Special

- 🎯 **Interactive Installer**: Choose exactly what you want to install
- 🔒 **VPN Kill Switch**: Prevents IP leaks if VPN disconnects
- 📺 **Multiple Media Servers**: Plex, Emby, Jellyfin, AND/OR Channels DVR
- 🌐 **Multi-VPN Support**: Works with 7+ VPN providers
- 🎬 **Complete Automation**: Movies, TV, music, books all automated
- ⚡ **Optimized Performance**: Media streaming bypasses VPN for speed
- 🛠️ **Modular Design**: Install only what you need

## 🚀 Quick Start

### One Command Installation

```bash
git clone https://github.com/ryan-cady/vpn-media-server.git
cd vpn-media-server
chmod +x install.sh && ./install.sh
```

The installer will guide you through selecting:
- Which media server(s) to install
- Which optional services you want
- Your VPN provider
- Network configuration

**Installation time: 10-15 minutes**

---

## 📦 Services Available

### Core Services (Always Installed)

| Service | Port | Purpose | VPN Routed |
|---------|------|---------|------------|
| **Gluetun VPN** | - | VPN client with kill switch | - |
| **qBittorrent** | 8080 | Torrent download client | ✅ Yes |
| **Radarr** | 7878 | Movie management & automation | ✅ Yes |
| **Sonarr** | 8989 | TV show management & automation | ✅ Yes |
| **Lidarr** | 8686 | Music management & automation | ✅ Yes |
| **Prowlarr** | 9696 | Modern indexer manager | ✅ Yes |
| **Jackett** | 9117 | Alternative indexer proxy | ✅ Yes |

### Media Servers (Choose During Install)

| Service | Port | Purpose | VPN Routed | Best For |
|---------|------|---------|------------|----------|
| **Plex** | 32400 | Media streaming server | ❌ No | Easiest setup, best apps |
| **Emby** | 8096 | Alternative media server | ❌ No | More privacy, customizable |
| **Jellyfin** | 8096 | Open-source media server | ❌ No | 100% free, no tracking |
| **Channels DVR** | 8089 | Live TV & DVR | ❌ No | TV tuners, live TV |

### Optional Services (Choose During Install)

| Service | Port | Purpose | VPN Routed |
|---------|------|---------|------------|
| **Readarr** | 8787 | Book/audiobook management | ✅ Yes |
| **Bazarr** | 6767 | Automatic subtitle downloads | ✅ Yes |
| **FlareSolverr** | 8191 | Cloudflare bypass for indexers | ✅ Yes |
| **Tautulli** | 8181 | Plex monitoring & statistics | ❌ No |
| **Seerr** | 5055 | Plex/Jellyfin request management | ❌ No |
| **Tunarr** | 8000 | Custom live TV channels from your Plex/Jellyfin/Emby libraries | ❌ No |
| **Channels Manager** | 8090 | Bulk channel management for Channels DVR | ❌ No |
| **Dispatcharr** *or* **Threadfin** | 9191 / 34400 | IPTV manager & M3U/EPG source for Channels DVR (pick one) | ✅ Yes |

**Note:** The IPTV manager (Dispatcharr or Threadfin) runs through the VPN so your IPTV provider sees the VPN IP, not your home IP. Other media servers and companion tools run outside VPN for optimal streaming performance and device discovery.

---

## 🌐 Supported VPN Providers

The installer supports these VPN providers with guided setup:

| Provider | Auth Type | Tested |
|----------|-----------|--------|
| **Private Internet Access (PIA)** | Username/Password | ⭐⭐⭐ |
| **NordVPN** | Access Token | ⭐⭐⭐ |
| **ExpressVPN** | Username/Password | ⭐⭐ |
| **Surfshark** | Username/Password | ⭐⭐ |
| **Mullvad** | WireGuard Config | ⭐⭐ |
| **ProtonVPN** | OpenVPN Credentials | ⭐⭐ |
| **Custom** | Various | - |

Don't see yours? Gluetun supports **50+ VPN providers** - select "Custom" during installation.

---

## 🔒 Security Features

- ✅ **VPN Protection**: All torrent traffic through your chosen VPN
- ✅ **Kill Switch**: Automatic traffic blocking if VPN fails
- ✅ **No IP Leaks**: Architecture prevents bypass
- ✅ **Tested Security**: Includes kill switch test script
- ✅ **Split Tunneling**: Media servers accessible without VPN for fast streaming
- ✅ **Local Network Access**: Services only accessible on your network
- ✅ **Container Isolation**: Each service in its own Docker container

---

## 📊 System Architecture

```
                    Users / Mobile Devices / Smart TVs
                                │
                                │ (Local Network)
                                ▼
                    ┌───────────────────────┐
                    │   Your Docker Server  │
                    └───────────────────────┘
                                │
                ┌───────────────┴───────────────┐
                │                               │
                ▼                               ▼
    [Media Servers: Direct]         [Gluetun VPN Container]
    - Plex/Emby/Jellyfin                      │
    - Channels DVR                    ┌───────┴───────┐
    - Tautulli                        │               │
    - Seerr                    Kill Switch    All Torrent
    - Tunarr
    - Channels Manager
                                      │          Services
                                 [VPN Tunnel]      │
                                      │            │
                                  Internet    - qBittorrent
                                             - Radarr
                                             - Sonarr
                                             - Lidarr
                                             - Readarr
                                             - Bazarr
                                             - Dispatcharr/Threadfin
                                             - Prowlarr
                                             - Jackett
                                             - FlareSolverr

```

**Key Points:**
- All torrenting services share the VPN connection
- If VPN fails, kill switch blocks ALL torrent traffic
- Media servers run outside VPN for best streaming performance
- All services access the same media folders

---

## 🎬 Media Server Comparison

### Which Media Server Should You Choose?

| Feature | Plex | Emby | Jellyfin | Channels DVR |
|---------|------|------|----------|--------------|
| **Setup Difficulty** | ⭐⭐⭐⭐⭐ Easiest | ⭐⭐⭐⭐ Easy | ⭐⭐⭐ Moderate | ⭐⭐⭐⭐ Easy |
| **Mobile Apps** | ⭐⭐⭐⭐⭐ Excellent | ⭐⭐⭐⭐ Good | ⭐⭐⭐ Good | ⭐⭐⭐ Good |
| **Smart TV Support** | ⭐⭐⭐⭐⭐ Best | ⭐⭐⭐⭐ Great | ⭐⭐⭐ Good | ⭐⭐⭐ Good |
| **Privacy** | ⭐⭐ Requires account | ⭐⭐⭐⭐ Better | ⭐⭐⭐⭐⭐ Best | ⭐⭐⭐ Good |
| **Cost** | Free + $5/mo | Free + $54/yr | 100% Free | Paid only |
| **Transcoding** | ⭐⭐⭐⭐⭐ Excellent | ⭐⭐⭐⭐⭐ Excellent | ⭐⭐⭐⭐ Very Good | ⭐⭐⭐ Good |
| **Live TV/DVR** | Plex Pass | Premiere | Built-in | ⭐⭐⭐⭐⭐ Best |
| **Community** | ⭐⭐⭐⭐⭐ Largest | ⭐⭐⭐ Growing | ⭐⭐⭐⭐ Active | ⭐⭐⭐ Niche |
| **Content Discovery** | ⭐⭐⭐⭐⭐ Best | ⭐⭐⭐⭐ Good | ⭐⭐⭐ Basic | ⭐⭐ Limited |
| **Customization** | ⭐⭐⭐ Limited | ⭐⭐⭐⭐ Good | ⭐⭐⭐⭐⭐ Extensive | ⭐⭐ Limited |

### Recommendations:

- **Choose Plex if**: You want the easiest setup and best mobile/TV apps
- **Choose Emby if**: You want more privacy and customization than Plex
- **Choose Jellyfin if**: You want 100% free and open source
- **Choose Channels DVR if**: You primarily watch live TV and recordings
- **Install Multiple**: They're lightweight and all use the same media files!

---

## ⚡ Installation Guide

### Prerequisites

- Linux server (Ubuntu 20.04+ or Debian 10+ recommended)
- Sudo/root access
- VPN subscription (any supported provider)
- **Hardware Requirements:**
  - CPU: 2+ cores recommended
  - RAM: 4GB minimum, 8GB+ recommended for multiple media servers
  - Storage: 100GB+ (more for large media libraries)
  - (Optional) GPU for hardware transcoding

### Method 1: Interactive Installer (Recommended)

```bash
git clone https://github.com/ryan-cady/vpn-media-server.git
cd vpn-media-server
chmod +x install.sh
./install.sh
```

The installer will:
1. Install Docker if needed
2. Ask which media servers to install
3. Ask which optional services to install
4. Guide you through VPN provider selection
5. Configure network settings
6. Create all necessary directories
7. Start all selected services
8. Verify VPN connection

### Method 2: Manual Installation

```bash
# Create directory
mkdir ~/vpn-media-server && cd ~/vpn-media-server

# Copy docker-compose-full.yml
cp docker-compose-full.yml docker-compose.yml

# Remove unwanted services from docker-compose.yml
nano docker-compose.yml

# Create .env file
nano .env
# Add your VPN credentials and settings

# Create directories
mkdir -p {gluetun,qbittorrent,radarr,sonarr,lidarr,prowlarr,jackett}/config
mkdir -p downloads media/{movies,tv,music}

# Start services
docker compose up -d
```

---

## 🛡️ Security Testing

After installation, **test the kill switch**:

```bash
cd ~/vpn-media-server
./test-killswitch.sh
```

**Expected output:**
```
✔✔✔ KILL SWITCH IS WORKING! ✔✔✔
```

This confirms:
- VPN is connected
- Traffic is routed through VPN
- No leaks occur when VPN disconnects

**Run this test monthly** to ensure ongoing protection.

---

## 🎯 Post-Installation Setup

### 1. Secure qBittorrent

```
1. Go to http://YOUR_IP:8080
2. Login: admin / adminadmin
3. Tools → Options → Web UI → Authentication
4. Change password immediately!
5. Set download paths:
   - Default Save Path: /downloads/complete
   - Keep incomplete torrents in: /downloads/incomplete
```

### 2. Set Up Your Media Server(s)

#### Plex
```
1. Go to http://YOUR_IP:32400/web
2. Sign in with Plex account (or create one)
3. Claim your server (use token from plex.tv/claim if provided)
4. Add libraries:
   - Movies: /movies
   - TV Shows: /tv
   - Music: /music
5. Settings → Server → Transcoder → Configure hardware transcoding (if available)
```

#### Emby
```
1. Go to http://YOUR_IP:8096
2. Complete initial setup wizard
3. Create admin account
4. Add libraries:
   - Movies: /data/movies
   - TV Shows: /data/tvshows
   - Music: /data/music
5. Dashboard → Playback → Configure transcoding
```

#### Jellyfin
```
1. Go to http://YOUR_IP:8096
2. Complete initial setup wizard
3. Create admin account
4. Add libraries:
   - Movies: /data/movies
   - TV Shows: /data/tvshows
   - Music: /data/music
5. Dashboard → Playback → Configure transcoding and hardware acceleration
```

#### Channels DVR
```
1. Go to http://YOUR_IP:8089
2. Complete setup wizard
3. Add TV sources (HDHomeRun, cable boxes, etc.)
4. Configure recording settings
5. DVR recordings will be saved to /shares/DVR
```

### 3. Configure Prowlarr (Indexer Manager)

```
1. Go to http://YOUR_IP:9696
2. Complete initial setup
3. Add indexers:
   - Click "Add Indexer"
   - Search for popular indexers (1337x, RARBG, etc.)
   - Add your preferred indexers
4. Settings → Apps:
   - Add Radarr (http://gluetun:7878)
   - Add Sonarr (http://gluetun:8989)
   - Add Lidarr (http://gluetun:8686)
   - Add Readarr (http://gluetun:8787) if installed
5. Sync indexers to all apps
```

### 4. Connect *arr Apps to qBittorrent

In each *arr app (Radarr, Sonarr, Lidarr, Readarr):

```
1. Settings → Download Clients
2. Add → qBittorrent
3. Configure:
   - Name: qBittorrent
   - Host: gluetun (NOT localhost!)
   - Port: 8080
   - Username: admin
   - Password: [your new password]
4. Test and Save
```

### 5. Configure Media Paths

In each *arr app:

```
Settings → Media Management → Root Folders:
- Radarr: /movies
- Sonarr: /tv
- Lidarr: /music
- Readarr: /books
```

### 6. Optional: Set Up Request Management

#### Seerr (for Plex/Jellyfin)
```
1. Go to http://YOUR_IP:5055
2. Sign in with your Plex or Jellyfin account
3. Connect to your media server
4. Add Radarr and Sonarr
5. Configure request rules
```

### 7. Optional: Set Up Tunarr (Custom Live TV Channels)

Tunarr turns your Plex, Jellyfin, or Emby libraries into 24/7 live TV channels with a full program guide. It runs outside the VPN because it only talks to your local media servers.

```
1. Go to http://YOUR_IP:8000
2. Settings → Media Sources → add your Plex/Jellyfin/Emby server
   (use http://YOUR_IP:32400 for Plex, http://YOUR_IP:8096 for Jellyfin/Emby)
3. Channels → create a channel and add movies/shows to its lineup
4. Watch the channels in a client:
   - Plex: Live TV & DVR → Set up → it appears as an HDHomeRun tuner
     (or enter YOUR_IP:8000 manually)
   - Jellyfin/Emby: add an HDHomeRun tuner, or an M3U tuner with
     http://YOUR_IP:8000/api/channels/m3u and guide http://YOUR_IP:8000/api/xmltv
   - Channels DVR: Settings → Sources → Add Source → Custom Channels
     - Source URL: http://YOUR_IP:8000/api/channels/m3u
     - XMLTV Guide Data: http://YOUR_IP:8000/api/xmltv
```

For hardware transcoding, add `devices: [/dev/dri:/dev/dri]` (Intel/AMD) or the Nvidia runtime to the service. See the [Tunarr docs](https://tunarr.com/getting-started/run/).

**Manual setup** (if not installed via the installer):

```yaml
# Add to docker-compose.yml:
tunarr:
  image: chrisbenincasa/tunarr:latest
  container_name: tunarr
  environment:
    - PUID=1000
    - PGID=1000
    - TZ=America/New_York
  volumes:
    - ./tunarr/config:/config/tunarr
  ports:
    - "8000:8000"
  restart: unless-stopped
```

### 8. Optional: Set Up Channels Manager (for Channels DVR)

Channels Manager provides a web UI to bulk-manage channel visibility and favorites across all your Channels DVR sources.

```
1. Go to http://YOUR_IP:8090
2. The app will automatically connect to your Channels DVR server
   (configured via CHANNELS_DVR_HOST in .env)
3. Select a source from the dropdown
4. Use bulk actions to favorite, hide, or show channels
```

**Manual setup** (if not installed via the installer):

```yaml
# Add to docker-compose.yml:
channels-manager:
  build: https://github.com/ryan-cady/channels-manager.git
  container_name: channels-manager
  environment:
    - CHANNELS_DVR_HOST=YOUR_SERVER_IP:8089
  ports:
    - "8090:80"
  restart: unless-stopped
```

### 9. Optional: Set Up an IPTV Manager (Dispatcharr or Threadfin)

If you chose Channels DVR, the installer lets you pick **one** IPTV manager. Both run through the VPN and feed Channels DVR the same way: an M3U playlist URL plus an XMLTV guide URL.

| | Dispatcharr | Threadfin |
|---|---|---|
| Best for | Many sources, auto EPG matching, stream failover, multi-user | Simple setup, low resource use |
| Inputs | M3U, Xtream Codes, XMLTV, Schedules Direct | M3U, XMLTV |
| Extras | DVR, VOD, transcoding profiles, live stats, plugins | Channel mapping, buffering (FFmpeg/VLC) |
| Web UI | http://YOUR_IP:9191 | http://YOUR_IP:34400/web |

#### Dispatcharr

Dispatcharr manages IPTV playlists (M3U / Xtream Codes) and EPG guide data, then serves them to Channels DVR as a custom channel source. It runs through the VPN, so streams come from the VPN IP.

```
1. Go to http://YOUR_IP:9191 and create the admin account
2. M3U & EPG Manager → add your IPTV playlist(s) and EPG source(s)
3. Channels → add the streams you want and match them to EPG data
4. Copy the M3U and EPG (XMLTV) URLs Dispatcharr shows for your channels
5. In Channels DVR (http://YOUR_IP:8089):
   Settings → Sources → Add Source → Custom Channels
   - Stream Format: MPEG-TS
   - Source URL: Dispatcharr's M3U URL (use http://YOUR_IP:9191/...)
   - XMLTV Guide Data: Dispatcharr's EPG URL
```

Dispatcharr can also act as an HDHomeRun tuner for Plex, Emby, or Jellyfin.

**Manual setup** (if not installed via the installer):

```yaml
# Add "- 9191:9191" under gluetun's ports, then add:
dispatcharr:
  image: ghcr.io/dispatcharr/dispatcharr:latest
  container_name: dispatcharr
  network_mode: "service:gluetun"
  environment:
    - DISPATCHARR_ENV=aio
    - REDIS_HOST=localhost
    - CELERY_BROKER_URL=redis://localhost:6379/0
  volumes:
    - ./dispatcharr/data:/data
  depends_on:
    - gluetun
  restart: unless-stopped
```

#### Threadfin

Threadfin is a lightweight M3U/EPG proxy (a fork of xTeVe).

```
1. Go to http://YOUR_IP:34400/web and run the setup wizard
2. Add your M3U playlist(s) and XMLTV guide source(s)
3. Mapping → enable the channels you want and assign guide data
4. In Channels DVR (http://YOUR_IP:8089):
   Settings → Sources → Add Source → Custom Channels
   - Stream Format: MPEG-TS
   - Source URL: http://YOUR_IP:34400/m3u/threadfin.m3u
   - XMLTV Guide Data: http://YOUR_IP:34400/xmltv/threadfin.xml
```

**Manual setup** (if not installed via the installer):

```yaml
# Add "- 34400:34400" under gluetun's ports, then add:
threadfin:
  image: fyb3roptik/threadfin:latest
  container_name: threadfin
  network_mode: "service:gluetun"
  environment:
    - PUID=1000
    - PGID=1000
  volumes:
    - ./threadfin/config:/home/threadfin/conf
    - ./threadfin/temp:/tmp/threadfin:rw
  depends_on:
    - gluetun
  restart: unless-stopped
```

---

## 🔄 Daily Usage

### Adding Content

**Method 1: Direct in *arr Apps**
```
1. Go to Radarr/Sonarr
2. Click "Add Movie" or "Add Series"
3. Search for title
4. Select quality profile
5. Click "Add"
6. Wait for automatic download
7. Watch in your media server when complete
```

**Method 2: Through Request System**
```
1. Users go to Seerr
2. Search for movie/show
3. Click "Request"
4. Automatically added to Radarr/Sonarr
5. Downloads and appears in media server
```

### Monitoring

```bash
# View all containers
docker ps

# View logs for all services
docker compose logs -f

# View specific service logs
docker logs gluetun
docker logs radarr
docker logs plex

# Check VPN IP
docker exec gluetun wget -qO- ifconfig.me

# Check VPN status
docker logs gluetun | tail -20
```

---

## 🔧 Maintenance

### Updates

```bash
cd ~/vpn-media-server

# Pull latest images
docker compose pull

# Restart with updates
docker compose up -d

# View logs to check for issues
docker compose logs -f
```

**Recommendation**: Update monthly

### Backups

**What to backup:**
```
~/vpn-media-server/
├── .env                    # VPN credentials and settings
├── docker-compose.yml      # Service configuration
├── */config/              # All service configurations
└── media/                 # Your media files (large!)
```

**Backup script:**
```bash
#!/bin/bash
DATE=$(date +%Y%m%d)
tar -czf ~/backup-vpn-media-$DATE.tar.gz \
  ~/vpn-media-server/.env \
  ~/vpn-media-server/docker-compose.yml \
  ~/vpn-media-server/*/config/

# Optional: backup media (very large!)
# rsync -av ~/vpn-media-server/media/ /backup/media/
```

### Troubleshooting

#### VPN Won't Connect
```bash
# Check credentials
cat .env | grep VPN

# Check gluetun logs
docker logs gluetun -f

# Try different region
nano .env  # Change VPN_SERVER_REGION
docker compose up -d
```

#### Automatic Region Failover
Failover is **off by default**. To turn it on, set `VPN_FALLBACK_REGIONS` in `.env` to a
comma-separated list of regions, then run `docker compose up -d`.

> ⚠️ **The kill switch has not been verified during a region switch.** Gluetun restarts
> during the switch, and traffic could leak outside the VPN. Don't rely on failover for
> leak protection until this has been tested.

When it's on, if the primary region (`VPN_SERVER_REGION`) doesn't give a healthy tunnel within
`VPN_FAILOVER_TIMEOUT` seconds (default 120), gluetun switches to the next region in
`VPN_FALLBACK_REGIONS`, in order, and wraps back to the primary after the last one.
The switch happens inside the gluetun container, so the services routed through the VPN
don't need to be recreated. To turn failover off, set `VPN_FALLBACK_REGIONS=` (empty) and
run `docker compose up -d`.

```bash
# See which region is in use and any failovers
docker logs gluetun 2>&1 | grep failover
```

Once it's on a fallback region it stays there. Run `docker compose restart gluetun` to try the primary again.

#### Can't Access Services
```bash
# Check containers running
docker ps

# Get server IP
hostname -I

# Check firewall
sudo ufw status
sudo ufw allow 8080  # Example for qBittorrent
```

#### Downloads Not Starting
```bash
# Check qBittorrent
docker logs qbittorrent

# Check *arr apps can reach qBittorrent
# In *arr app → Settings → Download Clients → Test

# Verify host is set to "gluetun" not "localhost"
```

#### Media Server Not Finding Files
```bash
# Check permissions
ls -la ~/vpn-media-server/media/

# Fix permissions
cd ~/vpn-media-server
chmod -R 755 media/
chown -R $USER:$USER media/

# Scan libraries in media server
```

---

## 📋 Configuration Reference

### Environment Variables (.env)

```bash
# VPN Configuration
VPN_SERVICE_PROVIDER=private internet access
VPN_TYPE=openvpn
VPN_USERNAME=your_username
VPN_PASSWORD=your_password
VPN_SERVER_REGION=US New York
VPN_FALLBACK_REGIONS=     # off by default; see Automatic Region Failover
VPN_FAILOVER_TIMEOUT=120  # seconds before trying next region

# Network
LOCAL_NETWORK=192.168.1.0/24

# User/Group IDs
PUID=1000
PGID=1000

# Timezone
TZ=America/New_York

# Plex (optional)
PLEX_CLAIM=claim-xxxxx

# Ports (customizable)
QBITTORRENT_PORT=8080
RADARR_PORT=7878
SONARR_PORT=8989
# ... etc
```

### Port Forwarding (Optional)

For better torrent performance:

```bash
# In .env, add:
VPN_PORT_FORWARDING=on
```

Then configure the forwarded port in qBittorrent.

### Hardware Transcoding

For Plex/Emby/Jellyfin with GPU:

```yaml
# Add to media server service in docker-compose.yml:
devices:
  - /dev/dri:/dev/dri  # Intel/AMD GPU
# or
  - /dev/nvidia0:/dev/nvidia0  # NVIDIA GPU (requires nvidia-docker)
```

---

## 🏷️ Versioning

The current version is in [VERSION](VERSION), and the installer shows it when it starts.
Versions use `MAJOR.MINOR.PATCH`: breaking changes, new features, and fixes.

To release a version:
1. Update `VERSION`, then commit and push the change.
2. From that commit, create and push a matching tag:

```bash
version="v$(cat VERSION)"
git tag -a "$version" -m "$version"
git push origin "$version"
```

## 🤝 Contributing

This is a personal project, but feel free to:
- Fork for your own use
- Submit issues for bugs
- Suggest improvements
- Share your configurations

---

## ⚠️ Important Legal & Security Notes

### Legal
- This tool is for **legal content only**
- Respect copyright laws in your jurisdiction
- VPN use may be restricted in some countries
- You are responsible for your content usage
- VPN subscription required

### Security
- **Never commit `.env` file** to Git (contains passwords!)
- **Change ALL default passwords** immediately
- **Test kill switch regularly** (monthly recommended)
- **Keep containers updated** (monthly recommended)
- **Use strong passwords** on all services
- **Limit network access** (firewall, VPN, etc.)

### Privacy
- All torrent traffic goes through VPN
- Your real IP is never exposed to torrent peers
- Kill switch prevents accidental leaks
- Media streaming is NOT through VPN (by design for performance)
- Consider: Privacy modes in media servers

---

## 📖 Additional Documentation

- **[QUICK_INSTALL.md](QUICK_INSTALL.md)** - TL;DR installation guide
- **test-killswitch.sh** - VPN kill switch test script
- **docker-compose-full.yml** - Complete service reference

---

## 🙏 Credits

This project uses excellent open-source software:

- [Gluetun](https://github.com/qdm12/gluetun) - VPN client with kill switch
- [LinuxServer.io](https://www.linuxserver.io/) - Docker images
- [Plex](https://www.plex.tv/) - Media streaming server
- [Emby](https://emby.media/) - Media streaming server
- [Jellyfin](https://jellyfin.org/) - Open-source media server
- [Channels DVR](https://getchannels.com/) - Live TV & DVR
- [qBittorrent](https://www.qbittorrent.org/) - Torrent client
- [Radarr](https://radarr.video/) - Movie management
- [Sonarr](https://sonarr.tv/) - TV management
- [Lidarr](https://lidarr.audio/) - Music management
- [Readarr](https://readarr.com/) - Book management
- [Prowlarr](https://prowlarr.com/) - Indexer manager
- [Bazarr](https://www.bazarr.media/) - Subtitle management
- [Seerr](https://github.com/seerr-team/seerr) - Request management for Plex/Jellyfin
- [Tautulli](https://tautulli.com/) - Plex monitoring
- [Tunarr](https://tunarr.com/) - Custom live TV channels from your media libraries
- [Channels Manager](https://github.com/ryan-cady/channels-manager) - Bulk channel management for Channels DVR
- [Dispatcharr](https://github.com/Dispatcharr/Dispatcharr) - IPTV & stream management
- [Threadfin](https://github.com/Threadfin/Threadfin) - M3U/EPG proxy for IPTV

---

## 📞 Support

### Documentation
- Start with [QUICK_INSTALL.md](QUICK_INSTALL.md) for quickstart
- This README for comprehensive information
- Check service-specific documentation for detailed configs

### Common Issues
- Check `docker compose logs -f` for errors
- Test VPN: `docker exec gluetun wget -qO- ifconfig.me`
- Verify kill switch: `./test-killswitch.sh`
- Check network: `hostname -I` and `sudo ufw status`

### Still Stuck?
1. Check container logs: `docker logs [container-name]`
2. Verify credentials in `.env`
3. Ensure VPN subscription is active
4. Try different VPN region/server
5. Check available disk space: `df -h`
6. Verify ports aren't in use: `sudo netstat -tulpn`

---

## 🎉 Getting Started Checklist

- [ ] Clone repository
- [ ] Run `./install.sh`
- [ ] Choose media server(s)
- [ ] Choose optional services
- [ ] Select VPN provider
- [ ] Enter VPN credentials
- [ ] Wait for installation
- [ ] Test kill switch: `./test-killswitch.sh`
- [ ] Change qBittorrent password
- [ ] Set up media server libraries
- [ ] Configure Prowlarr indexers
- [ ] Connect *arr apps to qBittorrent
- [ ] Test by adding a movie/show
- [ ] Set up request management (optional)
- [ ] Configure transcoding (optional)
- [ ] Enjoy automated media!

---

**Ready to begin?** → [QUICK_INSTALL.md](QUICK_INSTALL.md)

---

Made with ❤️ for automated, secure, private media management

**Questions?** Check the [Wiki](../../wiki) | **Issues?** Open an [Issue](../../issues)
