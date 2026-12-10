"use client";

import Image from "next/image";
import Link from "next/link";
import { useCallback, useEffect, useState } from "react";
import type { Project } from "@/types/proyek";
import { formatDate, formatRupiah } from "@/utils/format";
import {
  PROJECT_STATUS_LABELS,
  PROJECT_STATUS_STYLES,
} from "@/components/proyek/projectStatusStyles";

const FALLBACK_IMAGE = "/images/katalog/house-dummy1.webp";
const NETWORK_ERROR_MESSAGE =
  "Tidak dapat terhubung ke server. Periksa koneksi internet Anda lalu coba lagi.";

class ApiResponseError extends Error {
  constructor(message: string) {
    super(message);
    this.name = "ApiResponseError";
  }
}

function getFriendlyErrorMessage(caught: unknown): string {
  if (caught instanceof ApiResponseError && caught.message) {
    return caught.message;
  }
  return NETWORK_ERROR_MESSAGE;
}

function ProjectCardSkeleton() {
  return (
    <div className="overflow-hidden rounded-[1.75rem] border border-[#dbe4f2] bg-white shadow-[0_12px_30px_rgba(17,30,63,0.06)]">
      <div className="aspect-[16/10] animate-pulse bg-[#e2e8f0]" />
      <div className="space-y-4 p-6">
        <div className="space-y-2">
          <div className="h-6 w-2/3 animate-pulse rounded-lg bg-[#e2e8f0]" />
          <div className="h-4 w-4/5 animate-pulse rounded-lg bg-[#eef2f6]" />
        </div>
        <div className="grid grid-cols-3 gap-3 border-y border-[#edf1f6] py-4">
          <div className="h-10 animate-pulse rounded-lg bg-[#eef2f6]" />
          <div className="h-10 animate-pulse rounded-lg bg-[#eef2f6]" />
          <div className="h-10 animate-pulse rounded-lg bg-[#eef2f6]" />
        </div>
        <div className="flex items-center justify-between">
          <div className="h-4 w-28 animate-pulse rounded-lg bg-[#eef2f6]" />
          <div className="h-4 w-24 animate-pulse rounded-lg bg-[#e2e8f0]" />
        </div>
      </div>
    </div>
  );
}

function ProjectCard({ project }: { project: Project }) {
  const statusLabel = PROJECT_STATUS_LABELS[project.status] ?? project.status;
  const statusStyle =
    PROJECT_STATUS_STYLES[project.status] ?? "bg-[#f1f5f9] text-[#475569]";
  const displayValue = project.contractValue ?? project.budget;

  return (
    <article className="group overflow-hidden rounded-[1.75rem] border border-[#dbe4f2] bg-white shadow-[0_12px_30px_rgba(17,30,63,0.06)] transition duration-300 hover:-translate-y-1 hover:border-[#8fb9ed] hover:shadow-[0_22px_45px_rgba(17,30,63,0.12)]">
      <Link
        href={`/proyek/${project.id}`}
        className="flex h-full flex-col focus:outline-none focus-visible:ring-4 focus-visible:ring-[#045ec2]/25"
      >
        <div className="relative aspect-[16/10] overflow-hidden bg-[#e8f4fe]">
          <Image
            src={project.image || FALLBACK_IMAGE}
            alt={`Desain rumah ${project.designName}`}
            fill
            sizes="(max-width: 768px) 100vw, (max-width: 1280px) 50vw, 33vw"
            className="object-cover transition duration-500 group-hover:scale-105"
          />
          <div className="absolute inset-0 bg-gradient-to-t from-[#0f172a]/55 via-transparent to-transparent" />
          <span className="absolute left-4 top-4 rounded-full bg-white/95 px-3 py-1 text-xs font-bold text-[#004796] backdrop-blur">
            {project.style}
          </span>
          <span
            className={`absolute right-4 top-4 rounded-full px-3 py-1 text-xs font-bold shadow-sm ${statusStyle}`}
          >
            {statusLabel}
          </span>
        </div>

        <div className="flex flex-1 flex-col p-6">
          <div>
            <h2 className="text-xl font-bold tracking-[-0.02em] text-[#111e3f] transition group-hover:text-[#004796]">
              {project.designName}
            </h2>
            <p className="mt-1.5 line-clamp-1 text-sm text-[#64748b]">
              {project.address || project.location}
            </p>
          </div>

          <div className="mt-5 grid grid-cols-3 gap-3 border-y border-[#edf1f6] py-4 text-xs">
            <div className="min-w-0">
              <p className="text-[#64748b]">Nilai proyek</p>
              <p className="mt-1 truncate font-bold text-[#111e3f]">
                {formatRupiah(displayValue)}
              </p>
            </div>
            <div className="min-w-0">
              <p className="text-[#64748b]">Durasi</p>
              <p className="mt-1 font-bold text-[#111e3f]">
                {project.duration} bulan
              </p>
            </div>
            <div className="min-w-0">
              <p className="text-[#64748b]">Diajukan</p>
              <p className="mt-1 truncate font-bold text-[#111e3f]">
                {formatDate(project.submittedAt)}
              </p>
            </div>
          </div>

          <div className="mt-auto flex items-center justify-between pt-4 text-sm">
            <span className="text-xs font-medium text-[#64748b]">
              {project.team.length > 0
                ? `${project.team.length} anggota tim`
                : project.location}
            </span>
            <span className="inline-flex items-center gap-1.5 font-bold text-[#045ec2] transition group-hover:translate-x-0.5">
              Lihat detail
              <svg
                width="16"
                height="16"
                viewBox="0 0 24 24"
                fill="none"
                stroke="currentColor"
                strokeWidth="2.2"
                strokeLinecap="round"
                strokeLinejoin="round"
                aria-hidden="true"
              >
                <path d="M5 12h14" />
                <path d="m12 5 7 7-7 7" />
              </svg>
            </span>
          </div>
        </div>
      </Link>
    </article>
  );
}

export default function ProjectList() {
  const [projects, setProjects] = useState<Project[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const fetchProjects = useCallback(async (signal?: AbortSignal) => {
    const response = await fetch("/api/projects", {
      cache: "no-store",
      signal,
    });
    const payload = await response.json().catch(() => null);
    if (!response.ok) {
      const backendMessage =
        payload &&
        typeof payload === "object" &&
        "message" in payload &&
        typeof payload.message === "string" &&
        payload.message.trim()
          ? payload.message
          : response.status >= 500
            ? "Terjadi kesalahan pada server saat memuat daftar proyek."
            : "Gagal memuat daftar proyek Anda.";
      throw new ApiResponseError(backendMessage);
    }
    if (!Array.isArray(payload)) {
      throw new ApiResponseError("Format data proyek dari server tidak valid.");
    }
    return payload as Project[];
  }, []);

  const loadProjects = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      const data = await fetchProjects();
      setProjects(data);
    } catch (caught: unknown) {
      setError(getFriendlyErrorMessage(caught));
    } finally {
      setLoading(false);
    }
  }, [fetchProjects]);

  useEffect(() => {
    const controller = new AbortController();
    let active = true;

    fetchProjects(controller.signal)
      .then((data) => {
        if (!active) return;
        setProjects(data);
        setError(null);
      })
      .catch((caught: unknown) => {
        if (!active || controller.signal.aborted) return;
        setError(getFriendlyErrorMessage(caught));
      })
      .finally(() => {
        if (active && !controller.signal.aborted) {
          setLoading(false);
        }
      });

    return () => {
      active = false;
      controller.abort();
    };
  }, [fetchProjects]);

  return (
    <main className="min-h-screen bg-[#f7f9fc] pb-24 pt-32 text-[#111e3f]">
      <div className="mx-auto max-w-screen-2xl px-6 lg:px-8">
        <header className="mb-10 flex flex-wrap items-end justify-between gap-6">
          <div>
            <h1 className="text-3xl font-bold tracking-[-0.03em] md:text-4xl">
              Proyek Saya
            </h1>
            <p className="mt-2 text-base leading-7 text-[#64748b]">
              Kelola dan pantau progres pembangunan hunian impian Anda.
            </p>
          </div>
          <span className="inline-flex items-center gap-2 rounded-full border border-[#dbe4f2] bg-white px-4 py-2 text-sm font-bold text-[#475569]">
            <svg
              width="16"
              height="16"
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              strokeWidth="2"
              strokeLinecap="round"
              strokeLinejoin="round"
              aria-hidden="true"
            >
              <circle cx="12" cy="12" r="10" />
              <path d="M12 16v-4" />
              <path d="M12 8h.01" />
            </svg>
            {loading ? "Memuat..." : `${projects.length} Proyek`}
          </span>
        </header>

        {loading ? (
          <div
            role="status"
            aria-label="Memuat daftar proyek"
            className="grid gap-6 md:grid-cols-2 xl:grid-cols-3"
          >
            <span className="sr-only">Memuat daftar proyek...</span>
            {[1, 2, 3].map((item) => (
              <ProjectCardSkeleton key={item} />
            ))}
          </div>
        ) : error ? (
          <div
            role="alert"
            className="rounded-[1.75rem] border border-red-200 bg-white px-6 py-16 text-center shadow-[0_12px_30px_rgba(17,30,63,0.06)]"
          >
            <div className="mx-auto flex h-14 w-14 items-center justify-center rounded-full bg-red-50 text-red-600">
              <svg
                width="26"
                height="26"
                viewBox="0 0 24 24"
                fill="none"
                stroke="currentColor"
                strokeWidth="2"
                strokeLinecap="round"
                strokeLinejoin="round"
                aria-hidden="true"
              >
                <circle cx="12" cy="12" r="10" />
                <line x1="12" y1="8" x2="12" y2="12" />
                <line x1="12" y1="16" x2="12.01" y2="16" />
              </svg>
            </div>
            <h2 className="mt-5 text-xl font-bold text-[#111e3f]">
              Gagal memuat daftar proyek
            </h2>
            <p className="mx-auto mt-2 max-w-md text-sm text-red-700">
              {error}
            </p>
            <button
              type="button"
              onClick={loadProjects}
              className="mt-6 inline-flex cursor-pointer items-center gap-2 rounded-full bg-gradient-to-r from-[#004796] to-[#045ec2] px-6 py-3 text-sm font-bold text-white shadow-[0_10px_25px_rgba(0,71,150,0.25)] transition hover:-translate-y-0.5 hover:shadow-lg active:scale-95"
            >
              Coba Lagi
            </button>
          </div>
        ) : projects.length === 0 ? (
          <div className="rounded-[1.75rem] border border-[#dbe4f2] bg-white px-6 py-20 text-center shadow-[0_12px_30px_rgba(17,30,63,0.06)]">
            <div className="mx-auto flex h-16 w-16 items-center justify-center rounded-full bg-[#eef5ff] text-[#004796]">
              <svg
                width="28"
                height="28"
                viewBox="0 0 24 24"
                fill="none"
                stroke="currentColor"
                strokeWidth="2"
                strokeLinecap="round"
                strokeLinejoin="round"
                aria-hidden="true"
              >
                <path d="M3 21V9l9-6 9 6v12" />
                <path d="M9 21v-6h6v6" />
              </svg>
            </div>
            <h2 className="mt-6 text-2xl font-bold">
              Anda belum memiliki proyek pembangunan rumah
            </h2>
            <p className="mx-auto mt-3 max-w-md text-[#64748b]">
              Silakan pergi ke halaman rekomendasi rumah atau katalog dan buat
              proyek Anda dari sana.
            </p>
            <div className="mt-8 flex flex-wrap items-center justify-center gap-4">
              <Link
                href="/ai-planning-based"
                className="inline-flex items-center gap-3 rounded-full bg-gradient-to-r from-[#004796] to-[#045ec2] px-8 py-4 font-bold text-white shadow-[0_10px_25px_rgba(0,71,150,0.3)] transition hover:-translate-y-0.5 hover:shadow-lg active:scale-95"
              >
                Lihat Rekomendasi Rumah
              </Link>
              <Link
                href="/katalog"
                className="inline-flex items-center gap-3 rounded-full border-2 border-[#004796] bg-white px-8 py-4 font-bold text-[#004796] transition hover:-translate-y-0.5 hover:shadow-lg active:scale-95"
              >
                Lihat Katalog
              </Link>
            </div>
          </div>
        ) : (
          <div className="grid gap-6 md:grid-cols-2 xl:grid-cols-3">
            {projects.map((project) => (
              <ProjectCard key={project.id} project={project} />
            ))}
          </div>
        )}
      </div>
    </main>
  );
}
