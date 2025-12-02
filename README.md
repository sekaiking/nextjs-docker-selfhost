# The Ultimate Next.js Self-Hosting Guide (Save $100s/mo) 🚀

> **Stop overpaying for Vercel.** Host your Next.js app on any $5 VPS with automatic SSL, custom domains, and full control.

This repository provides a **production-grade** blueprint for self-hosting Next.js using **Docker** and **Caddy**. It leverages Next.js's **Standalone Output** mode to create ultra-lightweight images (<100MB) that run perfectly on cheap hardware.

## ⚡ Why Self-Host?

| Feature | Vercel Pro ($20/mo/user) | Self-Hosted ($5/mo total) |
| :--- | :--- | :--- |
| **Bandwidth** | 1TB (Expensive overages) | Unlimited (usually) |
| **Server Logs** | Limited retention | **Unlimited** (Log rotation included) |
| **Cold Starts** | Yes (Serverless) | **No** (Always on) |
| **Control** | Locked in | **100% Control** |

---

## 🏗️ The Stack (Production Ready)

We don't just run `npm start`. This setup includes:

*   **Next.js Standalone**: Tiny Docker images.
*   **Caddy**: Automatic HTTPS (Let's Encrypt), HTTP/3, and compression.
*   **Log Rotation**: Prevents Docker from eating your disk space.
*   **Health Checks**: Ensures zero downtime during restarts.
*   **Security Headers**: A+ SSL Labs score out of the box.

---

## 🛠️ Step-by-Step Deployment Guide

### 1. Prerequisites
*   A VPS (Hetzner, DigitalOcean, etc.) with Docker installed.
*   A domain name pointing to your VPS IP.

### 2. Prepare Your App
Open `next.config.js` and enable standalone mode:
```javascript
module.exports = {
  output: "standalone",
}
```

### 3. Clone & Configure
On your server:
```bash
git clone https://github.com/your-username/your-repo.git my-app
cd my-app
```

Edit `Caddyfile` with your domain:
```caddyfile
your-domain.com {
    reverse_proxy web:3000
    ...
}
```

### 4. Deploy 🚀
We included a `Makefile` to make this easy:

```bash
make deploy
```

That's it. Your app is live with SSL.

---

## ⚠️ The "Hidden" Costs of Self-Hosting

While this setup is powerful, maintaining it manually can be a pain:

1.  **Downtime**: `docker compose up` causes ~10s of downtime.
2.  **Complexity**: You have to manage SSH keys, secrets, and updates manually.
3.  **No Previews**: You lose Vercel's "Preview URL" feature.
4.  **Builds**: Building Docker on a $5 VPS often crashes it (OOM).

**You can solve all of this with one tool.**

---

## 🚀 The Solution: [Exodus CLI](https://exodusdeploy.com)

**Exodus** gives you the **Vercel experience on your own VPS**.

It automates this entire stack but adds the missing pieces:

*   ✅ **Zero-Downtime Deployments**: Blue/Green strategy (no 502 errors).
*   ✅ **Remote Builds**: Builds on your laptop, pushes only the artifact (saves server CPU).
*   ✅ **Instant Rollbacks**: Did you break prod? `exodus rollback` fixes it in seconds.
*   ✅ **Preview URLs**: Automatic subdomains for every branch.
*   ✅ **Secrets Sync**: Manage `.env` files securely from your terminal.

**Stop fighting Docker. Start shipping.**

### Try Exodus Soon!
<!-- ```bash
# Install
curl -sL https://exodusdeploy.com/install | bash

# Deploy
exodus deploy
``` -->

[**👉 Get Started with Exodus**](https://exodusdeploy.com)

---

## 📂 File Reference

### `docker-compose.yml`
Includes **Healthchecks** and **Log Rotation** to keep your server healthy.

### `Caddyfile`
Includes **Security Headers** (HSTS, X-Frame-Options) and **Gzip/Zstd Compression**.

### `Makefile`
*   `make deploy`: Rebuild and restart.
*   `make logs`: View server logs.
*   `make ssh`: Shell into your container.
