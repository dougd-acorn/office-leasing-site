# Office Leasing Site

Interactive leasing website for a commercial office building.
Built for New Branch Real Estate Advisors — Doug Donia.

## Project structure

```
office-leasing-site/
├── index.html        ← the entire website (single file)
├── suites.json       ← suite data: status, SF, rate, photos, SVG coordinates
├── server.js         ← tiny Node.js static file server
├── package.json
├── Dockerfile        ← for Fly.io deployment
├── fly.toml          ← Fly.io config
├── SUITE_UPDATES.md  ← guide for updating suite availability (no dev needed)
└── images/
    ├── floorplan.jpg     ← REPLACE with your actual floor plan image
    ├── floorplan.svg     ← placeholder floor plan (used until floorplan.jpg is added)
    ├── exterior.jpg      ← building exterior photo (optional, for hero section)
    ├── broker.jpg        ← Doug's headshot (for contact section)
    ├── suite101.jpg      ← photo for Suite 101
    ├── suite104.jpg      ← photo for Suite 104
    └── suite107.jpg      ← photo for Suite 107
```

## Running locally

Double-click `Start App.bat` — or run manually:

```
node server.js
```

Then open http://localhost:8080 in your browser.

> **Note:** You must run through the server (not by opening index.html directly
> as a file) because the page fetches `suites.json` via HTTP.

## Replacing the placeholder floor plan

1. Add your actual floor plan image as `images/floorplan.jpg`
2. Update the `viewBox` in `index.html` (line with `viewBox="0 0 1200 800"`) to
   match the pixel dimensions of your image — e.g. `viewBox="0 0 2400 1600"`
3. Update the `svgPoints` coordinates in `suites.json` to match each room's
   corners in the new image's coordinate space
4. Commit and push — Fly.io redeploys automatically

## Deploying to Fly.io

First time:
```
flyctl auth login
flyctl launch --name office-leasing --region iad
flyctl deploy
```

After that, every `git push` + `flyctl deploy` updates the live site.

## Adding suite photos

Save each photo as `images/suite101.jpg` (matching the `photo` field in
`suites.json`), then commit and deploy. JPG recommended, under 500 KB each.
