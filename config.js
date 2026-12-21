// Fill these two values in from your Supabase project:
// Project Settings > API (or "API Keys").
//
// Use the "anon" / "public" key, or the "publishable" key.
// NEVER paste the "service_role" or "secret" key here: this file is public.
// The public key is safe in a public repo because row-level security
// (see schema.sql) only lets a signed-in user read and write their own rows.
window.BODYLOG_CONFIG = {
  supabaseUrl: "https://YOUR-PROJECT-REF.supabase.co",
  supabaseAnonKey: "YOUR-PUBLIC-ANON-OR-PUBLISHABLE-KEY"
};
