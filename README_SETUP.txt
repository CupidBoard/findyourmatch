# CupidBoard + Supabase setup

## 1. Create the database tables
1. Open https://supabase.com/dashboard and select your CupidBoard project.
2. Open SQL Editor -> New query.
3. Paste all of `cupidboard_supabase_schema.sql` and click Run.
4. In Authentication -> Providers, enable **Anonymous Sign-Ins**.
5. In Database -> Replication (or Publications), confirm `cupid_profiles`, `cupid_matches`, and `cupid_suggestions` are in `supabase_realtime` if your project dashboard requires manual confirmation.

## 2. Configure the browser client
1. Open `cupidboard-cloud.js`.
2. Replace `YOUR_PROJECT_REF` with your Supabase project reference.
3. Replace `YOUR_SUPABASE_PUBLISHABLE_KEY` with the publishable key from Project Settings -> API Keys.
4. Do not put a `service_role` or secret key in browser code.

## 3. Run locally
Do not open the HTML with `file://`. In VS Code, install/use Live Server and open the folder with an `http://127.0.0.1...` URL. The module file must be served from the same folder.

## 4. Important behavior and limitations
- Anonymous sign-in creates a guest identity for that browser. It is not automatically recoverable on another device. Add a carefully designed account-linking/recovery flow before promising guest profile recovery.
- The public `cupid_profiles` table contains only fields intended to be visible in the community pool. Put private dating answers in `cupid_profile_private`.
- Match history is readable to signed-in guests, but the SQL restricts creating/editing/deleting matches to host accounts.
- The starter client module is an integration helper, not a drop-in replacement for your current CupidBoard HTML. Existing form handlers and render functions must be wired to these functions and tested before deployment.
- Do not rely on a passcode embedded in HTML for host authorization. Add the host's authenticated user UUID to `public.cupid_hosts` only after the host has signed in anonymously, using a trusted administrative workflow. Never expose the Supabase service role key.
