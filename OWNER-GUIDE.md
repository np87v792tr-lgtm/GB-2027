# Owner guide (Part 1)

## Set up (about four steps)
1. **Database:** make a free project at supabase.com. Open SQL Editor, paste all of `setup.sql`, press Run.
2. **Your account:** Authentication > Users > Add user (your email and a strong password). Then in the sign-in settings, turn OFF "Allow new users to sign up".
3. **Connect:** copy the Project URL and the anon (publishable) key from project settings into `config.js`. Never use the service_role or secret key.
4. **Publish:** drag this whole folder onto app.netlify.com/drop, and create a Netlify account to keep the site. This is separate from your old website. Put the new web address in Supabase under Authentication > URL Configuration (Site URL and Redirect URLs), so password reset works.

## iPhone
Open the address in Safari, tap Share, then Add to Home Screen. Log in. Upload photos with any "photo" field.

## Privacy: what is where
- The page design and `config.js` are public. The anon key is meant to be public; the database rules protect your records.
- Entries and photos are stored in your Supabase project, so they follow you across devices. Clearing Safari only logs you out.
- You, and anyone who controls your Supabase account, can see the data there. Use strong passwords and two-factor login.

## Check before trusting it
- In a private window you should see only the login screen.
- Supabase Storage should show `photos` as Private; the `records` table should show RLS enabled.
- Add, edit, delete, upload, log out and log in again.

## Backup
Settings > Export my records. Photos are NOT inside that file: download them from Supabase Storage. Restore/import is not built yet.

## Limits and updates
The free plan has limited storage and may pause an inactive project; check Supabase pricing. To update, redeploy the new files with your filled-in `config.js`. Your records stay in Supabase. Keep your old website until you are happy with this one.

## Status
**Built (not yet tested live):** login, logout, password reset, private database and photo rules, all 28 sections listed, add/edit/delete, photos, search, countdowns, savings, GPA, habits, happiness jar, hide amounts, export.
**Part 2:** Becoming Garden, filling cup, automatic stock and business totals, outfit builder and calendar, wardrobe insights.
**Part 3:** import/restore, offline use, favourites and filters, monthly and yearly summaries, automatic milestones, task repeat and reorder, birthday back-calculator, theme settings, reminders, fuller design detail.
