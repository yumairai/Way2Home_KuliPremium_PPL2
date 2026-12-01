-- Allow admins to review projects in their own test/non-test mode.
-- Keep project_mode_matches so test and production data remain isolated.
DROP POLICY IF EXISTS projects_select ON public.projects;

CREATE POLICY projects_select ON public.projects
FOR SELECT TO authenticated
USING (
  public.project_mode_matches(id)
  AND (
    customer_id = auth.uid()
    OR pengawas_id = auth.uid()
    OR public.is_project_mandor(id)
    OR public.get_my_role() = 'admin'
  )
);

COMMENT ON POLICY projects_select ON public.projects IS
'Mode-aware visibility for project members and admins.';
