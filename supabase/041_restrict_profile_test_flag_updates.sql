-- Keep profile edits limited to user-editable fields.
-- Reapply the privilege boundary after test-mode setup migrations.
BEGIN;

REVOKE UPDATE ON TABLE public.profiles FROM PUBLIC, anon, authenticated;
REVOKE UPDATE (is_test_user)
  ON TABLE public.profiles
  FROM PUBLIC, anon, authenticated;

GRANT UPDATE (full_name, phone, address, nik, avatar_url)
  ON TABLE public.profiles TO authenticated;
GRANT ALL ON TABLE public.profiles TO service_role;

COMMIT;
