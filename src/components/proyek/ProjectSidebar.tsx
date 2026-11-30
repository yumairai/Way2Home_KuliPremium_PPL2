import Link from "next/link";
import type { Project } from "@/types/proyek";
import MobileProjectSwitcher from "@/components/proyek/MobileProjectSwitcher";
import { PROJECT_STATUS_STYLES } from "@/components/proyek/projectStatusStyles";

export default function ProjectSidebar({
  projects,
  currentId,
}: {
  projects: Project[];
  currentId: string | number;
}) {
  return (
    <>
      <MobileProjectSwitcher projects={projects} currentId={currentId} />
      <aside className="hidden w-full shrink-0 xl:block xl:w-80">
        <div className="rounded-[1.5rem] border border-[#dbe4f2] bg-white p-6 shadow-[0_12px_30px_rgba(17,30,63,0.06)] xl:sticky xl:top-28">
          <h2 className="text-sm font-bold uppercase tracking-wider text-[#475569]">
            List Proyek
          </h2>
          <div className="mt-4 flex flex-col gap-2">
            {projects.length === 0 ? (
              <p className="py-6 text-center text-sm text-[#64748b]">
                Tidak ada proyek
              </p>
            ) : (
              projects.map((item) => {
                const isActive = String(item.id) === String(currentId);
                const isCompleted = item.status === "Selesai";
                return (
                  <Link
                    key={item.id}
                    href={`/proyek/${item.id}`}
                    className={`flex items-center gap-3 rounded-xl px-4 py-3 transition ${
                      isCompleted
                        ? "bg-[#ecfdf5] text-[#065f46] hover:bg-[#d1fae5]"
                        : isActive
                          ? "bg-[#eef5ff] font-bold text-[#004796]"
                          : "text-[#475569] hover:bg-[#f1f5f9]"
                    }`}
                  >
                    <svg
                      width="18"
                      height="18"
                      viewBox="0 0 24 24"
                      fill="none"
                      stroke="currentColor"
                      strokeWidth="2"
                      strokeLinecap="round"
                      strokeLinejoin="round"
                      className="shrink-0 text-[#004796]"
                    >
                      <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z" />
                      <polyline points="9 22 9 12 15 12 15 22" />
                    </svg>
                    <div className="min-w-0 flex-1">
                      <p className="truncate font-semibold">
                        {item.designName}
                      </p>
                      <p className="truncate text-xs text-[#64748b]">
                        {item.location}
                      </p>
                    </div>
                    <span
                      className={`shrink-0 rounded-full px-2 py-0.5 text-[10px] font-bold ${
                        PROJECT_STATUS_STYLES[item.status] ||
                        "bg-gray-100 text-gray-700"
                      }`}
                    >
                      {item.status}
                    </span>
                  </Link>
                );
              })
            )}
          </div>
        </div>
      </aside>
    </>
  );
}
