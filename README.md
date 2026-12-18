# Apex Kickers E-Football Tournament Manager

A single-file HTML/JS tournament management system with portable share links and GitHub Pages one-click deployment.

## Features

- **Tournament Management**: Round 1 groups, Round 12, knockout stages
- **Player Cards**: Photo, name, club with editable cards
- **Portable Share Links**: Full tournament state encoded in URL hash (works across devices/browsers)
- **Animated Banner Slideshow**: Single player card cycling inside the hero banner
- **Auto-save**: localStorage persistence with optional File System Access API backup
- **GitHub Pages Deploy**: One-click deployment from the sidebar

## Quick Start

1. Open `index.html` in a browser
2. Add teams, configure groups, enter match results
3. Click **🔗 Share Tournament Link** to get a portable link
4. Click **🚀 Deploy to GitHub Pages** to publish (see setup below)

## GitHub Pages One-Click Deploy Setup

### First Time Setup

1. **Create a GitHub Repository**
   - Go to GitHub and create a new repository (e.g., `apex-kickers`)
   - Push this project to the repository

2. **Enable GitHub Pages with Actions**
   - Go to repository **Settings → Pages**
   - Under "Build and deployment", select **GitHub Actions** as source
   - The `.github/workflows/deploy-pages.yml` workflow will handle deployment

3. **Add Personal Access Token**
   - Go to **Settings → Secrets and variables → Actions**
   - Click **New repository secret**
   - Name: `GH_TOKEN`
   - Value: Your [Personal Access Token](https://github.com/settings/tokens) with `repo` and `workflow` scopes

4. **Enable Workflow Permissions**
   - Go to **Settings → Actions → General**
   - Under "Workflow permissions", select **Read and write permissions**
   - Save

### Using One-Click Deploy

1. Open `index.html` in your browser (local file or hosted)
2. Click **🚀 Deploy to GitHub Pages** in the sidebar
3. First time: Enter your GitHub repo URL (e.g., `https://github.com/username/apex-kickers`)
4. Enter your Personal Access Token when prompted
5. The workflow will trigger and deploy to `https://username.github.io/apex-kickers/`

### Subsequent Deploys

After initial setup, just click **🚀 Deploy to GitHub Pages** — it will trigger a new deployment using your saved repo info.

## Share Links

Share links contain the **full tournament state** encoded in the URL hash:
```
https://your-domain.com/index.html#<base64-encoded-json>
```

These links:
- Work on any device/browser (no localStorage dependency)
- Are read-only (public view mode)
- Survive browser clearing, device changes, and sharing

## Data Structure

Tournament data is stored in localStorage key: `apexKickersManagerData_groupdraw_v2`

Export/Import JSON for backups and migration between devices.

## Browser Support

- Modern browsers with ES6+ support
- File System Access API (Chrome/Edge) for auto-backup folder
- Clipboard API for copy-to-clipboard

## License

MIT