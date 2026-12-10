import { NextResponse } from "next/server";
import { createClient } from "@/utils/supabase/server";
import { getProjectStatusSummary } from "@/services/project.service";
import { ServiceError } from "@/services/access.service";

// Ringkasan jumlah proyek per status (butuh login).
export async function GET() {
  try {
    const supabase = await createClient();
    const summary = await getProjectStatusSummary(supabase);
    return NextResponse.json(summary);
  } catch (error: unknown) {
    if (error instanceof ServiceError) {
      return NextResponse.json(
        { message: error.message },
        { status: error.status },
      );
    }
    console.error("Error in GET /api/projects/summary:", error);
    return NextResponse.json(
      { message: "Gagal memuat ringkasan proyek." },
      { status: 500 },
    );
  }
}
