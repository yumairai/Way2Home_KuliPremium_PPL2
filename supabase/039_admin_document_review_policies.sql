-- Allow admins to persist document reviews without crossing test-mode boundaries.
DROP POLICY IF EXISTS project_documents_admin_review_update
  ON public.project_documents;

CREATE POLICY project_documents_admin_review_update
ON public.project_documents
FOR UPDATE TO authenticated
USING (
  public.project_mode_matches(project_id)
  AND public.get_my_role() = 'admin'
)
WITH CHECK (
  public.project_mode_matches(project_id)
  AND public.get_my_role() = 'admin'
);

-- A review may keep the project in verification, request revisions, or move
-- it to staffing after approval; admins cannot use this policy on other stages.
DROP POLICY IF EXISTS projects_admin_document_review_update
  ON public.projects;

CREATE POLICY projects_admin_document_review_update
ON public.projects
FOR UPDATE TO authenticated
USING (
  public.project_mode_matches(id)
  AND public.get_my_role() = 'admin'
  AND status IN ('draft', 'verifikasi_dokumen', 'revisi_dokumen')
)
WITH CHECK (
  public.project_mode_matches(id)
  AND public.get_my_role() = 'admin'
  AND status IN (
    'draft',
    'verifikasi_dokumen',
    'revisi_dokumen',
    'alokasi_mandor_pengawas'
  )
);
