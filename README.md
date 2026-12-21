# Body Log

A private daily health log: calendar, daily form, CSV import and export.
It is a static site (GitHub Pages) that stores data in Supabase behind a login.

This repository contains **code only**. Never commit your data (CSV exports,
notes) here. The repository and the site are public, and the login plus
row-level security in `schema.sql` are what keep your entries private.

## Setup

1. **Supabase project.** Create a free project at supabase.com.
2. **Table.** SQL Editor > New query > paste `schema.sql` > Run.
3. **Your login.** Authentication > Users > Add user > Create new user.
   Enter your email and a strong password, and tick "Auto confirm user".
4. **Lock signups.** Authentication > Sign In / Providers (or Settings), turn
   off "Allow new users to sign up". Without this, anyone could create an
   account, though row-level security would still keep them out of your rows.
5. **Keys.** Project Settings > API. Copy the Project URL and the anon /
   publishable key into `config.js` (edit the file on GitHub with the pencil
   icon and commit). Never use the service_role / secret key.
6. **Publish.** Repository Settings > Pages > Build and deployment >
   Deploy from a branch > `main` / `(root)` > Save. After a minute the site is
   at `https://<your-github-name>.github.io/<repo-name>/`.
7. **Restore your history.** Sign in, press **Import CSV**, choose your
   exported CSV, and confirm. Entries on the same dates are replaced.
8. **Add the site to your phone's home screen** from the browser menu.

## Using it

- **Export CSV** downloads every entry. Do this now and then as a backup.
- **2 Week List View** shows the last 14 days as a table. Select a date to
  edit that day.
- To ask Claude about your log, export the CSV and share it in a chat.
- Supabase pauses free projects with no database activity for about a week.
  Logging an entry counts as activity.

## CSV columns

`date, sleep_score, hrv_ms, energy, mood, sad, irritable, weight_lb, period,
spotting, foods, notes` (checkboxes are 1 or 0).
