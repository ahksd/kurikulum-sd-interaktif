# Kurikulum SD v2.4 — local export and cloud-storage foundation

## Implemented in this package
- Browser-based KSP workspace retained from v2.2.
- Export the generated KSP summary to Microsoft Word (`.docx`) and PDF.
- Save and reopen the current form state in the same browser/device using `localStorage`.
- The Word/PDF libraries are loaded from public CDNs, so an internet connection is required for those export actions.

## Cloud storage status
Cloud persistence is wired into the client, but requires running `supabase-schema.sql` and enabling email/password authentication in Supabase before it can be used. The existing GitHub Pages application is static and cannot safely store user submissions by itself. The `supabase-schema.sql` file provides a private per-user database table with Row Level Security policies. A Supabase project, authentication configuration, project URL and publishable/anon key are still required before cloud save/list/open can be enabled. Never place a Supabase service-role key in browser code.

## Recommended production sequence
1. Create a Supabase project owned by the application owner/school authority.
2. Run `supabase-schema.sql` in Supabase SQL Editor.
3. Configure Supabase Auth (email/password or institution-approved SSO), email verification and recovery.
4. Add only the Supabase project URL and publishable/anon key to the client configuration.
5. The client includes sign-up, sign-in, sign-out, cloud save, list, reopen and delete operations through Supabase Auth + RLS.
6. Test that User A cannot read or change User B's KSP draft.
7. Deploy the full-stack version on a host that supports server/API routes, or keep GitHub Pages for the static client while using a separately hosted authenticated API.

## Important
- Local save is browser/device-specific. Clearing browser storage or changing devices removes access to that local copy.
- A local download is a user-owned file; it is not automatically uploaded to the server.
- The app output is a working draft and requires school-level verification against current regulations and official CP documents before approval.
