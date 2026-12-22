# MolleyJergens Hubs LTD website + admin dashboard

This package contains a static company website, a public posts/listings page (`users.html`), and a protected administrator dashboard (`admin.html`). Visitors can only read published posts. Administrator sign-in and all content changes are protected by Supabase Authentication and Row Level Security.

## Important security note
GitHub Pages cannot run a secure database or server-side login itself. This website uses Supabase as the backend. Do not put a Supabase `service_role` key, database password, or other secret in `js/config.js`. Only the project URL and anon/public key belong there. The database policies in `supabase-setup.sql` enforce administrator-only changes.

## Setup
1. Create a Supabase project at https://supabase.com/ and keep its dashboard open.
2. In Supabase, open **SQL Editor**, paste the complete contents of `supabase-setup.sql`, and run it.
3. Open **Project Settings → API**. Copy the Project URL and the `anon` / publishable public key into `js/config.js`, replacing the two `YOUR_...` placeholders.
4. In **Authentication → Users**, create your administrator account with your own email and a strong password. Disable public sign-ups in Authentication settings so visitors cannot create accounts.
5. Give that user the `admin` role in **app_metadata**. In Supabase SQL Editor, run the following statement after replacing the email with the administrator email you created:

   ```sql
   update auth.users
   set raw_app_meta_data = coalesce(raw_app_meta_data, '{}'::jsonb) || '{"role":"admin"}'::jsonb
   where email = 'YOUR_ADMIN_EMAIL';
   ```

   The role must be in `app_metadata`, not user-editable `user_metadata`. This SQL is run only in your Supabase dashboard, never in the website. Do not expose the service-role key in website files.
6. Upload all files and folders in this package to the root of your GitHub repository. In GitHub, open **Settings → Pages**, select **Deploy from a branch**, choose `main` and `/ (root)`, then save.
7. Visit `/admin.html` on your published site and sign in. Create posts, choose a category, add an optional image, and publish or save as a draft. Published posts appear on `/users.html`.

## Pages
- `index.html` — company homepage
- `users.html` — public posts and listings; no visitor login required
- `admin.html` — administrator login and dashboard

## Notes
- The site includes the supplied contact details: 08034346934, mollyjergens@gmail.com, and the Facebook share link.
- No company office address or unverified listings are invented.
- Images are limited to 5 MB and supported image formats.
- This is a starter CMS. For multiple staff accounts, moderation, enquiries stored in a CRM, or richer property fields (price, location, bedrooms, status), extend the database and dashboard with additional permissions and fields.
