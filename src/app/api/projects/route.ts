import { NextRequest, NextResponse } from "next/server";
import { createClient } from "@/utils/supabase/server";
import { createProjectWithDocuments } from "@/services/project.service";
import { ServiceError } from "@/services/access.service";
import { automateTestProjectSubmission } from "@/services/test-automation.service";

export async function POST(request: NextRequest) {
  try {
    const supabase = await createClient();
    const formData = await request.formData();

    const result = await createProjectWithDocuments(supabase, formData);
    try {
      await automateTestProjectSubmission(supabase, result.projectId);
    } catch (automationError) {
      console.error("[test-flow] Submission automation failed:", automationError);
      // Preserve the existing successful submission response. The project ID is
      // returned so the test user can retry the isolated test-flow endpoint.
      return NextResponse.json(
        { ...result, automationPending: true },
        { status: 201 },
      );
    }
    return NextResponse.json(result, { status: 201 });
  } catch (error: unknown) {
    if (error instanceof ServiceError) {
      const errData = error.data as
        { errors?: Record<string, string>; projectId?: string } | undefined;
      if (error.status === 422) {
        return NextResponse.json(
          { message: error.message, errors: errData?.errors || {} },
          { status: 422 },
        );
      }
      if (error.status === 409) {
        return NextResponse.json(
          { message: error.message, projectId: errData?.projectId },
          { status: 409 },
        );
      }
      return NextResponse.json(
        { message: error.message },
        { status: error.status },
      );
    }

    console.error("Error in POST /api/projects:", error);
    const err = error as { message?: string };
    return NextResponse.json(
      { message: err?.message || "Terjadi kesalahan pada server." },
      { status: 500 },
    );
  }
}

export async function GET(request: NextRequest) {
  const params = request.nextUrl.searchParams;
  const q = params.get("q")?.trim() ?? "";
  const urut = params.get("urut") ?? "terbaru";
  const page = Number(params.get("page") ?? 1);
  const limit = Number(params.get("limit") ?? 10);


if (!["terbaru", "nama"].includes(urut) || !Number.isInteger(page) || page < 1 ||
    !Number.isInteger(limit) || limit < 1 || limit > 50) {
  return NextResponse.json({ message: "Parameter tidak valid." }, { status: 400 });
}

  const supabase = await createClient();
  let query = supabase.from("projects")
    .select("id, status, created_at, designs(nama)", { count: "exact" });
    if (q) query = query.ilike("designs.nama", `%${q}%`);
    if (urut === "nama") query = query.order("nama", { referencedTable: "designs" });
    else query = query.order("created_at", { ascending: false });

  const start = (page -1 ) * limit;
  const {data, count, error} = await query.range(start, start + limit - 1);
  if (error) return NextResponse.json({ message: "Gagal mengambil proyek." }, { status: 500 });
  const total = count ?? 0;
  return NextResponse.json({ data, total, page, limit, totalPages: Math.ceil(total / limit) });
}