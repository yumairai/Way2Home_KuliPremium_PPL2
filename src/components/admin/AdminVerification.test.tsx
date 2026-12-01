import { cleanup, render, screen } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { createAdminTestState } from "@/data/admin-test";
import type { VerificationRequest } from "@/data/admin-verification";
import { useAdminTestMode } from "@/hooks/useAdminTestMode";
import AdminVerification from "./AdminVerification";

vi.mock("@/hooks/useAdminTestMode", () => ({
  useAdminTestMode: vi.fn(),
}));
vi.mock("@/utils/demo-auth", () => ({
  useDemoRole: () => null,
}));
vi.mock("@/utils/admin-badge-counts", () => ({
  refreshAdminBadgeCounts: vi.fn(),
}));

const signedImageUrl =
  "https://supabase.example/storage/v1/object/sign/project-documents/project-1/ktp.jpg?token=image";
const signedPdfUrl =
  "https://supabase.example/storage/v1/object/sign/project-documents/project-1/imb.pdf?token=pdf";

const realRequest: VerificationRequest = {
  id: "project-1",
  applicant: "Customer Example",
  email: "customer@example.com",
  submittedAt: "1 Des 2026",
  adminNote: "",
  house: {
    slug: "house-1",
    name: "Rumah Contoh",
    style: "Modern",
    location: "Bandung",
    landArea: 100,
    buildingArea: 80,
    bedrooms: 3,
    floors: 1,
    estimatedCost: 500_000_000,
    estimatedDuration: 6,
    description: "Desain rumah contoh.",
    highlights: [],
    image: "/images/katalog/house-dummy1.webp",
  },
  documents: [
    {
      id: "doc-image",
      name: "KTP Pemilik",
      status: "Menunggu",
      kind: "image",
      fileName: "ktp.jpg",
      dataUrl: signedImageUrl,
    },
    {
      id: "doc-pdf",
      name: "IMB/PBG",
      status: "Menunggu",
      kind: "pdf",
      fileName: "imb.pdf",
      dataUrl: signedPdfUrl,
    },
  ],
};

const useAdminTestModeMock = vi.mocked(useAdminTestMode);

describe("AdminVerification document previews", () => {
  beforeEach(() => {
    useAdminTestModeMock.mockReturnValue({
      active: false,
      ready: true,
      state: null,
      setState: vi.fn(),
      reset: vi.fn(),
      userId: null,
    });
  });

  afterEach(() => {
    cleanup();
    vi.unstubAllGlobals();
    vi.clearAllMocks();
  });

  it("uses backend signed URLs for customer image and PDF previews", async () => {
    const fetchMock = vi.fn().mockResolvedValue({
      ok: true,
      json: async () => ({ requests: [realRequest] }),
    });
    vi.stubGlobal("fetch", fetchMock);
    const user = userEvent.setup();

    render(<AdminVerification />);
    await user.click((await screen.findAllByRole("button", { name: "Review" }))[0]);

    expect(
      screen.getByRole("img", { name: "Pratinjau: KTP Pemilik" }),
    ).toHaveAttribute("src", signedImageUrl);

    await user.click(screen.getByRole("button", { name: /IMB\/PBG/ }));
    expect(screen.getByTitle("Pratinjau IMB/PBG")).toHaveAttribute(
      "src",
      signedPdfUrl,
    );
  });

  it("sends review decisions to the API for a non-testing admin", async () => {
    const request = {
      ...realRequest,
      documents: [realRequest.documents[0]],
    };
    const fetchMock = vi
      .fn()
      .mockResolvedValueOnce({
        ok: true,
        json: async () => ({ requests: [request] }),
      })
      .mockResolvedValueOnce({
        ok: true,
        json: async () => ({ success: true }),
      });
    vi.stubGlobal("fetch", fetchMock);
    const user = userEvent.setup();

    render(<AdminVerification />);
    await user.click((await screen.findAllByRole("button", { name: "Review" }))[0]);
    await user.click(screen.getByRole("button", { name: "Setujui berkas ini" }));
    await user.click(screen.getByRole("button", { name: "Simpan hasil review" }));

    expect(await screen.findByRole("button", { name: "Tersimpan" })).toBeInTheDocument();
    expect(fetchMock).toHaveBeenNthCalledWith(
      2,
      "/api/admin/document-verification/project-1",
      expect.objectContaining({
        method: "PATCH",
        body: JSON.stringify({
          decisions: [{ id: "doc-image", status: "Disetujui" }],
          adminNote: "",
        }),
      }),
    );
  });

  it("keeps dummy asset URLs for the admin testing account", async () => {
    const testState = createAdminTestState();
    useAdminTestModeMock.mockReturnValue({
      active: true,
      ready: true,
      state: testState,
      setState: vi.fn(),
      reset: vi.fn(),
      userId: "test-admin",
    });
    const fetchMock = vi.fn();
    vi.stubGlobal("fetch", fetchMock);
    const user = userEvent.setup();

    render(<AdminVerification />);
    const reviewButtons = await screen.findAllByRole("button", {
      name: "Review",
    });
    await user.click(reviewButtons[0]);

    expect(
      screen.getByRole("img", { name: "Pratinjau: Sertifikat Tanah" }),
    ).toHaveAttribute(
      "src",
      "/test-assets/documents/sertifikat-tanah-dummy.png",
    );
    expect(fetchMock).not.toHaveBeenCalled();
  });
});
