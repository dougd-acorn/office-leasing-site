# How to Update Suite Availability

This guide is for non-developers. No coding knowledge required.

---

## When a suite becomes available

Follow these three steps in order:

### Step 1 — Add the suite photo

1. Take or gather a photo of the suite interior
2. Save it as a JPG named after the suite number — e.g. `suite105.jpg`
3. Add it to the `images/` folder in the GitHub repository
   - Go to your GitHub repo → click `images/` → click **Add file** → **Upload files**
   - Drag your photo in and click **Commit changes**

### Step 2 — Update suites.json

1. In your GitHub repo, click `suites.json` to open it
2. Click the pencil icon (Edit this file)
3. Find the suite by its number — look for `"id": "Suite105"` (or whichever suite)
4. Make these changes:
   - Change `"status": "occupied"` → `"status": "available"`
   - Fill in `"sqft"` with the square footage (a number, no quotes around it)
   - Fill in `"rate"` with the asking monthly rate — e.g. `"$1,850/mo"`
   - Fill in `"description"` with 1–2 sentences describing the space
   - Fill in `"photo"` with the filename you used in Step 1 — e.g. `"images/suite105.jpg"`

   **Example — before:**
   ```json
   {
     "id": "Suite105",
     "label": "Suite 105",
     "status": "occupied",
     "sqft": 1560,
     "rate": null,
     "description": null,
     "photo": null,
     "svgPoints": "450,470 720,470 720,740 450,740"
   }
   ```

   **Example — after:**
   ```json
   {
     "id": "Suite105",
     "label": "Suite 105",
     "status": "available",
     "sqft": 1560,
     "rate": "$2,340/mo",
     "description": "Open plan with large windows and a private office. Move-in ready.",
     "photo": "images/suite105.jpg",
     "svgPoints": "450,470 720,470 720,740 450,740"
   }
   ```

5. Scroll to the bottom and click **Commit changes**

### Step 3 — Deploy

After committing `suites.json`, run:

```
flyctl deploy
```

The live site will update within about 2 minutes.

---

## When a suite gets leased (mark as occupied)

1. Open `suites.json` in GitHub
2. Find the suite and change `"status": "available"` back to `"status": "occupied"`
3. Set `"rate"`, `"description"`, and `"photo"` back to `null`
4. Commit and deploy (Step 3 above)

---

## Tips

- **Do not change** the `"id"`, `"label"`, or `"svgPoints"` fields — those are set once and don't need updating
- The `sqft` field is a plain number — **no quotes, no commas**: `"sqft": 1560` ✓ not `"sqft": "1,560"` ✗
- The site recalculates the availability summary strip automatically — you don't need to update anything else
- If you're unsure, ask your developer before saving changes

---

*Maintained by New Branch Real Estate Advisors | dougd@newbranchre.com*
