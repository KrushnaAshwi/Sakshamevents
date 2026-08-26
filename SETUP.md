# ⚡ Setup Checklist - Get Live in 10 Minutes

Follow these steps in order to connect your real database and go live on **Netlify** or **Vercel**.

---

## Phase 1 - Run Locally First (5 min)

- [ ] Make sure you have **Node.js** installed (v20+ recommended) 👉 [nodejs.org](https://nodejs.org)
- [ ] Open a terminal in this project folder
- [ ] Run `npm install`
- [ ] Run `npm run dev`
- [ ] Open http://localhost:3000 - the site should load in **Demo Mode**
- [ ] Go to `/admin/login` 👉 log in with **any email and password** (demo mode accepts all)
- [ ] Explore the admin panel - all changes are saved locally in your browser

---

## Phase 2 - Connect Supabase Database (3 min)

- [ ] Create a free account at https://supabase.com
- [ ] Click **New project** 👉 name it `saksham-events` 👉 choose region close to your audience 👉 set database password
- [ ] Wait for the project to be created (~1 minute)
- [ ] Go to **SQL Editor** (left sidebar) 👉 click **New query**
- [ ] Open `supabase/schema.sql` from this project, copy all contents, paste and click **Run**
- [ ] Go to **Settings ⚙️ 👉 API** 👉 copy:
  - `Project URL`
  - `anon public` key
- [ ] Open `.env` in this project folder and replace the Supabase placeholders with your values
- [ ] Go to **Authentication 👉 Users** 👉 **Add user** 👉 **Create new user** 👉 enter your admin email and password
- [ ] Restart dev server (`Ctrl+C`, then `npm run dev`)
- [ ] Log in at `/admin/login` with your Supabase credentials
- [ ] The **Demo Mode** banner should be gone 🎉

---

## Phase 3 - Connect Cloudinary for Image Uploads (2 min)

- [ ] Create a free account at https://cloudinary.com
- [ ] Go to **Settings ⚙️ 👉 Upload 👉 Upload Presets** 👉 **Add upload preset**
- [ ] Set signing mode to **Unsigned** 👉 set folder/name 👉 click Save
- [ ] Copy your **Cloud Name** and the **Upload Preset name**
- [ ] Update `.env` with the Cloudinary values
- [ ] Restart dev server - image uploads in the admin panel will now sync to Cloudinary 🎉

---

## Phase 4 - Update Business Info in Admin Panel

Log in to `/admin` and customize:

- [ ] **Settings** 👉 Business name, logo, tagline, social links
- [ ] **Contact** 👉 Real phone number, WhatsApp, email, address
- [ ] **Categories** 👉 Add your event service categories
- [ ] **Packages** 👉 Add your pricing packages
- [ ] **Gallery** 👉 Upload your event photos
- [ ] **Homepage** 👉 Customize hero text and about section

---

## Phase 5 - Deploy to Netlify or Vercel

### Option A: Deploy to Netlify (Recommended)
1. Push project to GitHub: `git push origin main`
2. In Netlify (https://app.netlify.com): Click **Add new site** 👉 **Import an existing project** 👉 **GitHub** 👉 Select repository
3. Build command: `npm run build`, Publish directory: `dist` (automatically detected from `netlify.toml`)
4. Add Environment Variables:
   - `VITE_SUPABASE_URL`
   - `VITE_SUPABASE_ANON_KEY`
   - `VITE_CLOUDINARY_CLOUD_NAME`
   - `VITE_CLOUDINARY_UPLOAD_PRESET`
   - `NITRO_PRESET`: `netlify`
   - `NODE_VERSION`: `20`
5. Click **Deploy site** 👉 Live in 2-3 minutes! 🚀

### Option B: Deploy to Vercel
1. Push project to GitHub
2. In Vercel (https://vercel.com): Click **Add New...** 👉 **Project** 👉 Import repository
3. Add Environment Variables:
   - `VITE_SUPABASE_URL`
   - `VITE_SUPABASE_ANON_KEY`
   - `VITE_CLOUDINARY_CLOUD_NAME`
   - `VITE_CLOUDINARY_UPLOAD_PRESET`
   - `NITRO_PRESET`: `vercel`
4. Click **Deploy** 👉 Live in 2-3 minutes! 🚀

---

## Need Help?

| Issue | Solution |
|---|---|
| Demo Mode banner still showing | Check environment variables in your hosting provider - make sure there are no typos or spaces |
| Can't log in to admin | Make sure you created a user in Supabase 👉 Authentication 👉 Users |
| Images not uploading | Check Cloudinary preset is set to **Unsigned** |
| Build fails | Verify Node version is set to 20 in your deployment settings |
