import { getTestAdminClient } from "./supabase-clients";

export class IntegrationCleanupTracker {
  private projectIds = new Set<string>();
  private userIds = new Set<string>();
  private storageObjects: Array<{ bucket: string; path: string }> = [];

  trackProject(projectId: string): void {
    this.projectIds.add(projectId);
  }

  trackUser(userId: string): void {
    this.userIds.add(userId);
  }

  trackStorageObject(bucket: string, objectPath: string): void {
    this.storageObjects.push({ bucket, path: objectPath });
  }

  async cleanupAll(): Promise<void> {
    const admin = getTestAdminClient();

    // 1. Delete tracked storage objects (+ any documents/signatures linked to tracked projects)
    for (const projectId of this.projectIds) {
      const { data: docs } = await admin
        .from("project_documents")
        .select("url")
        .eq("project_id", projectId);

      if (docs?.length) {
        await admin.storage
          .from("project-documents")
          .remove(docs.map((d) => d.url));
      }

      const { data: contract } = await admin
        .from("contracts")
        .select("signed_customer_signature_path, signed_pengawas_signature_path")
        .eq("project_id", projectId)
        .maybeSingle();

      const sigPaths = [
        contract?.signed_customer_signature_path,
        contract?.signed_pengawas_signature_path,
      ].filter((p): p is string => Boolean(p));
      if (sigPaths.length > 0) {
        await admin.storage.from("contract-signatures").remove(sigPaths);
      }
    }

    // Group explicitly tracked storage paths by bucket
    const byBucket = new Map<string, string[]>();
    for (const item of this.storageObjects) {
      const list = byBucket.get(item.bucket) ?? [];
      list.push(item.path);
      byBucket.set(item.bucket, list);
    }
    for (const [bucket, paths] of byBucket.entries()) {
      await admin.storage.from(bucket).remove(paths);
    }
    this.storageObjects = [];

    // 2. Delete tracked projects & dependent child tables
    for (const projectId of this.projectIds) {
      await admin.from("notifications").delete().eq("project_id", projectId);

      const { data: resolutions } = await admin
        .from("issue_resolutions")
        .select("id")
        .eq("project_id", projectId);
      if (resolutions?.length) {
        await admin
          .from("resolution_discussions")
          .delete()
          .in(
            "resolution_id",
            resolutions.map((r) => r.id),
          );
      }
      await admin.from("issue_resolutions").delete().eq("project_id", projectId);
      await admin.from("kendala").delete().eq("project_id", projectId);
      await admin.from("foreman_notes").delete().eq("project_id", projectId);
      await admin.from("progress_documentation").delete().eq("project_id", projectId);
      await admin.from("project_updates").delete().eq("project_id", projectId);

      const { data: stages } = await admin
        .from("project_stages")
        .select("id")
        .eq("project_id", projectId);
      if (stages?.length) {
        const stageIds = stages.map((s) => s.id);
        await admin.from("progress_reports").delete().in("project_stage_id", stageIds);
        await admin.from("project_subtasks").delete().in("project_stage_id", stageIds);
      }
      await admin.from("project_stages").delete().eq("project_id", projectId);

      await admin.from("payment_stages").delete().eq("project_id", projectId);
      await admin.from("contracts").delete().eq("project_id", projectId);
      await admin.from("project_mandors").delete().eq("project_id", projectId);
      await admin.from("project_documents").delete().eq("project_id", projectId);
      await admin.from("projects").delete().eq("id", projectId);
    }
    this.projectIds.clear();

    // 3. Delete tracked ephemeral auth users (never core test accounts)
    for (const userId of this.userIds) {
      await admin.from("notifications").delete().eq("user_id", userId);
      await admin.from("mandor_profiles").delete().eq("id", userId);
      await admin.from("pengawas_profiles").delete().eq("id", userId);
      await admin.from("profiles").delete().eq("id", userId);
      await admin.auth.admin.deleteUser(userId);
    }
    this.userIds.clear();
  }
}
