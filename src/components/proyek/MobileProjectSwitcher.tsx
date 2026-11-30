"use client";

import Link from "next/link";
import { useId, useRef, useState } from "react";
import type { Project } from "@/types/proyek";
import { PROJECT_STATUS_STYLES } from "@/components/proyek/projectStatusStyles";

export default function MobileProjectSwitcher({
  projects,
  currentId,
}: {
  projects: Project[];
  currentId: string | number;
}) {
  const currentProject = projects.find(
    (project) => String(project.id) === String(currentId),
  );
  const dialogRef = useRef<HTMLDialogElement>(null);
  const isClosingRef = useRef(false);
  const closeAnimationRef = useRef<Animation | null>(null);
  const dialogId = useId();
  const [isOpen, setIsOpen] = useState(false);

  const closeDialog = () => {
    const dialog = dialogRef.current;
    if (!dialog?.open || isClosingRef.current) return;

    isClosingRef.current = true;
    const prefersReducedMotion = window.matchMedia(
      "(prefers-reduced-motion: reduce)",
    ).matches;
    const animation = dialog.animate(
      prefersReducedMotion
        ? [{ opacity: 1 }, { opacity: 0 }]
        : [
            { opacity: 1, transform: "translateY(0)" },
            { opacity: 0.8, transform: "translateY(100%)" },
          ],
      {
        duration: prefersReducedMotion ? 100 : 220,
        easing: prefersReducedMotion
          ? "ease-out"
          : "cubic-bezier(0.4, 0, 1, 1)",
        fill: "forwards",
      },
    );
    closeAnimationRef.current = animation;
    animation.onfinish = () => {
      dialog.close();
      animation.cancel();
      closeAnimationRef.current = null;
    };
  };

  return (
    <div className="w-full xl:hidden">
      <button
        type="button"
        aria-haspopup="dialog"
        aria-expanded={isOpen}
        aria-controls={dialogId}
        disabled={!currentProject}
        onClick={() => {
          if (dialogRef.current && !dialogRef.current.open) {
            const dialog = dialogRef.current;
            closeAnimationRef.current?.cancel();
            closeAnimationRef.current = null;
            isClosingRef.current = false;
            dialog.showModal();
            setIsOpen(true);

            const prefersReducedMotion = window.matchMedia(
              "(prefers-reduced-motion: reduce)",
            ).matches;
            dialog.animate(
              prefersReducedMotion
                ? [{ opacity: 0 }, { opacity: 1 }]
                : [
                    { opacity: 0.8, transform: "translateY(100%)" },
                    { opacity: 1, transform: "translateY(0)" },
                  ],
              {
                duration: prefersReducedMotion ? 120 : 320,
                easing: "cubic-bezier(0.16, 1, 0.3, 1)",
              },
            );
          }
        }}
        className="flex min-h-[76px] w-full items-center gap-3 rounded-2xl border border-[#dbe4f2] bg-white px-4 py-3 text-left shadow-[0_8px_20px_rgba(17,30,63,0.05)] transition hover:border-[#b8cce8] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#045ec2] focus-visible:ring-offset-2 disabled:cursor-not-allowed"
      >
        <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-[#eef5ff] text-[#004796]">
          <svg
            width="20"
            height="20"
            viewBox="0 0 24 24"
            fill="none"
            stroke="currentColor"
            strokeWidth="2"
            strokeLinecap="round"
            strokeLinejoin="round"
            aria-hidden="true"
          >
            <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z" />
            <polyline points="9 22 9 12 15 12 15 22" />
          </svg>
        </span>
        <span className="min-w-0 flex-1">
          <span className="block truncate text-sm font-bold text-[#111e3f]">
            {currentProject?.designName ?? "Pilih proyek"}
          </span>
          <span className="mt-1 block truncate text-xs text-[#64748b]">
            {currentProject?.location ?? "Proyek aktif"}
          </span>
        </span>
        <span className="shrink-0 text-right">
          <span className="block text-xs font-semibold text-[#475569]">
            {projects.length} proyek
          </span>
          <svg
            className="ml-auto mt-1 text-[#475569]"
            width="18"
            height="18"
            viewBox="0 0 24 24"
            fill="none"
            stroke="currentColor"
            strokeWidth="2"
            strokeLinecap="round"
            strokeLinejoin="round"
            aria-hidden="true"
          >
            <path d="m6 9 6 6 6-6" />
          </svg>
        </span>
      </button>

      <dialog
        ref={dialogRef}
        id={dialogId}
        aria-labelledby={`${dialogId}-title`}
        onClose={() => {
          closeAnimationRef.current?.cancel();
          closeAnimationRef.current = null;
          isClosingRef.current = false;
          setIsOpen(false);
        }}
        onCancel={(event) => {
          event.preventDefault();
          closeDialog();
        }}
        onClick={(event) => {
          if (event.target === event.currentTarget) {
            closeDialog();
          }
        }}
        className="fixed inset-x-0 bottom-0 top-auto m-0 max-h-[85dvh] w-full max-w-none overflow-hidden rounded-t-[1.5rem] border-0 bg-white p-0 text-[#111e3f] shadow-[0_-12px_30px_rgba(17,30,63,0.12)] backdrop:bg-[#111e3f]/40"
      >
        <div className="flex items-center justify-between border-b border-[#dbe4f2] px-5 py-4">
          <div>
            <h2
              id={`${dialogId}-title`}
              className="text-lg font-bold tracking-[-0.02em]"
            >
              Pilih proyek
            </h2>
            <p className="mt-1 text-sm text-[#64748b]">
              {projects.length} proyek tersedia
            </p>
          </div>
          <button
            type="button"
            onClick={closeDialog}
            aria-label="Tutup daftar proyek"
            className="flex h-11 w-11 shrink-0 items-center justify-center rounded-full text-[#475569] transition hover:bg-[#f1f5f9] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#045ec2]"
          >
            <svg
              width="20"
              height="20"
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              strokeWidth="2"
              strokeLinecap="round"
              strokeLinejoin="round"
              aria-hidden="true"
            >
              <path d="m18 6-12 12M6 6l12 12" />
            </svg>
          </button>
        </div>

        <nav
          aria-label="Daftar proyek"
          className="max-h-[calc(85dvh-5rem)] overflow-y-auto px-4 pb-[max(1rem,env(safe-area-inset-bottom))]"
        >
          <div className="divide-y divide-[#e7edf5]">
            {projects.map((project) => {
              const isActive = String(project.id) === String(currentId);
              const isCompleted = project.status === "Selesai";
              return (
                <Link
                  key={project.id}
                  href={`/proyek/${project.id}`}
                  aria-current={isActive ? "page" : undefined}
                  className={`flex min-h-[76px] items-center gap-3 px-2 py-4 transition focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-inset focus-visible:ring-[#045ec2] ${
                    isCompleted
                      ? "bg-[#ecfdf5] text-[#065f46] hover:bg-[#d1fae5]"
                      : isActive
                        ? "bg-[#eef5ff] font-bold text-[#004796]"
                        : "text-[#475569] hover:bg-[#f1f5f9]"
                  }`}
                >
                  <span className="min-w-0 flex-1">
                    <span className="block truncate font-semibold">
                      {project.designName}
                    </span>
                    <span className="mt-1 block truncate text-xs text-[#64748b]">
                      {project.location}
                    </span>
                  </span>
                  <span
                    className={`shrink-0 rounded-full px-2.5 py-1 text-[10px] font-bold ${
                      PROJECT_STATUS_STYLES[project.status] ||
                      "bg-gray-100 text-gray-700"
                    }`}
                  >
                    {project.status}
                  </span>
                  {isActive && (
                    <svg
                      className={`shrink-0 ${
                        isCompleted ? "text-[#065f46]" : "text-[#004796]"
                      }`}
                      width="18"
                      height="18"
                      viewBox="0 0 24 24"
                      fill="none"
                      stroke="currentColor"
                      strokeWidth="2"
                      strokeLinecap="round"
                      strokeLinejoin="round"
                      aria-hidden="true"
                    >
                      <path d="m5 12 4 4L19 6" />
                    </svg>
                  )}
                </Link>
              );
            })}
          </div>
        </nav>
      </dialog>
    </div>
  );
}
