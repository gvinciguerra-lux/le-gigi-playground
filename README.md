# le-gigi-playground

## LE-App

The macOS app lives in `LE-App/`. From that folder, run `xcodegen generate` and open `LuxuryEscapes.xcodeproj` in Xcode.

## UX-Website

The website lives in `UX-Website/public/`. Open `UX-Website/public/index.html` directly to preview the prototype, which is the home page. Its photos load from `images.luxuryescapes.com` (the Capella Sydney offer) and its video from Vimeo, so it needs an internet connection. It is hosted at [gigi.giorgio-vinciguerra.workers.dev](https://gigi.giorgio-vinciguerra.workers.dev/). The old `/web-prototype/` address redirects there.

### Local development

Run these commands from `UX-Website/`.

```bash
npm install
npm run dev
```

Then open http://localhost:8787.

### Deployment

Every push to `main` deploys via GitHub Actions (`.github/workflows/deploy.yml`). It can also be run manually from the Actions tab.

Required repository secrets (Settings → Secrets and variables → Actions):

- `CLOUDFLARE_API_TOKEN` — create one from the "Edit Cloudflare Workers" template in the Cloudflare dashboard.
- `CLOUDFLARE_ACCOUNT_ID` — shown on the Workers & Pages overview page.

To deploy from your machine instead: `npx wrangler login` then `npm run deploy`.
