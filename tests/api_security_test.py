
import csv
import os
import time
from datetime import datetime
from pathlib import Path

import requests

# ==========================================
# WAY2HOME - API SECURITY TESTING
# KNF-03: Security
# KNF-10: Privacy & Access Control
# ==========================================

BASE_URL = os.getenv(
    "WAY2HOME_BASE_URL",
    "https://way2home-kulipremium.vercel.app"
).rstrip("/")

TIMEOUT = 20

# Endpoint yang seharusnya membutuhkan autentikasi
ENDPOINTS = [
    {
        "id": "API-SEC-01",
        "method": "GET",
        "path": "/api/admin/dashboard",
        "description": "Akses dashboard Admin tanpa autentikasi",
    },
    {
        "id": "API-SEC-02",
        "method": "GET",
        "path": "/api/admin/document-verification",
        "description": "Akses verifikasi dokumen tanpa autentikasi",
    },
    {
        "id": "API-SEC-03",
        "method": "GET",
        "path": "/api/mandor/projects",
        "description": "Akses proyek Mandor tanpa autentikasi",
    },
    {
        "id": "API-SEC-04",
        "method": "GET",
        "path": "/api/pengawas/mandors",
        "description": "Akses daftar Mandor Pengawas tanpa autentikasi",
    },
]


def test_https_configuration():
    """Memastikan pengujian menggunakan HTTPS."""
    passed = BASE_URL.startswith("https://")

    return {
        "test_id": "API-SEC-00",
        "endpoint": BASE_URL,
        "method": "-",
        "http_status": "-",
        "result": "PASS" if passed else "FAIL",
        "detail": (
            "Menggunakan HTTPS"
            if passed
            else "URL tidak menggunakan HTTPS"
        ),
        "response_time_ms": 0,
    }


def test_unauthenticated_access(session, endpoint):
    """Menguji akses API tanpa token autentikasi."""

    url = BASE_URL + endpoint["path"]
    start = time.perf_counter()

    try:
        response = session.request(
            method=endpoint["method"],
            url=url,
            timeout=TIMEOUT,
            allow_redirects=False,
        )

        elapsed = round(
            (time.perf_counter() - start) * 1000, 2
        )

        status = response.status_code

        if status in [401, 403]:
            result = "PASS"
            detail = "Akses tanpa autentikasi berhasil ditolak"

        elif status == 200:
            result = "REVIEW"
            detail = (
                "Endpoint merespons 200. "
                "Periksa apakah data sensitif ikut terekspos"
            )

        elif status in [301, 302, 307, 308]:
            result = "REVIEW"
            detail = "Terjadi redirect; periksa tujuan redirect"

        else:
            result = "CHECK"
            detail = f"Perlu pemeriksaan lebih lanjut: HTTP {status}"

        return {
            "test_id": endpoint["id"],
            "endpoint": endpoint["path"],
            "method": endpoint["method"],
            "http_status": status,
            "result": result,
            "detail": detail,
            "response_time_ms": elapsed,
        }

    except requests.exceptions.RequestException as error:
        elapsed = round(
            (time.perf_counter() - start) * 1000, 2
        )

        return {
            "test_id": endpoint["id"],
            "endpoint": endpoint["path"],
            "method": endpoint["method"],
            "http_status": "ERROR",
            "result": "CHECK",
            "detail": str(error),
            "response_time_ms": elapsed,
        }


def main():
    print("=" * 65)
    print("WAY2HOME - AUTOMATED API SECURITY TESTING")
    print("=" * 65)
    print(f"Target: {BASE_URL}")
    print("Mode: Unauthenticated Access Testing")
    print("=" * 65)

    results = []

    # Test konfigurasi HTTPS
    results.append(test_https_configuration())

    # Session tanpa Authorization header atau token
    session = requests.Session()

    for endpoint in ENDPOINTS:
        print(f"\nTesting: {endpoint['description']}")

        result = test_unauthenticated_access(
            session, endpoint
        )

        results.append(result)

        print(
            f"HTTP {result['http_status']} | "
            f"{result['result']} | "
            f"{result['response_time_ms']} ms"
        )

    # Simpan laporan CSV
    report_dir = Path(__file__).resolve().parent / "reports"
    report_dir.mkdir(parents=True, exist_ok=True)

    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    report_file = report_dir / f"api_security_{timestamp}.csv"

    fieldnames = [
        "test_id",
        "endpoint",
        "method",
        "http_status",
        "result",
        "detail",
        "response_time_ms",
    ]

    with open(
        report_file,
        "w",
        newline="",
        encoding="utf-8-sig",
    ) as file:
        writer = csv.DictWriter(
            file, fieldnames=fieldnames
        )
        writer.writeheader()
        writer.writerows(results)

    # Ringkasan
    passed = sum(r["result"] == "PASS" for r in results)
    failed = sum(r["result"] == "FAIL" for r in results)
    review = sum(r["result"] == "REVIEW" for r in results)
    check = sum(r["result"] == "CHECK" for r in results)

    print("\n" + "=" * 65)
    print("TEST SUMMARY")
    print("=" * 65)
    print(f"PASS   : {passed}")
    print(f"FAIL   : {failed}")
    print(f"REVIEW : {review}")
    print(f"CHECK  : {check}")
    print(f"\nCSV Report: {report_file}")
    print("=" * 65)

    session.close()


if __name__ == "__main__":
    main()
