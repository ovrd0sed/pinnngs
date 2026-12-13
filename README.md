# /OVRDOSE Pinger v2 — setup guide

There are two parts:
- **The app** is this folder. You build it into an installer, and friends install it once. After that it updates itself.
- **The login server** lives inside your bot dashboard (`OVRDOSE-Bot_1\ovrdose`). It's already added there. It handles keys, Discord login, bans and staff.

Setup takes about 20 minutes, one time only.

---

## 1. Discord Developer Portal (2 min)
1. Open https://discord.com/developers/applications and pick your OVRDOSE bot app.
2. Go to **OAuth2 → Redirects → Add Redirect**.
3. Paste exactly `http://127.0.0.1:47811/callback` and press **Save**.

## 2. Make a GitHub repo for updates (5 min)
GitHub hosts your installers and update files for free. The app also checks it to find your server.
1. Make a free account at https://github.com if you don't have one.
2. Create a **New repository** named `ovrdose-pinger`. Set it to **Public** and tick **Add a README file**.
   - Your code is never uploaded to it. Only the installer files and one small `server.json` go there.
3. Make a token:
   - Go to GitHub **Settings → Developer settings → Personal access tokens → Fine-grained tokens → Generate new token**.
   - Under **Repository access**, choose **Only select repositories** and pick `ovrdose-pinger`.
   - Under **Permissions → Contents**, choose **Read and write**.
   - Generate it and copy it. Treat it like a password.

## 3. Turn on the login server (3 min)
Open `OVRDOSE-Bot_1\ovrdose\.env` and add these lines:
```
PINGER_GITHUB_REPO=YOUR_GITHUB_NAME/ovrdose-pinger
PINGER_GITHUB_TOKEN=paste-the-token-here
```
Then open the bot launcher and press **Restart**. The log now shows a third line called `tunnel`:
- The first time, it downloads Cloudflare's free tunnel tool.
- Then it prints `Tunnel is up: https://something.trycloudflare.com`.
- Then it prints `Published … ✓`.

Your friends' apps find that address automatically.

> The login server is online only while your launcher is running. For 24/7, see **Going 24/7** below.

## 4. Build the app (5 min, first time only)
1. Install **Node.js LTS** from https://nodejs.org.
2. In this folder, double-click **`SETUP.bat`**. It installs what's needed and asks for your GitHub name.
3. Double-click **`TEST APP.bat`** to try the app.
   - Sign in with Discord. You're the owner (`OWNER_ID` in `.env`), so you don't need a key.
4. Double-click **`BUILD INSTALLER.bat`**. Your installer appears in `dist\` as `OVRDOSE-Pinger-Setup-2.0.0.exe`.
5. Publish version 2.0.0 once, so the auto-updater has a starting point:
   - Save your GitHub token in a file called `gh_token.txt` in this folder. It never gets uploaded.
   - Double-click **`PUBLISH UPDATE.bat`**.

## 5. Give a friend access
1. In your dashboard, open the **Pinger** page, or in the app go to **Admin → Keys**.
2. Make a key. You can lock it to their Discord ID if you want.
3. Send them the key and the installer (or the GitHub releases link).
4. They install it, paste the key, and press **Continue with Discord**. Done for good.

The first time they run the installer, Windows may show "Windows protected your PC". They click **More info → Run anyway**. Every new indie app gets this until it has a paid code-signing certificate.

---

## Shipping an update (auto-updater)
1. Make your changes.
2. Raise `"version"` in `package.json`, for example `2.0.0` → `2.0.1`.
3. Add a few lines about what changed to `changelog.json`. People see them in a "What's new" popup.
4. Double-click **`PUBLISH UPDATE.bat`**.

Everyone's app downloads the update in the background. It shows **Restart to update**, and installs by itself on the next restart either way.

To force everyone onto the new version, go to **Owner → Minimum version** and enter the new number.

## Roles
| Role | Can do |
|---|---|
| **Owner** (you) | Everything below, plus: set roles, maintenance mode, minimum version, audit log, stats |
| **Admin** | Everything Staff can, plus: make and revoke keys, ban and unban, post announcements |
| **Staff** | See users and logins, rename people, log people out of all devices |
| **User** | Use the app |

Staff can never see which IPs someone is watching, and nobody can act on someone at or above their own level.

## Going 24/7 later
The only truly free always-on host is **Oracle Cloud Always Free**:
1. Copy the whole bot folder to the server and run it there.
2. Set `PINGER_PUBLIC_URL=http://YOUR-SERVER-IP:5000` in `.env`.
3. Set `PANEL_HOST=0.0.0.0` and open port 5000 in Oracle's firewall.

The app keeps working with no rebuild, because it looks the address up on GitHub.

## Where things live
- **App data** (per user): `%APPDATA%\OVRDOSE Pinger\`. This holds targets, history, wallpaper and the encrypted login.
- **Server data:** the `pinger_*` tables in `OVRDOSE-Bot_1\ovrdose\data\ovrdose.db`.

## Keyboard shortcuts
- `Ctrl K` opens the command palette.
- `N` adds a target.
- `1`–`6` switches pages.
- `Esc` closes things.
- `Ctrl Alt W` toggles the mini widget (works from anywhere).
