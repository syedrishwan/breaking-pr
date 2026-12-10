[Br]eaking [Pr]s — Personal Daily PWA Launch Checklist
====================================================

1. HOST FREE ON HTTPS (30 SECONDS)
   Option A — Netlify Drop (Fastest):
     a) Unzip `breaking-prs-pwa.zip`.
     b) Open https://app.netlify.com/drop
     c) Drag and drop the `breaking-prs-pwa` folder onto the page.
     d) Open your live HTTPS link on your phone!

   Option B — GitHub Pages (Best Long-Term):
     a) Create a GitHub repo (e.g. `breaking-prs`).
     b) Upload all files inside `breaking-prs-pwa/` to the repo root.
     c) Settings -> Pages -> Deploy from branch `main` (`/ (root)`).

2. INSTALL ON YOUR PHONE
   - iPhone (Safari): Share icon -> Add to Home Screen.
   - Android (Chrome): 3-dot menu -> Install app / Add to Home Screen.
   - Launch from your Home Screen icon -> turn on Airplane Mode once to confirm 100% offline boot.

3. PRE-DAY-1 CLEANUP (INSIDE VAULT TAB)
   - Click "Wipe Demo Data & Start Fresh" to clear the 14-day sample history.
   - Choose Metric (kg) or Imperial (lb).
   - Tap "Edit Split Templates" to match your gym equipment.
   - iPhone users: Tap "Test Chime / Unlock iOS Audio" at the start of a session.

4. OPTIONAL FREE SUPABASE CLOUD SYNC (~5 MIN)
   - Create a free project at https://supabase.com
   - Run `supabase-setup.sql` (or click "Copy Supabase SQL" in Vault) in Supabase SQL Editor.
   - Copy Project URL + `anon` public key from Settings -> API into Vault -> Sign Up / Sign In.
