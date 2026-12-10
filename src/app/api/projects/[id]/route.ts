import { NextResponse } from "next/server";
import { createClient } from "@/utils/supabase/server";
import {
  deleteCancellableProject,
  updateProject,
} from "@/services/project.service";
import { ServiceError } from "@/services/access.service";

function errorResponse(error: unknown, fallback: string) {
  if (error instanceof ServiceError) {
    return NextResponse.json(
      { message: error.message },
      { status: error.status },
    );
  }
  console.error(fallback, error);
  return NextResponse.json({ message: fallback }, { status: 500 });
}

// Ubah proyek: hanya pemilik atau admin.
export async function PATCH(
  request: Request,
  { params }: { params: Promise<{ id: string }> },
) {
  try {
    const { id } = await params;
    const supabase = await createClient();
    const body = await request.json().catch(() => ({}));
    const project = await updateProject(supabase, id, body);
    return NextResponse.json({ success: true, project });
  } catch (error: unknown) {
    return errorResponse(error, "Terjadi kesalahan saat mengubah proyek.");
  }
}

// Hapus proyek: hanya pemilik atau admin.
export async function DELETE(
  _request: Request,
  { params }: { params: Promise<{ id: string }> },
) {
  try {
    const { id } = await params;
    const supabase = await createClient();
    await deleteCancellableProject(supabase, id);
    return NextResponse.json({ success: true });
  } catch (error: unknown) {
    return errorResponse(error, "Terjadi kesalahan saat menghapus proyek.");
  }
}
