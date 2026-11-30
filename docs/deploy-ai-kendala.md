# Panduan Deploy AI Analisis Kendala

## Ringkasan fitur

Fitur ini membantu Pengawas menilai dampak laporan kendala proyek. Fitur dipanggil dari halaman detail kendala melalui endpoint aplikasi:

```text
POST /api/pengawas/kendala/{id}/ai-analysis
```

Server Next.js memeriksa akses Pengawas, mengambil data kendala dan konteks proyek dari Supabase, lalu meminta prediksi ke layanan Python FastAPI. Browser tidak memanggil layanan FastAPI secara langsung.

Hasil analisis mencakup:

| Hasil | Implementasi |
| --- | --- |
| Level risiko kendala (HIGH/MEDIUM/LOW) | Model Random Forest |
| Estimasi keterlambatan | Model HistGradientBoosting; hasil dibatasi minimal 0 hari |
| Risiko pembengkakan biaya dan catatan biaya | Aturan di aplikasi Next.js, bukan model ML |
| Ringkasan, checklist Pengawas, opsi mitigasi | Aturan di aplikasi Next.js berdasarkan konteks kendala |

Jika layanan ML tidak bisa dihubungi, aplikasi menggunakan fallback untuk level risiko dan estimasi keterlambatan. Hasil biaya, ringkasan, checklist, dan opsi mitigasi memang selalu dibuat dengan aturan aplikasi.

## Komponen yang perlu di-deploy

1. **Aplikasi web Next.js di Vercel**: menangani autentikasi/otorisasi Pengawas, membaca konteks dari Supabase, dan menyusun hasil analisis.
2. **Layanan AI FastAPI di host Python terpisah**: memuat model dan menyediakan `/health` serta `/predict`.
3. **Artefak model**: direktori `models/` di root repository. FastAPI memerlukan model dan metadata varian `w2h_compatible`:
   - `risk_classification_model_w2h_compatible.joblib`
   - `risk_classification_model_w2h_compatible_metadata.json`
   - `delay_regression_model_w2h_compatible.joblib`
   - `delay_regression_model_w2h_compatible_metadata.json`

Model dimuat saat FastAPI mulai. Pastikan folder dan keempat file tersebut ikut tersedia pada layanan yang di-deploy. Model cost prediction tidak digunakan oleh fitur ini.

## Deploy layanan AI di Render

Buat **Web Service** dari repository yang sama. Gunakan root repository sebagai root directory agar direktori `models/` tetap tersedia.

| Pengaturan | Nilai |
| --- | --- |
| Build command | `pip install -r ai-service/requirements.txt` |
| Start command | `cd ai-service/src && uvicorn main:app --host 0.0.0.0 --port $PORT` |

Start command menggunakan port yang diberikan platform hosting. Jangan menggunakan `127.0.0.1` untuk bind service di production karena layanan harus bisa dijangkau dari luar container.

Setelah deploy, catat base URL service, misalnya `https://nama-service.onrender.com`.

## Hubungkan Vercel ke layanan AI

Di pengaturan project Vercel, tambahkan environment variable server-side:

```text
AI_SERVICE_URL=https://nama-service.onrender.com
```

Isi dengan base URL saja, tanpa `/predict` dan tanpa trailing path. Kode aplikasi menambahkan `/predict` secara otomatis. Setelah mengubah environment variable, deploy ulang Vercel agar nilainya digunakan.

Jangan gunakan `NEXT_PUBLIC_AI_SERVICE_URL`: pemanggilan FastAPI dilakukan oleh server Next.js, bukan browser.

## Verifikasi setelah deploy

1. Buka `https://nama-service.onrender.com/health`. Respons harus menunjukkan `"status": "ok"` dan `loaded_models` berisi `risk_classification` serta `delay_regression`.
2. Pastikan deployment Vercel menggunakan `AI_SERVICE_URL` yang benar.
3. Login sebagai Pengawas yang ditugaskan ke proyek, lalu jalankan analisis dari detail kendala.
4. Periksa log layanan AI jika prediksi gagal, dan log Vercel untuk pemanggilan endpoint aplikasi.

## Catatan operasional

- Pemanggilan dari aplikasi memiliki batas waktu **4 detik**. Jika host menidurkan service saat tidak aktif, waktu untuk membangunkan service dan memuat model dapat melebihi batas ini. Dalam kondisi tersebut, aplikasi dapat menampilkan hasil fallback, bukan hasil model ML. Gunakan layanan yang selalu aktif atau sesuaikan timeout pada `src/services/ai-kendala.service.ts`.
- Environment variable yang tidak diatur akan membuat aplikasi mencoba `http://127.0.0.1:8000`; alamat itu bukan alamat layanan AI production.
- Endpoint FastAPI `/predict` saat ini tidak memverifikasi token aplikasi. CORS bukan pengganti autentikasi. Sebelum digunakan untuk production, batasi akses endpoint dengan autentikasi server-to-server atau kontrol jaringan yang sesuai.
- `/health` hanya memeriksa status dan model yang berhasil dimuat; jalankan alur analisis dari aplikasi untuk memverifikasi integrasi end-to-end.
