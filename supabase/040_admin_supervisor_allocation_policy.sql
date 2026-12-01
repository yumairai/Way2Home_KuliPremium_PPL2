-- Let admins allocate supervisors only to same-mode projects awaiting staffing.
DROP POLICY IF EXISTS projects_admin_supervisor_allocation_update
  ON public.projects;

CREATE POLICY projects_admin_supervisor_allocation_update
ON public.projects
FOR UPDATE TO authenticated
USING (
  public.project_mode_matches(id)
  AND public.get_my_role() = 'admin'
  AND status = 'alokasi_mandor_pengawas'
  AND pengawas_id IS NULL
)
WITH CHECK (
  public.project_mode_matches(id)
  AND public.get_my_role() = 'admin'
  AND status = 'alokasi_mandor_pengawas'
  AND pengawas_id IS NOT NULL
);
