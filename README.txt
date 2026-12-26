BIRTHDAY WEBSITE — GITHUB PAGES + OWNER-ONLY ADMIN

WHAT THIS DOES
- Anyone can view the birthday website.
- Only the configured owner email can sign in and edit text/upload photos.
- Text and photo URLs are stored in Supabase, so updates appear for every visitor/device.
- The Supabase anon/public key in the browser is not a secret. Database and Storage RLS policies enforce owner-only writes.

IMPORTANT LIMITATION
GitHub Pages is static hosting and cannot securely protect an admin feature by itself. This package uses Supabase Auth + database + Storage for real server-side authorization. Do not add a service_role key or password to any HTML/JS file.

SETUP
1. Create a Supabase project at https://supabase.com/ (free tier is enough to start).
2. In Supabase > SQL Editor, open supabase-setup.sql. Replace BOTH occurrences of owner@example.com with your exact owner email, then run the script.
3. In Supabase > Authentication > URL Configuration:
   - Site URL: your GitHub Pages URL, e.g. https://YOUR-USERNAME.github.io/YOUR-REPOSITORY/
   - Add that same URL to Redirect URLs. Add http://localhost:5500/** for local testing if needed.
4. In Supabase > Project Settings > API, copy the Project URL and anon/public key.
5. Edit supabase-config.js:
   - url = your Project URL
   - anonKey = your anon/public key
   - ownerEmail = exactly the same email used in the SQL policies
6. Upload index.html and supabase-config.js (and this README/SQL if you want) to the root of your GitHub repository. Commit and push.
7. GitHub repository > Settings > Pages > Deploy from a branch > choose main and /(root) > Save.
8. Open your GitHub Pages website, click Owner login, enter the configured email, and open the emailed sign-in link in the same browser.
9. Click Edit website. Edit text directly. Click a photo frame to upload a replacement (JPG/PNG/WebP/GIF, max 8 MB). Click Save changes.

TEST SECURITY
- Open the public site in a private/incognito window: there should be no edit controls and photo clicks should not open file selection.
- Try signing in with another email: it must not show the owner dashboard. RLS policies also reject writes even if someone manually calls Supabase APIs.
- Keep the Supabase project secure and enable email confirmation/appropriate SMTP settings. If using custom SMTP, configure it in Supabase Auth.

NOTES
- Your original page design and animations are retained.
- The first image already embedded in the original HTML remains as-is until replaced.
- Existing browser-only edits/photos are not automatically migrated; use the owner panel to make and save new changes.
- Uploaded photo objects are public-read because the birthday page is public. Only the owner can upload/update/delete them. Do not upload photos you do not want publicly viewable.
- Old uploaded image versions are not automatically deleted when replacing a photo; remove old files from Supabase Storage if you want to clean them up.
