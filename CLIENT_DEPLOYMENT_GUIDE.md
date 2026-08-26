# 🚀 How to Deploy Your Website - Complete Guide

**Time needed: ~15-20 minutes**  
**Cost: 100% Free** (Netlify / Vercel + Supabase free tier + Cloudinary free tier)

---

## What You Will Need
- A computer with a browser and internet connection
- A free **GitHub** account 👉 https://github.com
- A free **Netlify** account 👉 https://netlify.com (or **Vercel** 👉 https://vercel.com)
- A free **Supabase** account 👉 https://supabase.com
- A free **Cloudinary** account 👉 https://cloudinary.com

---

## PART 1 - Database & Media Setup

### Step 1 - Set Up Supabase (Your Database)

1. Go to https://supabase.com 👉 click **"Sign in"** or **"Start your project"**.
2. Click **"New project"**:
   - **Name**: e.g., `saksham-events`
   - **Database Password**: Set a strong password and save it in a safe place.
   - **Region**: Choose a region close to your audience (e.g., `Singapore` / `South Asia (Mumbai)`).
   - Click **"Create new project"** (takes ~1 minute to spin up).
3. In your Supabase Dashboard, click **"SQL Editor"** on the left menu.
4. Click **"New query"**.
5. Open `supabase/schema.sql` from your project folder, copy the entire file content, paste it into the SQL Editor, and click **"Run"**.
   - You will see green success messages confirming all tables and security policies are created.
6. In the left menu, click **Settings (Gear Icon)** 👉 **API**.
7. Copy and save:
   - **Project URL** (e.g., `https://abcdefghijkl.supabase.co`)
   - **anon public key** (the long string under `Project API keys`)

---

### Step 2 - Create Your Admin Login

> **This is how you will log into your website's `/admin` panel after it goes live.**

1. In Supabase 👉 left menu 👉 **Authentication** 👉 **Users**.
2. Click **"Add user"** 👉 **"Create user"**.
3. Enter your **Admin Email** and a **Strong Password**.
4. Make sure **"Auto Confirm User"** is toggled ON (or verified).
5. Click **"Create user"**. Save these login credentials safely!

---

### Step 3 - Set Up Cloudinary (For Image Uploads)

1. Go to https://cloudinary.com 👉 sign up for a free account.
2. After logging in, note your **Cloud Name** at the top of the dashboard.
3. Click the **Settings** (gear icon) in the bottom-left 👉 go to the **Upload** tab (or **Upload Presets**).
4. Click **"Add upload preset"**:
   - **Signing Mode**: Choose **Unsigned** (crucial for direct uploads).
   - **Preset name**: Give it a name (e.g., `events_preset`).
   - Click **"Save"**.
5. Save your **Cloud Name** and **Upload Preset name**.

---

### Step 4 - Push Your Code to GitHub

1. Go to https://github.com and log in.
2. Create a new repository (e.g., `saksham-events-website`).
3. Push your project files to this repository using Git or GitHub Desktop:
   ```bash
   git init
   git add .
   git commit -m "Ready for Netlify and Vercel deployment"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/saksham-events-website.git
   git push -u origin main
   ```

---

## PART 2 - Deploying to Netlify (Recommended)

Netlify provides instant setup with pre-configured SSR serverless functions and CDN caching.

### Step 1 - Connect GitHub to Netlify
1. Go to https://app.netlify.com and log in.
2. Click **"Add new site"** 👉 **"Import an existing project"**.
3. Select **GitHub** and authorize access.
4. Select your `saksham-events-website` repository.

### Step 2 - Verify Build Settings
Netlify will automatically detect settings from `netlify.toml`:
- **Build command**: `npm run build`
- **Publish directory**: `dist`
- **Functions directory**: `.netlify/functions-internal`

### Step 3 - Add Environment Variables
Before clicking deploy, click **"Add environment variables"** (or go to **Site configuration** 👉 **Environment variables**):

| Variable Name | Value |
|---|---|
| `VITE_SUPABASE_URL` | Your Supabase project URL (`https://xyz.supabase.co`) |
| `VITE_SUPABASE_ANON_KEY` | Your Supabase anon public key |
| `VITE_CLOUDINARY_CLOUD_NAME` | Your Cloudinary cloud name |
| `VITE_CLOUDINARY_UPLOAD_PRESET` | Your Cloudinary unsigned upload preset |
| `NITRO_PRESET` | `netlify` |
| `NODE_VERSION` | `20` |

### Step 4 - Deploy
1. Click **"Deploy site"**.
2. Wait 2-3 minutes for the build to finish.
3. Your site will be live at a URL like `https://saksham-events-xyz.netlify.app`! 🎉

---

## PART 3 - Deploying to Vercel (Alternative)

Vercel provides native Build Output API support.

### Step 1 - Import Project in Vercel
1. Go to https://vercel.com and log in.
2. Click **"Add New..."** 👉 **"Project"**.
3. Import your `saksham-events-website` GitHub repository.

### Step 2 - Configure Project Settings
- **Framework Preset**: `Other` (or leave as default - configured via `vercel.json`)
- **Build Command**: `npm run build`
- **Output Directory**: `.vercel/output/static` (or automatic via `vercel.json`)

### Step 3 - Add Environment Variables
Expand **Environment Variables** and add all required keys:

| Variable Name | Value |
|---|---|
| `VITE_SUPABASE_URL` | Your Supabase project URL |
| `VITE_SUPABASE_ANON_KEY` | Your Supabase anon public key |
| `VITE_CLOUDINARY_CLOUD_NAME` | Your Cloudinary cloud name |
| `VITE_CLOUDINARY_UPLOAD_PRESET` | Your Cloudinary unsigned preset |
| `NITRO_PRESET` | `vercel` |

### Step 4 - Deploy
1. Click **"Deploy"**.
2. Wait 2-3 minutes.
3. Your site is live at `https://saksham-events-xyz.vercel.app`! 🎉

---

## PART 4 - Accessing Your Admin Panel

1. Open your live website URL (e.g. `https://your-site.netlify.app/admin/login`).
2. Enter the **email and password** you created in Supabase (Part 1, Step 2).
3. Click **Login** 👉 You will enter the live Admin Dashboard!

> 💡 **Notice**: The yellow "Demo Mode" banner will NOT appear when your environment variables are connected.

### Key Admin Tasks:
- **Contact**: Update phone, WhatsApp, email, address, and Google Map.
- **Settings**: Update business title, logo, tagline, and social links.
- **Categories**: Create or edit decoration categories (e.g. Birthdays, Weddings, Anniversaries).
- **Packages**: Add decoration packages with prices, descriptions, and pictures.
- **Gallery**: Upload high-resolution photos of past events.
- **SEO**: Customize titles and meta descriptions for search engines.

---

## PART 5 - Custom Domain (e.g., `yourbrand.com`)

### On Netlify:
1. In Netlify dashboard 👉 **Site configuration** 👉 **Domain management**.
2. Click **"Add a domain"** 👉 type your custom domain (e.g. `sakshamevents.com`).
3. Follow the DNS instructions to point your DNS CNAME / A records to Netlify. Free SSL is provisioned automatically.

### On Vercel:
1. In Vercel dashboard 👉 **Settings** 👉 **Domains**.
2. Type your domain name and click **Add**.
3. Add the provided CNAME / A record in your domain registrar (GoDaddy, Namecheap, Hostinger, etc.).

---

## 🛠️ Troubleshooting FAQ

| Issue | Solution |
|---|---|
| Yellow "Demo Mode" banner still shows | Double check your environment variables in Netlify/Vercel settings. Ensure there are no leading/trailing spaces in keys or URLs. |
| Cannot log in to `/admin` | Verify you created the user in **Supabase 👉 Authentication 👉 Users** and confirmed the email. |
| Images fail to upload in admin | Ensure Cloudinary upload preset is set to **Unsigned**. |
| Netlify 404 on page reload | `netlify.toml` handles redirects automatically. Make sure `netlify.toml` is committed to the repository root. |
| Build fails | Verify Node version is set to `20` in your platform environment settings. |
