# Sunny Side — Cappadocia Tour Operator

Static HTML / Tailwind site. No build step.

## Pages
- `index.html` — Home
- `day-trip.html` · `private-tour.html` · `overnight-tour.html` · `tours.html` — Tour listings
- `tour-detail.html` — Tour detail
- `about.html` · `contact.html` · `b2b-login.html`
- `privacy.html` · `terms.html`
- `404.html` — Not found

## Local preview

```bash
python3 -m http.server 8080
# open http://localhost:8080
```

---

## Deploying to a VPS

You have three paths. Pick one.

### Option A — Plain nginx (recommended for simple VPS)

1. **On the server:** install nginx if not present.
   ```bash
   sudo apt update && sudo apt install -y nginx rsync
   sudo mkdir -p /var/www/sunnyside
   sudo chown -R $USER:$USER /var/www/sunnyside
   ```
2. **Copy nginx config:**
   ```bash
   sudo cp nginx.conf /etc/nginx/sites-available/sunnyside.conf
   sudo ln -s /etc/nginx/sites-available/sunnyside.conf /etc/nginx/sites-enabled/
   sudo rm -f /etc/nginx/sites-enabled/default
   ```
   Edit `server_name` inside `nginx.conf` to your domain.
3. **From your laptop:** edit `deploy.sh` (USER, HOST, REMOTE_DIR), then:
   ```bash
   chmod +x deploy.sh
   ./deploy.sh
   ```
4. **Add HTTPS** with certbot:
   ```bash
   sudo apt install -y certbot python3-certbot-nginx
   sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com
   ```

### Option B — Docker

```bash
# On the VPS, in the project directory:
docker compose up -d --build
```

The site will be on port 80. Put Caddy or Traefik in front for automatic HTTPS, or terminate TLS at nginx in front of the container.

### Option C — Just `rsync` and serve with anything

The site is plain HTML — any static server works (Caddy, Apache, lighttpd, even `python3 -m http.server`).

---

## Project notes

- **Tailwind via CDN** — no build pipeline. To switch to a compiled Tailwind setup later, convert each page's inline `tailwind.config` into a single `tailwind.config.js` and run the CLI.
- **Internal links use `.html`** — clean URLs work too because the nginx config tries `$uri.html` and redirects `.html` requests to the bare path.
- **Images** are loaded from Unsplash with a fallback handler in each page; if a photo ID drifts, broken images auto-swap to a known-working Cappadocia photo.
