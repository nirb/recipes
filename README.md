# המתכונים שלי

אתר מתכונים אינטראקטיבי בעברית, מתארח ב-Cloudflare Pages בפרויקט `recepies`.
הדומיין המתוכנן: recipes.bejeranos.com

מבנה: `index.html` + `main.js` (כל המתכונים והלוגיקה) + `main.css` + `assets/` (תמונות וגופנים).
פריסה: `npx wrangler pages deploy . --project-name=recepies --branch=main`

הערה: תיקיית assets (תמונות וגופנים) שמורה כ-assets.tar.gz.b64 בגלל מגבלת דחיפה; לפתיחה: base64 -d assets.tar.gz.b64 | tar xzf -

## חיבור ל-Cloudflare Pages (Git)
Build command: `base64 -d assets.tar.gz.b64 | tar xzf -`
Build output directory: `/`
