# Rencana & Hasil Audit Integration Testing — Way2Home

Dokumen ini berisi hasil audit menyeluruh terhadap kondisi pengujian, API routes, service layer, skema & kebijakan RLS database, serta lingkungan eksekusi (**Supabase Testing** terpisah dari production) sebagai acuan implementasi **Integration Testing** nyata pada repository **Way2Home**.

---

## 1. Ringkasan Kondisi Testing Saat Ini

### A. Unit & Component Testing (Vitest)
Konfigurasi aktif di `vitest.config.ts` menjalankan `environment: "jsdom"`, `include: ["src/**/*.{test,spec}.{ts,tsx}"]`, `exclude: ["e2e/**", "node_modules/**"]`, serta meng-alias modul `server-only` ke `src/test/server-only.ts`. Total terdapat **24 file test Vitest** yang terbagi menjadi dua kelompok:

1. **Test Logika Murni / Fixture (11 file — tanpa mock jaringan/DB):**
   - `src/utils/format.test.ts`
   - `src/utils/test-display-name.test.ts`
   - `src/data/stage-template.test.ts`
   - `src/data/project-tracking.test.ts`
   - `src/data/admin-test.test.ts`
   - `src/data/pengawas-test.test.ts`
   - `src/services/recommendation.service.test.ts`
   - `src/services/project.service.test.ts` (hanya menguji fungsi pure: `validateBudget`, `sanitizeFileName`, `getAndValidateExtension`, `validateFile`)
   - `src/services/stage.service.test.ts` (hanya menguji fungsi pure: `normalizeStageRows`, `calculateOfficialProgress`, `findCurrentStage`)
   - `src/services/ai-kendala.service.test.ts` (hanya menguji fungsi rule-based `analyzeCostRisk`)
   - `src/test/example.test.ts`

2. **Test dengan Mock (`vi.mock` / `vi.fn` / `vi.stubGlobal`, 13 file):**
   - `src/components/admin/AdminVerification.test.tsx` (mock `fetch`, `useAdminTestMode`, `useDemoRole`, `refreshAdminBadgeCounts`)
   - `src/utils/midtrans-payment.test.ts` (mock global `fetch` untuk `/api/projects/[id]/pay/verify`)
   - `src/services/access.service.test.ts` (mock `SupabaseClient`)
   - `src/services/admin-verification.service.test.ts` (mock `SupabaseClient`)
   - `src/services/allocation.service.test.ts` (mock `SupabaseClient`)
   - `src/services/auth.service.test.ts` (mock `@/utils/supabase/client`)
   - `src/services/design.service.test.ts` (mock `SupabaseClient`)
   - `src/services/mandor-verification.service.test.ts` (mock `SupabaseClient`)
   - `src/services/mandor.service.test.ts` (mock `SupabaseClient`)
   - `src/services/notification.service.test.ts` (mock `@/utils/supabase/admin` & `@/services/email.service`)
   - `src/services/progress.service.test.ts` (mock `SupabaseClient`)
   - `src/services/subtask-seeding.service.test.ts` (mock `@/utils/supabase/admin` & `SupabaseClient`)
   - `src/services/supervisor.service.test.ts` (mock `SupabaseClient`)

### B. End-to-End Testing (Playwright)
Konfigurasi di `playwright.config.ts` menjalankan `npm run dev` pada `http://localhost:3000` dengan `testDir: "./e2e"`, `workers: 1`. Saat ini terdapat **7 spec file**:

- **Masih menggunakan Mock / Demo Session (`sessionStorage` / `page.route`):**
  - `e2e/02-catalog-recommendation.spec.ts` — mock `**/api/designs*` via `page.route`.
  - `e2e/04-admin-portal.spec.ts` — memakai `setDemoSession("admin")` (`way2home-demo-role`) + mock `**/api/admin/mandor-verification*`.
  - `e2e/05-supervisor-mandor-portal.spec.ts` — memakai `setDemoSession("pengawas" | "mandor")` + mock `**/api/mandor/*`.
  - `e2e/06-payment-midtrans-mock.spec.ts` — mock `snap.js`, `**/api/projects/*/pay`, dan `**/api/projects/*/pay/verify`.
- **Pengujian UI Dasar / Belum Menyentuh Persistensi DB:**
  - `e2e/01-auth-access.spec.ts` — validasi form login/register, login akun demo `admin@way2home.test` / `pengawas@way2home.test` / `mandor@way2home.test`, serta redirect `/admin`, `/pengawas`, `/mandor` saat belum login.
  - `e2e/03-customer-project-journey.spec.ts` — hanya mengecek redirect ke `/login` untuk `/proyek*` dan penolakan `POST /api/projects` tanpa auth.
- **Sudah Menguji Endpoint Nyata (belum ada verifikasi DB & cleanup):**
  - `e2e/10-api-role-security.spec.ts` — login via UI dengan `TEST_*_EMAIL`/`TEST_*_PASSWORD`, lalu mengecek HTTP status `200`/`403` ke `/api/admin/dashboard`, `/api/pengawas/mandors`, dan `/api/mandor/projects`.

### C. Kondisi Environment & Pemisahan Supabase Testing vs Production
Hasil pemeriksaan berkas environment di workspace:
- **`.env.local` (aktif):** mengarah ke `https://ekbfpduygmshzkbktpjj.supabase.co` (**Supabase Testing**), dengan `NEXT_PUBLIC_SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY`, `NEXT_PUBLIC_MIDTRANS_CLIENT_KEY`, `MIDTRANS_SERVER_KEY`, `BREVO_API_KEY`, dan `NEXT_PUBLIC_APP_URL=http://localhost:3000` sudah terisi; `CRON_SECRET` masih kosong; `AI_SERVICE_URL` belum di-set (aplikasi fallback ke `http://127.0.0.1:8000`).
- **`.env.production.backup`:** mengarah ke `https://oiqbpbheyrsekrlyenyv.supabase.co` (**Supabase Production**).
- **Temuan penting pada CLI config:** `supabase/.temp/project-ref` masih berisi `oiqbpbheyrsekrlyenyv` (ref production). Jangan menjalankan perintah Supabase CLI (`supabase db push`, `supabase link`) sebelum memastikan project ref ditautkan ke `ekbfpduygmshzkbktpjj`.

---

## 2. Daftar Test yang Dapat Digunakan Kembali

1. **Seluruh 24 file Vitest eksisting (`npm run test:run`)**: tetap dipertahankan sebagai lapisan *unit & component testing* cepat (tanpa koneksi DB), tidak perlu dihapus atau diubah.
2. **Pola RBAC check pada `e2e/10-api-role-security.spec.ts`**: konsep pengujian lintas role (`200` vs `403`) dapat diadaptasi/diperluas ke suite integration testing untuk mencakup keempat role (`customer`, `admin`, `pengawas`, `mandor`) serta isolasi data antar-customer.
3. **Aset uji fisik yang sudah tersedia di repository**:
   - Dokumen uji: `public/test-assets/documents/` (`sertifikat-tanah-dummy.png`, `ktp-dummy.png`, `imb-dummy.jpg`, `surat-kuasa-dummy.png`).
   - Tanda tangan uji: `public/test-assets/signatures/pengawas-signature.png`.
4. **Konsep pure helper testing (`recommendation.service.test.ts`, `project.service.test.ts`, `stage.service.test.ts`, `ai-kendala.service.test.ts`)**: tetap digunakan sebagai baseline ekspektasi perhitungan saat memverifikasi hasil persistensi database pada integration test.

---

## 3. Daftar Test yang Perlu Dikembangkan (Per Tahap & Fitur Aktual)

Seluruh skenario berikut mengikuti pola **Arrange → Act → Assert → Cleanup**, memanggil endpoint/service aktual menggunakan sesi Auth nyata, serta memverifikasi **HTTP response DAN perubahan row/storage langsung di Supabase Testing**.

### Tahap A — Authentication dan Role Management
- **Login masing-masing role** (`customer-test@way2home.test`, `admin-test@way2home.test`, `pengawas-test@way2home.test`, `mandor-test@way2home.test`, password `testing123`) melalui Supabase Auth nyata (`signInWithPassword` / cookie session SSR).
- **Session persistence**: request berurutan dengan session cookie tetap terautentikasi sebagai user & role terkait di `profiles`.
- **Unauthorized access**: request tanpa cookie ke endpoint terproteksi (`/api/projects`, `/api/admin/dashboard`, `/api/pengawas/mandors`, `/api/mandor/projects`, `/api/recommendations`) mengembalikan `401`.
- **Role-based access control (RBAC)**:
  - `customer` ditolak (`403`) pada `/api/admin/*`, `/api/pengawas/*`, `/api/mandor/*`.
  - `admin`, `pengawas`, `mandor` ditolak (`403`) pada endpoint milik role lain termasuk `POST /api/projects` (khusus `customer`).
- **Data isolation antar pengguna**: customer A tidak dapat mengakses `GET /api/projects/[id]`, `POST /api/projects/[id]/documents/[docId]/signed-url`, atau `POST /api/projects/[id]/resolutions/[resolutionId]/decision` untuk proyek milik customer lain (status `404`/`403` dan RLS mengembalikan 0 baris).

### Tahap B — Customer Project Journey
- **Membuat & submit proyek (`POST /api/projects`)**:
  - Validasi input (`400` jika `designSlug` kosong, `404` jika desain tidak ditemukan, `422` jika `alamat` kosong / `budget < estimasi_biaya` / file wajib kurang atau format salah).
  - Submit valid dengan `FormData` (`designSlug`, `alamat`, `budget`, dan file `sertifikat_tanah`, `ktp_pemilik`, `imb_pbg`, opsional `surat_kuasa`).
- **Verifikasi Database & Storage**:
  - Row baru tercipta di `projects` dengan `customer_id`, `design_id`, `alamat_proyek`, `budget_proyek`, dan `status` berpindah dari `draft` menjadi `verifikasi_dokumen` lewat RPC `submit_project(pid)`.
  - Row tercipta di `project_documents` (`jenis_dokumen`, `nama_dokumen`, `url`, `uploaded_by`, `ukuran_bytes`, `mime_type`, `review_status = 'pending'`).
  - File fisik benar-benar ada di bucket Supabase Storage `project-documents` dan `GET/POST /api/projects/[id]/documents/[docId]/signed-url` menghasilkan signed URL valid.
- **Pembatalan proyek (`DELETE /api/projects/[id]` atau `cancelProject`)**: membersihkan row + file storage ketika masih dalam status cancellable.

### Tahap C — Admin Verification
- **Melihat antrean pengajuan (`GET /api/admin/document-verification`)**: hanya bisa diakses `admin`, memuat proyek berstatus `verifikasi_dokumen` / `revisi_dokumen` beserta dokumennya.
- **Menyetujui dokumen (`PATCH /api/admin/document-verification/[id]`)**: semua dokumen diberi `Disetujui` → cek `project_documents.review_status = 'approved'` dan `projects.status` berubah menjadi `'alokasi_mandor_pengawas'`.
- **Menolak dokumen (`PATCH /api/admin/document-verification/[id]`)**: minimal 1 dokumen `Ditolak` dengan `adminNote` → cek `project_documents.review_status = 'rejected'`, `catatan`, serta `projects.status` berubah menjadi `'revisi_dokumen'`.

### Tahap D — Admin Allocation & Mandor Verification
- **Verifikasi Mandor**:
  - Registrasi calon mandor (`POST /api/mandor/register` dengan PDF CV valid) → row `profiles` (`role='mandor'`), `mandor_profiles` (`status='pending'`), dan CV di storage.
  - Keputusan Admin (`PATCH /api/admin/mandor-verification/[id]` dengan `decision: "approve" | "reject"`, wajib `reason` saat reject) → verifikasi `mandor_profiles.status`, `verified_by`, `verified_at`, `catatan_verifikasi`. Implementasi penolakan saat ini menghapus CV, profil, dan akun Auth agar calon dapat mendaftar ulang, bukan mempertahankan row berstatus `rejected`.
- **Alokasi Pengawas oleh Admin**:
  - *Catatan implementasi aktual:* Alokasi Pengawas dijalankan melalui `assignPengawasToProject(supabase, projectId, pengawasId)` (client/server Supabase terautentikasi Admin ke tabel `projects`) diikuti `POST /api/projects/[id]/team-notifications` (`event: "admin-assignment"`).
  - Uji update `projects.pengawas_id` pada status `'alokasi_mandor_pengawas'`, pencegahan pengalokasian ulang (`409`), pencegahan penugasan pengawas yang sedang memegang proyek aktif lain, serta verifikasi notifikasi di tabel `notifications`.
- **Alokasi Mandor oleh Pengawas (`POST /api/pengawas/projects/[id]/mandors`)**:
  - Menugaskan mandor terverifikasi → mandor `pending`/tidak tersedia ditolak; cek row di `project_mandors` (`project_id`, `mandor_id`, `assigned_by`).
  - Finalisasi tim (`finalizeProjectStaffing` + `POST /api/projects/[id]/team-notifications` dengan `event: "staffing-finalized"`) → status proyek berpindah ke `'finalisasi_kontrak'`, trigger database membuat row di `contracts` (`status = 'draft'`).

### Tahap E — Supervisor dan Mandor
- **Pengawas melihat proyek & mengatur tahapan**:
  - `GET /api/pengawas/projects/[id]` & `GET /api/pengawas/mandors`.
  - `POST /api/pengawas/projects/[id]/stages` (baik `{ template: true }` untuk 6 tahap / 24 subtask maupun `stages` manual; penolakan `409` jika tahapan sudah ada). Verifikasi row `project_stages` & `project_subtasks`.
  - `POST /api/pengawas/projects/[id]/documentation` dan `POST /api/pengawas/projects/[id]/updates` → verifikasi `progress_documentation` & `project_updates`.
- **Mandor melihat penugasan, mengirim progres & kendala**:
  - `GET /api/mandor/projects` & `GET /api/mandor/projects/[id]` (hanya proyek di `project_mandors`).
  - `POST /api/mandor/projects/[id]/progress` → row baru di `progress_reports` berstatus `pending` (`Menunggu`), **belum** mengubah `project_subtasks.selesai` atau progres resmi.
  - `POST /api/mandor/projects/[id]/notes` → row di `foreman_notes`.
  - `POST /api/mandor/projects/[id]/kendala` → row baru di `kendala` dengan `status = 'reported'`.

### Tahap F — Progress dan Issue Resolution
- **Verifikasi laporan progress (`PATCH /api/pengawas/reports/[id]`)**:
  - `decision: "Disetujui"` → `progress_reports.status = 'verified'`, `project_subtasks.selesai = true`, `project_stages.progress_percentage` terupdate, progres keseluruhan (`get_project_overall_progress` / `getProjectProgress`) naik sesuai bobot, dan notifikasi tercatat di `notifications`.
  - `decision: "Perlu revisi"` dengan `feedback` → `progress_reports.status = 'rejected'`, `project_subtasks.selesai` tetap `false`.
- **Pengelolaan kendala & resolusi**:
  - `PUT /api/pengawas/kendala/[id]/resolution` → membuat/memperbarui row di `issue_resolutions`, menambah `resolution_discussions`, dan mengupdate `kendala.status` (`reviewed`/`resolved`) serta `tindak_lanjut`.
  - `POST /api/projects/[id]/resolutions/[resolutionId]/decision` sebagai Customer (`approve` atau `reject` dengan `feedback >= 5` karakter) → verifikasi sinkronisasi `issue_resolutions.status` (`Ditindaklanjuti` / `Diskusi dengan pengawas`), `umpan_balik_customer`, dan row baru di `resolution_discussions`.

### Tahap G — AI Integration
- **Rekomendasi Desain (`POST /api/recommendations`)**: autentikasi customer valid, query nyata ke tabel `designs` dan `design_location_scores`, validasi respons ranking & fallback lokasi.
- **Analisis Kendala AI (`POST /api/pengawas/kendala/[id]/ai-analysis`)**:
  - Akses hanya untuk Pengawas yang ditugaskan; role selain Pengawas ditolak `403`, sedangkan proyek yang tidak terlihat akibat RLS dikembalikan sebagai `404`.
  - Saat FastAPI AI Service aktif (`AI_SERVICE_URL` merespons `POST /predict`): verifikasi hasil ML (`risk_level` `HIGH|MEDIUM|LOW`, `metrics.delay_estimate_days` non-negatif) tergabung dengan rule-based `overbudget_risk`, `cost_notes`, `checklist_factors`, dan `recommended_options`.
  - **Fallback handling**: saat `AI_SERVICE_URL` tidak terjangkau (port mati / timeout), endpoint tetap mengembalikan `200` dengan hasil fallback yang valid tanpa error 500.

### Tahap H — Contract dan Payment
- **Penandatanganan Kontrak Digital**:
  - Pengawas: `POST /api/pengawas/projects/[id]/contract-signature` (PNG base64 valid) → file tersimpan di bucket `contract-signatures`, RPC `sign_supervisor_contract` mengisi `signed_pengawas_at`, `signed_pengawas_signature_path`, dan `contracts.status = 'menunggu_ttd'`.
  - Customer: `POST /api/projects/[id]/contract-signature` (`consent: true`, PNG base64 valid) → file tersimpan di bucket `contract-signatures`, `seedProjectSubtasks` menyiapkan `project_stages` & `project_subtasks` secara idempoten, RPC `sign_project_contract` mengubah `contracts.status = 'aktif'`, membuat jadwal `payment_stages`, dan mengubah `projects.status = 'pembayaran_dp'`.
- **Pembayaran & Midtrans Sandbox**:
  - `POST /api/projects/[id]/pay` dengan `payment_stage_id` DP (`urutan = 0`) → memanggil Midtrans Sandbox (`https://app.sandbox.midtrans.com/snap/v1/transactions`) dan mengembalikan `token`, `redirect_url`, `order_id` (`W2H-{stageId}-{ts}`). Validasi penolakan jika urutan pembayaran dilompati (`409`) atau UUID invalid (`400`).
  - `POST /api/midtrans/notification` (dengan signature SHA-512 valid dari `MIDTRANS_SERVER_KEY`):
    - Uji penolakan `403` untuk signature palsu dan `400` untuk `gross_amount` tidak cocok.
    - Uji `transaction_status: "settlement"` (dan `"capture"` + `fraud_status: "accept"`): mengubah `payment_stages.status = 'lunas'`, `tanggal_bayar` terisi, dan bila `urutan = 0`, `projects.status` berubah dari `'pembayaran_dp'` menjadi `'berjalan'`.
    - **Idempotency**: mengirim ulang notifikasi settlement yang sama untuk stage yang sudah `'lunas'` tetap mengembalikan `200 OK` tanpa error dan tanpa mengubah state/menggandakan efek samping.
  - `POST /api/projects/[id]/pay/verify`: memeriksa status ke Midtrans Sandbox atau mengembalikan `{ paid: true, transaction_status: "settlement" }` bila sudah lunas di DB.

### Tahap I — Database dan RLS
- Uji langsung menggunakan client Supabase berautentikasi user (non-service-role):
  - **Isolasi user**: `customer` A tidak bisa `SELECT`/`UPDATE`/`DELETE` proyek milik `customer` B; `mandor` tidak bisa membaca proyek yang tidak terdaftar di `project_mandors`; `pengawas` hanya melihat/mengubah proyek yang `pengawas_id = auth.uid()`.
  - **Test-mode isolation**: verifikasi helper `is_test_user()`, `profile_mode_matches()`, dan `project_mode_matches()` memastikan user `is_test_user = false` tidak bisa membaca data `is_test_user = true` (dan sebaliknya).
  - **Proteksi privilege**: user terautentikasi biasa tidak bisa mengubah kolom `profiles.is_test_user` (diblokir `REVOKE UPDATE (is_test_user)` pada migrasi `023`) dan `anon` tidak bisa memanggil RPC terproteksi (migrasi `033`).
  - **Foreign key, CHECK constraint, dan Trigger**: verifikasi constraint FK `project_documents -> projects`, trigger pembuatan `contracts` saat masuk `finalisasi_kontrak`, RPC pembuatan `payment_stages` saat Customer menandatangani kontrak, serta konsistensi `get_project_overall_progress(pid)`.

---

## 4. Rekomendasi Struktur Integration Test

Agar terpisah rapi dari unit test `jsdom` (Vitest eksisting) dan E2E browser UI (Playwright), disarankan struktur berikut:

```text
way2home/
├── vitest.config.ts                      # Khusus unit/component test (jsdom, src/**/*.test.*)
├── vitest.integration.config.ts          # Khusus integration test (node, tests/integration/**/*.int.test.ts)
└── tests/
    └── integration/
        ├── setup/
        │   ├── env.ts                    # Validasi guard: tolak run jika URL mengarah ke production!
        │   ├── supabase-clients.ts       # Service-role admin client (setup/assert/cleanup) + anon/auth helper
        │   ├── auth-session.ts           # Login nyata via Supabase Auth & manajemen cookie HTTP untuk fetch API
        │   ├── api-client.ts             # Helper HTTP fetch ke Next.js server dengan session cookie user
        │   └── cleanup.ts                # Tracker & cleanup berurutan (storage files -> child tables -> projects)
        ├── fixtures/
        │   └── assets.ts                 # Loader file dummy dari public/test-assets/
        ├── 01-auth-and-rbac.int.test.ts
        ├── 02-customer-project-journey.int.test.ts
        ├── 03-admin-verification.int.test.ts
        ├── 04-admin-and-pengawas-allocation.int.test.ts
        ├── 05-supervisor-mandor-progress.int.test.ts
        ├── 06-progress-and-issue-resolution.int.test.ts
        ├── 07-recommendation-and-ai.int.test.ts
        ├── 08-contract-and-midtrans.int.test.ts
        └── 09-database-rls-and-constraints.int.test.ts
```

### Prinsip Desain Teknis
1. **Production Guard Wajib di `setup/env.ts`**:
   - Membaca `.env.local` (atau `.env.test`), memverifikasi `NEXT_PUBLIC_SUPABASE_URL` **bukan** host production (`oiqbpbheyrsekrlyenyv.supabase.co`), dan memverifikasi `SUPABASE_SERVICE_ROLE_KEY` hanya tersedia di proses Node test runner.
2. **Eksekusi Berurutan (Sequential)**:
   - Gunakan `fileParallelism: false` pada `vitest.integration.config.ts` karena aturan bisnis membatasi 1 pengawas aktif hanya memegang 1 proyek aktif dalam satu waktu (`assignPengawasToProject`), dan semua test berbagi akun pengawas/mandor testing.
3. **Cleanup Deterministik (`try / finally` atau `afterEach`)**:
   - Setiap test mendaftarkan `projectId`, `userId` (bila membuat calon mandor/customer baru), serta daftar path di Storage (`project-documents`, `contract-signatures`, dll.) ke registry cleanup.
   - Cleanup menghapus file Storage lalu menghapus row DB dengan service-role client secara aman bahkan ketika assertion gagal. **Jangan pernah menghapus baris yang tidak dibuat oleh test.**
4. **Script di `package.json`**:
   - Tambah `"test:integration": "vitest run --config vitest.integration.config.ts"` tanpa mengubah `test:run`, `test:coverage`, maupun `test:e2e`.

---

## 5. Risiko dan Prasyarat yang Belum Terpenuhi

Berikut temuan kritis hasil audit kode dan environment yang perlu diselesaikan/diperhatikan **sebelum** menjalankan integration test:

1. **Verifikasi Kesiapan Akun Testing di Supabase Testing (`ekbfpduygmshzkbktpjj`)**
   - Di migrasi lama (`031_test_seed_data.sql`) dan `test-display-name.ts`, akun yang terdokumentasi memakai pola `*-testing-1@way2home.test` / `admin-testing@way2home.test`, sedangkan akun yang disiapkan saat ini adalah:
     - `customer-test@way2home.test`
     - `pengawas-test@way2home.test`
     - `mandor-test@way2home.test`
     - `admin-test@way2home.test`
     (password: `testing123`).
   - **Prasyarat**: Keempat akun harus dipastikan ada di `auth.users` & `public.profiles` pada Supabase Testing dengan `role` masing-masing, `pengawas_profiles` (`aktif = true`) untuk `pengawas-test`, dan `mandor_profiles` (`status = 'approved'`) untuk `mandor-test`.

2. **Dampak Kritis Flag `is_test_user` terhadap `POST /api/projects` & RLS (`025`–`040`)**
   - **Temuan pada RLS**: Policy `project_mode_matches()` mengharuskan `is_test_user` pemilik proyek **sama persis** dengan `is_test_user` Admin/Pengawas/Mandor agar proyek bisa dilihat/diverifikasi/dialokasikan. Artinya, keempat akun `*-test@way2home.test` wajib memiliki nilai `is_test_user` yang **seragam** (semuanya `false` atau semuanya `true`).
   - **Temuan pada `POST /api/projects` (`src/services/test-automation.service.ts`)**: Jika akun customer memiliki `is_test_user = true`, maka `POST /api/projects` langsung menjalankan `automateTestProjectSubmission()` yang secara otomatis menyetujui dokumen, mengalokasikan pengawas & mandor, serta memajukan status proyek ke `finalisasi_kontrak`. Hal itu akan **melewati** alur nyata Tahap C (Verifikasi Dokumen Admin) dan Tahap D (Alokasi Pengawas/Mandor).
   - **Rekomendasi**: Pada database Supabase Testing (yang memang terpisah dari production), set `is_test_user = false` untuk keempat akun `*-test@way2home.test` agar seluruh alur end-to-end (dari `verifikasi_dokumen` → Admin review → Alokasi → Kontrak → Pembayaran → Tracking) berjalan murni tanpa shortcut otomatisasi.

3. **Sisa Proyek Aktif Mengunci Alokasi Pengawas**
   - `assignPengawasToProject()` (`src/services/allocation.service.ts:326-343`) menolak alokasi jika `pengawas-test@way2home.test` masih terikat pada proyek berstatus selain `'selesai'` atau `'batal'`. Jika run test sebelumnya gagal sebelum cleanup, run berikutnya pada Tahap D akan gagal `409`. Perlu *pre-check/cleanup* atau pembersihan state proyek milik akun test sebelum suite dimulai.

4. **Observasi Celah Keamanan Endpoint (`approve-progress` & `complete`)**
   - Hasil audit menunjukkan `POST /api/projects/[id]/approve-progress` dan `POST /api/projects/[id]/complete` saat ini hanya memeriksa `supabase.auth.getUser()` lalu memakai `createAdminClient()` tanpa memvalidasi role maupun `pengawas_id` proyek. Hal ini perlu dicatat dalam laporan pengujian keamanan/otorisasi (tanpa langsung mengubah business logic sebelum persetujuan).

5. **Ketersediaan Layanan Eksternal (AI Service, Midtrans Sandbox, Brevo Email)**
   - **AI Service**: FastAPI service (`ai-service/src/main.py`) perlu dijalankan lokal pada `http://127.0.0.1:8000` (atau set `AI_SERVICE_URL`) agar skenario prediksi ML nyata (bukan fallback) dapat diuji, lalu dimatikan/diarahkan ke port kosong pada skenario uji fallback.
   - **Midtrans Sandbox**: Membutuhkan konektivitas internet dari test runner / server Next.js ke `app.sandbox.midtrans.com` dan `api.sandbox.midtrans.com` serta `MIDTRANS_SERVER_KEY` sandbox yang aktif.
   - **Brevo Email (`BREVO_API_KEY`)**: Notifikasi ke alamat `@way2home.test` berpotensi memicu pengiriman email aktual ke domain dummy; perlu dipantau agar tidak memengaruhi kuota/reputasi sender sandbox Brevo (mayoritas pemanggilan notifikasi berjalan *fire-and-forget*).

6. **Risiko `supabase/.temp/project-ref` Mengarah ke Production**
   - File `supabase/.temp/project-ref` saat ini masih menunjuk ke `oiqbpbheyrsekrlyenyv` (production). Jika memerlukan migrasi atau sinkronisasi schema ke testing (`ekbfpduygmshzkbktpjj`), wajib melakukan `supabase link --project-ref ekbfpduygmshzkbktpjj` terlebih dahulu.

7. **Prasyarat Server Next.js Aktif & Data Master Desain**
   - Integration test terhadap Next.js API Routes memerlukan instance aplikasi berjalan (mis. `npm run dev` atau `npm run start` di `http://localhost:3000`) serta minimal 1 row aktif di tabel `designs` (dan `design_location_scores`) pada Supabase Testing.

---

## 6. Status Implementasi Tahap B

Suite `tests/integration/02-customer-project-journey.int.test.ts` sekarang mencakup validasi input proyek, submit dengan dokumen, pemeriksaan row database dan file Storage, akses signed URL, serta pembatalan proyek. Test memakai customer sementara dengan `is_test_user = false` dan menghapus user/proyek fixture melalui cleanup.

Status yang disimpan RPC `submit_project` adalah `verifikasi_dokumen`; response service juga diselaraskan agar mengembalikan status tersebut.

**Prasyarat Supabase Testing yang ditemukan saat validasi:** bucket private `project-documents` sebelumnya tidak ada dan telah dibuat pada project testing yang dikonfigurasi. Setelah bucket tersedia, upload dari customer tetap ditolak oleh Storage RLS (`new row violates row-level security policy`). Pastikan policy `project_docs_storage_insert` dan policy terkait pada `supabase/032_test_isolation_storage.sql` sudah diterapkan ke Supabase Testing sebelum menjalankan ulang seluruh Tahap B. Jangan menerapkan perubahan ini melalui Supabase CLI selama `supabase/.temp/project-ref` masih menunjuk ke production.

---

## 7. Implementasi Tahap C-D

- `tests/integration/03-admin-verification.int.test.ts` mencakup antrean admin, pembatasan akses role, persetujuan semua dokumen, penolakan dengan catatan, dan verifikasi status proyek serta row dokumen di database.
- `tests/integration/04-admin-and-pengawas-allocation.int.test.ts` mencakup pendaftaran mandor melalui API, keputusan approve/reject, kewajiban alasan penolakan, alokasi pengawas, penolakan mandor yang belum diverifikasi, alokasi mandor oleh pengawas, finalisasi tim, trigger kontrak draft, dan notifikasi database.
- Keputusan reject mandor diverifikasi sesuai perilaku implementasi saat ini: CV, `mandor_profiles`, `profiles`, dan akun Auth dihapus setelah alasan penolakan diberikan.
- `tests/integration/setup/fixtures.ts` membuat user/proyek sementara dengan mode test yang disamakan dengan admin, serta mendaftarkan file Storage dan row proyek untuk cleanup.
- Integration setup mematikan `BREVO_API_KEY` pada Next.js server khusus test. Server yang sudah berjalan boleh dipakai kembali; `email.service.ts` tetap memblokir pengiriman ke domain reserved `@way2home.test`.

Sesuai permintaan, **test belum dijalankan**. Pemeriksaan yang dilakukan hanya ESLint dan TypeScript.

## 8. Implementasi Tahap E

- `tests/integration/05-supervisor-mandor-progress.int.test.ts` menguji daftar mandor terverifikasi, alokasi mandor, pembacaan proyek oleh Pengawas dan Mandor, serta penolakan akses detail proyek bagi Mandor yang tidak ditugaskan.
- Test pembuatan tahapan memverifikasi jalur template (6 tahap / 24 subtask), penolakan duplikasi dengan `409`, dan jalur manual dengan total bobot 100%.
- Test juga membuat dokumentasi lapangan dan update customer, lalu memverifikasi laporan progres awal berstatus `pending` / `menunggu`, catatan Mandor, kendala berstatus `reported`, serta bahwa subtask belum selesai sebelum laporan diverifikasi.
- Seluruh data proyek, user sementara, dan row terkait dicatat melalui `IntegrationCleanupTracker` untuk dibersihkan setelah setiap test.

Sesuai permintaan, **test Tahap E tidak dijalankan**.

## 9. Implementasi Tahap F

- `tests/integration/06-progress-and-issue-resolution.int.test.ts` menguji persetujuan laporan progress, permintaan revisi dengan validasi feedback, perubahan status subtask dan progres tahap/proyek, serta notifikasi customer.
- Alur verifikasi memakai RPC `approve_progress_report` / `reject_progress_report`, sesuai migration yang mencabut izin UPDATE langsung untuk `progress_reports`. Penolakan tersimpan sebagai `status = 'rejected'`; keputusan `ditolak` dipetakan UI Mandor menjadi “Perlu revisi”.
- Alur resolusi menguji pembuatan dan pembaruan usulan Pengawas, diskusi dan tindak lanjut, lalu keputusan customer untuk menyetujui maupun menolak. Assertion memeriksa status dan feedback pada `issue_resolutions`, diskusi yang tercatat, serta sinkronisasi `kendala` menjadi `resolved` atau tetap `reviewed`.
- Karena verifikasi laporan sebelumnya mencoba UPDATE langsung ke `progress_reports`, service diselaraskan dengan RPC database yang sudah tersedia. Unit test terkait diperbarui untuk memeriksa pemanggilan RPC.

Sesuai permintaan, **test Tahap F tidak dijalankan**.

## 10. Implementasi Tahap G

- `tests/integration/07-recommendation-and-ai.int.test.ts` menguji endpoint rekomendasi sebagai Customer dengan data desain dan skor lokasi nyata dari Supabase Testing, urutan ranking, rentang skor, serta fallback ketika lokasi tidak memiliki desain yang cocok.
- Untuk analisis kendala, test membuat proyek, Pengawas, Mandor, tahapan, dan kendala sementara; memverifikasi penolakan role Customer (`403`) dan penolakan proyek di luar akses Pengawas (`404` oleh RLS).
- Respons AI diperiksa untuk `risk_level`, estimasi keterlambatan non-negatif, risiko biaya, checklist, dan opsi rekomendasi. Jika endpoint FastAPI `/health` tidak tersedia, assertion memverifikasi nilai fallback untuk kendala fixture; jika tersedia, respons model diperiksa sesuai bentuk kontraknya.
- Kesiapan data master rekomendasi mensyaratkan setidaknya satu desain aktif yang memiliki baris cocok pada `design_location_scores`.

Sesuai permintaan, **test Tahap G tidak dijalankan**.

## 11. Implementasi Tahap H

- `tests/integration/08-contract-and-midtrans.int.test.ts` menguji tanda tangan Pengawas dan Customer melalui endpoint, verifikasi file privat di Storage, persetujuan eksplisit Customer, kontrak aktif, enam tahapan/24 subtask, dan empat termin pembayaran.
- Test transaksi memverifikasi UUID/urutan termin, meminta Snap token pada Midtrans Sandbox, menolak signature webhook palsu dan nominal yang tidak sesuai, lalu menguji settlement DP, status proyek `berjalan`, verifikasi pembayaran dari DB, idempotensi notifikasi, serta `capture` dengan fraud status `accept`.
- Tahap H.2 memakai `MIDTRANS_SERVER_KEY` milik Sandbox dan koneksi ke endpoint Midtrans Sandbox; skenario ini dilewati dengan alasan eksplisit bila key tidak tersedia dan tidak menggunakan kredensial production.

Sesuai permintaan, **test Tahap H tidak dijalankan**.

## 12. Implementasi Tahap I

- `tests/integration/09-database-rls-and-constraints.int.test.ts` memakai sesi Supabase Auth nyata (bukan service role) untuk menguji isolasi `SELECT`/`UPDATE`/`DELETE` customer, serta batas visibilitas Pengawas dan Mandor yang ditugaskan.
- Test mode memanggil helper `is_test_user()`, `profile_mode_matches()`, dan `project_mode_matches()` secara langsung, lalu membuktikan akun `is_test_user = false` dan `true` tidak saling membaca proyek.
- Test privilege memverifikasi user tidak dapat mengubah `profiles.is_test_user` (baik melalui penolakan permission maupun tanpa perubahan row) dan client `anon` ditolak saat memanggil RPC progres. Karena pengujian pada Supabase Testing menunjukkan akun authenticated dapat mengubah flag tersebut, migration `supabase/041_restrict_profile_test_flag_updates.sql` mencabut privilege UPDATE tabel untuk `PUBLIC`, `anon`, dan `authenticated`, lalu memberi kembali UPDATE hanya untuk kolom profil yang memang bisa diedit. Terapkan migration ini pada Supabase Testing sebelum menjalankan ulang suite.
- Test integritas DB memeriksa FK dokumen, CHECK `review_status`, trigger kontrak pada finalisasi tim, pembuatan jadwal pembayaran oleh RPC tanda tangan Customer (`sign_project_contract`), dan kesesuaian progres RPC dengan kalkulasi service pada fixture berbobot seimbang. Migration `020_fix_contract_acceptance_trigger.sql` memang menghapus trigger payment-schedule lama dan membuat jadwal di dalam RPC tersebut.
- Jenis fungsi helper RLS yang memang tersedia di Supabase ditambahkan ke `Database` types agar pemanggilan RPC di test tetap type-safe.

Sesuai permintaan, **test Tahap I tidak dijalankan**.
