Oke, saya rekomendasikan **marketplace dua arah** — karena untuk demo ke juri, jauh lebih impresif kalau bisa tunjukkan dua persona user sekaligus (UMKM posting project, kreator melamar). Ini yang paling "hidup" saat presentasi.

Sekarang mari kita spesifikkan idenya:

---

## 🎯 Konsep: **"Kolabora"**
*Platform Penghubung UMKM Medan dengan Pekerja Ekonomi Kreatif Lokal*

---

### 🧩 Masalah yang Diselesaikan

**Dari sisi UMKM:**
- Susah cari fotografer produk yang terjangkau & terpercaya
- Tidak tahu harga pasaran jasa kreatif
- Takut ditipu atau kualitas tidak sesuai ekspektasi

**Dari sisi Kreator:**
- Portfolio bagus tapi susah dapat klien pertama
- Tidak ada platform khusus yang menghubungkan ke UMKM lokal
- Harus bersaing di platform nasional (Fiverr, Sribulancer) yang berat

---

### 👤 Dua Role User

| | UMKM | Kreator |
|---|---|---|
| Register sebagai | Pemilik usaha | Pekerja kreatif |
| Bisa | Post project brief | Buat profil + portfolio |
| Bisa | Lihat & pilih penawaran | Ajukan penawaran ke project |
| Bisa | Review kreator setelah selesai | Terima rating dari klien |

---

### 📱 Fitur Inti (Realistis 3-5 Hari)

**Untuk UMKM:**
1. Post project — judul, kategori jasa, deskripsi kebutuhan, budget range, deadline
2. Lihat daftar penawaran yang masuk dari kreator
3. Pilih kreator & lanjut chat via WhatsApp (bukan in-app chat — ini yang hemat waktu dev!)
4. Beri rating & review setelah project selesai

**Untuk Kreator:**
1. Buat profil — foto, bio, kategori keahlian, link portfolio (Instagram/Behance/YouTube)
2. Browse daftar project yang tersedia
3. Kirim penawaran — harga, estimasi waktu, pesan singkat
4. Lihat riwayat penawaran & status

**Shared / Umum:**
1. Feed project terbaru (home screen)
2. Filter by kategori jasa & budget
3. Profil publik kreator yang bisa dilihat UMKM

---

### 🚫 Yang Sengaja Tidak Dibuat (Scope Control)

- ❌ Sistem pembayaran in-app → terlalu kompleks, ganti WA redirect
- ❌ In-app chat → ganti WA redirect
- ❌ Verifikasi dokumen → cukup self-declare
- ❌ Notifikasi push real-time → bisa pakai polling sederhana

---

### 🏗️ Arsitektur Tech Stack

```
Flutter (Frontend)
    ↓
Supabase (Backend)
  ├── Auth (email/Google login)
  ├── PostgreSQL (users, projects, offers, reviews)
  └── Storage (foto profil, portfolio image)
```

Supabase sangat cocok di sini karena kamu sudah familiar, dan realtime-nya bisa dipakai untuk update status penawaran tanpa effort besar.

---

### 📅 Estimasi Pembagian Kerja (Tim 3-4 Orang, 4 Hari)

| Hari | PIC | Task |
|---|---|---|
| Hari 1 | Semua | Setup project, Supabase schema, desain UI Figma kasar |
| Hari 2 | 2 orang | Flow UMKM (post project, lihat penawaran) |
| Hari 2 | 1-2 orang | Flow Kreator (profil, browse, kirim penawaran) |
| Hari 3 | Semua | Integrasi & bug fixing |
| Hari 4 | Semua | Polish UI, buat video demo, siapkan proposal PDF |

---

### 💡 Angle Narasi untuk Proposal & Presentasi

> *"Kolabora bukan sekadar platform freelance. Ini adalah ekosistem ekonomi kreatif hyperlokal — menghubungkan dua kelompok yang saling membutuhkan tapi selama ini tidak punya jembatan: UMKM Medan yang ingin berkembang digital, dan talenta kreatif lokal yang ingin dikenal."*

Angle **"hyperlokal Medan"** ini yang akan membedakan kalian dari platform generik seperti Sribulancer di mata juri.

---

Gimana? Ini sudah cukup spesifik atau ada bagian yang ingin kita ubah/tambahkan? Misalnya nama aplikasinya, atau ada fitur tertentu yang ingin kamu masukkan atau keluarkan? 🚀