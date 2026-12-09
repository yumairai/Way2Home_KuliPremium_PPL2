# Way2Home — Sistem Manajemen Pembangunan Rumah

Way2Home adalah platform untuk membantu customer dan tim lapangan mengelola proses pembangunan rumah, dari perencanaan hingga pemantauan proyek.

> Proyek Tim KuliPremium untuk Praktik Pengembangan Perangkat Lunak II (PPL II).

## 1. Project Overview

Way2Home menghubungkan customer, admin, pengawas, dan mandor dalam satu alur pembangunan rumah. Customer dapat merencanakan proyek dan memantau progres, sementara tim operasional mengelola dokumen, penugasan, pekerjaan, pembayaran, dan kendala proyek.

Proyek ini mendukung tujuan **Sustainable Development Goal (SDG) 11 — Sustainable Cities and Communities** dengan menyediakan sarana digital untuk perencanaan dan pengelolaan pembangunan hunian yang lebih terkoordinasi dan transparan.

**Production URL:** [https://way2home-kulipremium-ohmd.vercel.app](https://way2home-kulipremium-ohmd.vercel.app)

## 2. Features

### Customer

- Melihat katalog desain rumah dan rekomendasi berdasarkan preferensi.
- Mengajukan proyek pembangunan beserta dokumen pendukung.
- Memantau progres dan informasi tim proyek.
- Mengakses alur kontrak dan pembayaran proyek.

### Admin

- Melihat ringkasan operasional dan pengajuan proyek.
- Memverifikasi dokumen proyek dan pendaftaran mandor.
- Mengalokasikan pengawas ke proyek yang memenuhi tahap alokasi.
- Mengelola kebutuhan administrasi proyek.

### Pengawas

- Melihat proyek yang ditugaskan.
- Mengalokasikan mandor dan memantau pekerjaan lapangan.
- Memperbarui progres serta dokumentasi proyek.
- Melaporkan, meninjau, dan menganalisis kendala pembangunan.

### Mandor

- Melihat proyek dan pekerjaan yang ditugaskan.
- Memperbarui progres pekerjaan dan dokumentasi.
- Melaporkan kendala lapangan serta berkoordinasi dengan pengawas.

## 3. Tech Stack

| Area | Teknologi |
| --- | --- |
| Web framework dan API | Next.js 16 (App Router), React 19, TypeScript |
| Styling | Tailwind CSS 4 |
| Database | PostgreSQL melalui Supabase |
| Authentication dan storage | Supabase Auth, Supabase Storage, Row Level Security (RLS) |
| AI kendala | Python, FastAPI, scikit-learn, pandas, NumPy, joblib |
| Payment gateway | Midtrans |
| Email notifikasi | Brevo |
| Unit/component tests | Vitest, React Testing Library |
| End-to-end tests | Playwright |

Rekomendasi desain rumah berjalan sebagai service TypeScript di aplikasi. Analisis level risiko dan estimasi keterlambatan kendala dapat menggunakan service FastAPI terpisah.

## 4. Prerequisites

- Git.
- Node.js **20.9 atau lebih baru** dan npm.
- Python **3.12** direkomendasikan untuk AI service.
- Project Supabase dan kredensial API yang sesuai.
- Browser Chromium untuk E2E; Microsoft Edge juga perlu terpasang jika menjalankan seluruh project Playwright.

PostgreSQL lokal tidak diperlukan; aplikasi terhubung ke database Supabase.

## 5. Installation

Clone repository dan pasang dependency frontend:

```bash
git clone https://github.com/yumairai/Way2Home_KuliPremium_PPL2.git
cd Way2Home_KuliPremium_PPL2
npm ci
```

Buat file `.env.local` di root repository dan isi variabel yang dibutuhkan (lihat [Environment Variables](#6-environment-variables)). Jangan commit file tersebut.

## 6. Environment Variables

| Variable | Kebutuhan | Keterangan |
| --- | --- | --- |
| `NEXT_PUBLIC_SUPABASE_URL` | Wajib | URL project Supabase. |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Wajib | Publishable/anon key untuk client Supabase. |
| `SUPABASE_SERVICE_ROLE_KEY` | Fitur server tertentu | Secret/service-role key untuk operasi server-side. Jangan pernah mengeksposnya ke browser atau memberi awalan `NEXT_PUBLIC_`. |
| `NEXT_PUBLIC_APP_URL` | Direkomendasikan | Origin aplikasi, misalnya `http://localhost:3000` untuk lokal atau URL production untuk email. |
| `NEXT_PUBLIC_MIDTRANS_CLIENT_KEY` | Pembayaran | Client key Midtrans untuk Snap di browser. |
| `MIDTRANS_SERVER_KEY` | Pembayaran | Server key Midtrans untuk API server dan verifikasi transaksi. |
| `AI_SERVICE_URL` | AI kendala | Base URL FastAPI tanpa `/predict`; default lokal adalah `http://127.0.0.1:8000`. |
| `BREVO_API_KEY` | Email | API key Brevo. Email tidak dikirim jika variabel ini tidak tersedia. |
| `BREVO_SENDER_EMAIL` | Opsional | Email pengirim Brevo; memiliki nilai default aplikasi. |
| `BREVO_SENDER_NAME` | Opsional | Nama pengirim Brevo; memiliki nilai default aplikasi. |
| `CRON_SECRET` | Direkomendasikan untuk deployment | Bearer secret untuk melindungi endpoint pengingat cron. Pastikan disetel di production. |
| `MODELS_DIR` | Opsional, AI service | Direktori artefak model; default-nya `ai-service/models`. |

Untuk E2E pengujian akses API berbasis role, sediakan kredensial **akun khusus test** di environment lokal:

```text
TEST_ADMIN_EMAIL=
TEST_ADMIN_PASSWORD=
TEST_PENGAWAS_EMAIL=
TEST_PENGAWAS_PASSWORD=
TEST_MANDOR_EMAIL=
TEST_MANDOR_PASSWORD=
```


## 7. Running Application

### Frontend

Dari root repository:

```bash
npm run dev
```

Buka [http://localhost:3000](http://localhost:3000).

### AI backend (FastAPI)

Buka terminal kedua dari root repository, lalu buat virtual environment dan pasang dependency.

**Windows PowerShell:**

```powershell
cd ai-service
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
cd src
uvicorn main:app --reload --host 127.0.0.1 --port 8000
```

**macOS/Linux:**

```bash
cd ai-service
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
cd src
uvicorn main:app --reload --host 127.0.0.1 --port 8000
```

AI service menggunakan model dari `ai-service/models`. Saat berjalan lokal, endpoint health check tersedia di [http://127.0.0.1:8000/health](http://127.0.0.1:8000/health) dan dokumentasi API FastAPI di [http://127.0.0.1:8000/docs](http://127.0.0.1:8000/docs).

Untuk konfigurasi production FastAPI dan `AI_SERVICE_URL` di Vercel, lihat [docs/deploy-ai-kendala.md](docs/deploy-ai-kendala.md).

## 8. Test Accounts

Way2Home memiliki dua jenis akun untuk pengujian:

| Jenis | Role | Keterangan |
| --- | --- | --- |
| Demo UI lokal | Admin, Pengawas, Mandor | Login demo di browser; menggunakan data simulasi dan bukan autentikasi Supabase. Tidak dipakai untuk menguji integrasi database. |
| Akun Supabase untuk E2E/API | Admin, Pengawas, Mandor, Customer | Harus dibuat pada project Supabase khusus testing. Kredensial untuk pengujian akses API diatur melalui environment variable `TEST_*`. |

Kredensial login demo UI didefinisikan di `src/utils/demo-auth.ts`; kredensial tersebut hanya untuk demo lokal. **Jangan gunakan atau mengandalkan akun demo untuk menguji data production.** Akun Supabase dan password tidak dicantumkan di README; minta kredensial testing kepada maintainer dan jangan commit secret ke repository.

## 9. Testing

### Unit dan component tests

Jalankan seluruh test:

```bash
npm run test:run
```

Jalankan test dengan coverage:

```bash
npm run test:coverage
```

Jalankan satu file test:

```bash
npm run test:run -- src/services/allocation.service.test.ts
```

### End-to-end tests

Pasang browser Chromium dan jalankan E2E:

```bash
npx playwright install chromium
npm run test:e2e -- --project=chromium
```

Playwright menjalankan `npm run dev` secara otomatis. Untuk menjalankan seluruh project browser yang dikonfigurasi, pasang Chromium dan Firefox serta pastikan Microsoft Edge tersedia di komputer.

Test `e2e/10-api-role-security.spec.ts` memerlukan akun Supabase khusus testing melalui enam variable `TEST_*` pada bagian [Environment Variables](#6-environment-variables). Jangan arahkan pengujian E2E yang memutasi data ke project production.

## 10. Project Structure

```text
.
├── ai-service/
│   ├── models/              # Artefak model inference
│   ├── src/                 # FastAPI dan kode prediksi
│   └── requirements.txt     # Dependency Python
├── docs/                    # Dokumentasi alur dan deployment
├── e2e/                     # Skenario end-to-end Playwright
├── notebooks/               # Notebook eksperimen/model
├── public/                  # Asset statis web dan asset demo
├── src/
│   ├── app/                 # Halaman dan API Route Handlers Next.js
│   ├── components/          # Komponen UI
│   ├── data/                # Data/fixture sisi aplikasi
│   ├── hooks/               # React hooks
│   ├── services/            # Akses data dan business logic
│   ├── types/               # TypeScript types
│   └── utils/               # Helper dan konfigurasi client
├── supabase/                # SQL schema dan migrations
├── tests/                   # Test tambahan
├── package.json
├── playwright.config.ts
└── vitest.config.ts
```

## 11. Team Members

Nama dan pembagian tanggung jawab resmi anggota tim belum tersedia di repository. Lengkapi tabel berikut sesuai kontribusi aktual:

| Nama | Tanggung jawab |
| --- | --- |
| Ayumi Fathiyaraisha | Lead/QA/Scrum Master |
| Robby Azwan Saputra | Frontend Engineer |
| Naqiyyah Zahirah | Backend Engineer |
| M Fadhli Ramadhan Aulia | Backend Engineer |

**Tim:** KuliPremium — Praktik Pengembangan Perangkat Lunak II.
