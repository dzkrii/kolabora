# Kolabora — Roadmap & Task List
> Lomba: MCC 2026 Mobile Apps | 10–11 April 2026 | UMSU Medan

---

## Status Hari Ini (1 April 2026)

### ✅ Selesai (Day 1)
- [x] `pubspec.yaml` — semua dependencies terpasang
- [x] Directory structure lengkap (`lib/core/`, `lib/features/`, dll)
- [x] `app_theme.dart` — Material 3 theme, Plus Jakarta Sans, color scheme
- [x] `app_router.dart` — go_router + ShellRoute + auth redirect guard
- [x] `supabase_client.dart` — Supabase singleton via `--dart-define`
- [x] Core widgets: AppButton, AppTextField, AppAvatar, LoadingShimmer, EmptyState, CategoryChip
- [x] Core utils: CurrencyFormatter, DateFormatter, WhatsappLauncher
- [x] Auth: domain model (AppProfile), AuthRepository, Riverpod providers stub
- [x] Semua stub screens (placeholder, siap diimplementasi)
- [x] `docs/supabase_schema.sql` — SQL schema siap di-paste ke Supabase
- [x] `build_runner` berhasil (`.g.dart` files generated)
- [x] Android `minSdk = 21`

---

## ⚠️ Manual Setup (Lakukan Sekarang!)
> Ini tidak bisa dikerjakan oleh Claude — harus dilakukan manual di browser

- [x] **Buat Supabase project** di https://supabase.com
- [x] **Jalankan SQL schema** dari `docs/supabase_schema.sql` di Supabase Dashboard → SQL Editor
- [x] **Buat Storage buckets**:
  - `avatars` (Public: ✅)
  - `portfolios` (Public: ✅)
- [x] **Copy credentials** dari Supabase Dashboard → Settings → API:
  - Project URL → simpan sebagai `SUPABASE_URL`
  - Anon Public Key → simpan sebagai `SUPABASE_ANON_KEY`
- [x] **Cara run dengan credentials** (gunakan `--dart-define`):
  ```
  flutter run \
    --dart-define=SUPABASE_URL=https://xxxx.supabase.co \
    --dart-define=SUPABASE_ANON_KEY=eyJxxx...
  ```

---

## 📅 Roadmap Per Hari

### Day 2 (2 April) — Auth Flow
**Target:** Register, login, pilih role, sesi persisten

- [ ] `login_screen.dart` — form email + password, link ke register
- [ ] `register_screen.dart` — form full_name + email + password
- [ ] `role_selection_screen.dart` — dua kartu besar (UMKM / Kreator), kirim ke Supabase signUp
- [ ] `splash_screen.dart` — cek session, redirect ke `/home/feed` atau `/login`
- [ ] Test: register sebagai UMKM → logout → register sebagai Kreator → session persisten setelah hot restart

---

### Day 3 (3 April) — Home Feed
**Target:** Proyek tampil dari Supabase dengan filter kategori

- [ ] `project.dart` — domain model + `fromJson()`
- [ ] `project_repository.dart` — `watchProjects({String? category})` dengan Supabase realtime stream
- [ ] `home_provider.dart` — selected category state + projects async notifier
- [ ] `home_screen.dart` — AppBar, CategoryFilterBar (horizontal scroll), ListView ProjectCard, pull-to-refresh
- [ ] `project_card.dart` — title, category badge, nama UMKM, budget range, timeago, offer count badge
- [ ] `category_filter_bar.dart` — scroll horizontal chips "Semua | Fotografi | Desain | ..."
- [ ] Test: Home tampil proyek dari Supabase, filter kategori berfungsi

---

### Day 4 (4 April) — Project Detail + UMKM Create Project
**Target:** UMKM bisa posting proyek dan muncul di feed secara realtime

- [ ] `project_detail_screen.dart` — info lengkap proyek, avatar UMKM, FAB "Ajukan Penawaran" (Kreator only)
- [ ] `create_project_screen.dart` — form: judul, kategori, deskripsi, budget min/max, deadline date picker
- [ ] `project_repository.dart` — method `insertProject()`
- [ ] Role-aware bottom nav: UMKM punya FAB/tombol "Buat Proyek" di feed
- [ ] Test: UMKM posting proyek → muncul di feed (realtime tanpa refresh)

---

### Day 5 (5 April) — Kreator Offer Flow
**Target:** Kreator bisa lihat proyek, kirim penawaran, lihat riwayat

- [ ] `offer.dart` — domain model + `fromJson()`
- [ ] `offer_repository.dart` — `insertOffer()`, `watchMyOffers()`, `updateOfferStatus()`
- [ ] `offer_provider.dart` — async notifier untuk submit + list provider
- [ ] `submit_offer_screen.dart` — field harga (IDR), estimasi hari, pesan; validasi duplikat
- [ ] `my_offers_screen.dart` — list penawaran per status (pending/accepted/rejected) dengan badge warna
- [ ] Test: Kreator kirim penawaran → muncul di riwayat dengan status `pending`

---

### Day 6 (6 April) — UMKM Terima Penawaran + WhatsApp CTA
**Target:** Loop rekrutmen end-to-end berfungsi dari kedua sisi

- [ ] `incoming_offers_screen.dart` — list semua penawaran masuk, tap → detail kreator
- [ ] Tombol "Terima" → update offer `accepted`, project jadi `in_progress`, sisanya `rejected`
- [ ] Bottom sheet setelah terima → tampil nama + nomor kreator + tombol "Lanjut via WhatsApp"
- [ ] WhatsApp pesan otomatis: *"Halo [NamaKreator], saya [NamaUMKM] dari Kolabora..."*
- [ ] `public_kreator_profile_screen.dart` — avatar, nama, kategori, bio, rating bintang, link portfolio, daftar review
- [ ] Test: UMKM terima penawaran → WA terbuka dengan pesan terisi otomatis

---

### Day 7 (7 April) — Profil + Sistem Review
**Target:** Profil bisa diedit, UMKM bisa beri rating setelah proyek selesai

- [ ] `my_profile_screen.dart` — avatar, statistik (UMKM: proyek; Kreator: rating + penawaran)
- [ ] `edit_profile_screen.dart` — avatar picker (image_picker → Supabase storage), bio, nomor HP, portfolio links (UMKM: nama bisnis, Kreator: kategori multi-select)
- [ ] `profile_repository.dart` — `fetchProfile()`, `updateProfile()`, `uploadAvatar()`
- [ ] `submit_review_screen.dart` — `flutter_rating_bar` bintang 5, kolom komentar; guard: hanya dari proyek completed
- [ ] `review_repository.dart` — insert review (DB trigger auto-update `avg_rating`)
- [ ] Test: Edit profil tersimpan, rating kreator terupdate setelah review

---

### Day 8 (8 April) — Seed Data + Polish + Wow Factors
**Target:** App siap demo untuk juri

**Pagi — Seed Data:**
- [ ] Buat 3 akun UMKM + 4 akun Kreator dengan konten Bahasa Indonesia realistis (nama bisnis Medan)
- [ ] Buat 8+ proyek lintas semua kategori
- [ ] Buat 10+ penawaran dengan status bervariasi
- [ ] Buat 4+ proyek completed dengan review
- [ ] Upload avatar placeholder ke Supabase Storage
- [ ] Demo accounts siap:
  - `demo.umkm@kolabora.id` / `Demo1234!`
  - `demo.kreator@kolabora.id` / `Demo1234!`

**Siang — Wow Factors:**
- [ ] **Realtime offers** — offer baru langsung muncul di screen UMKM tanpa refresh (Supabase stream)
- [ ] **Top Kreator row** di home — horizontal scroll, 5 kreator rating tertinggi
- [ ] **Project "Expired" badge** — client-side: `DateTime.now().isAfter(deadline)`
- [ ] **Offer Status Timeline** — 3 langkah mini di `my_offers_screen` (Dikirim → Ditinjau → Hasil)

**Sore — Final Polish:**
- [ ] Cek semua empty state sudah ada (tidak ada screen kosong tanpa data)
- [ ] Cek semua error state ada (gagal load, tidak ada koneksi)
- [ ] Test full flow di device fisik (bukan emulator)
- [ ] Test dua emulator bersamaan (UMKM + Kreator) untuk demo realtime

---

### Day 9 (9 April) — Buffer + Build + Persiapan Presentasi
**Target:** APK siap, zero crash di demo path

- [ ] Regression test "golden path": auth → posting proyek → kirim penawaran → terima → WA → review
- [ ] Test edge case: state kosong, error koneksi
- [ ] `flutter build apk --release` berhasil tanpa error
- [ ] Siapkan script demo (urutan screen yang ditunjukkan ke juri)
- [ ] Dry-run presentasi (timing sesuai slot waktu)
- [ ] Siapkan proposal PDF (sesuai template panitia)
- [ ] Siapkan video demo 3–5 menit

---

## 🎯 Priority Cuts (jika waktu mepet)

Jika mendekati deadline, potong dari bawah:

| Prioritas | Screen | Boleh dipotong? |
|-----------|--------|-----------------|
| 1 | Login + Register + Role Selection | ❌ Tidak |
| 2 | Home Feed + Filter | ❌ Tidak |
| 3 | Project Detail | ❌ Tidak |
| 4 | Create Project (UMKM) | ❌ Tidak |
| 5 | Submit Offer (Kreator) | ❌ Tidak |
| 6 | Incoming Offers + Accept (UMKM) | ❌ Tidak |
| 7 | Public Kreator Profile | ⚠️ Bisa disederhanakan |
| 8 | My Offers (Kreator) | ⚠️ Bisa disederhanakan |
| 9 | Edit Profile + Avatar | ⚠️ Bisa skip avatar upload |
| 10 | Submit Review | ⚠️ Bisa skip |
| 11 | Splash Screen | ✅ Boleh dilewat |

---

## 📦 Deliverables untuk Lomba

- [ ] File `.apk` (installer)
- [ ] Video demo 3–5 menit
- [ ] Proposal PDF (5–10 halaman, sesuai template panitia)
- [ ] Source code (opsional, nilai plus)

---

## 🔑 Environment Variables

```
SUPABASE_URL=https://xxxx.supabase.co
SUPABASE_ANON_KEY=eyJxxx...
```

Cara run:
```bash
flutter run --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...
```

Cara build APK:
```bash
flutter build apk --release \
  --dart-define=SUPABASE_URL=... \
  --dart-define=SUPABASE_ANON_KEY=...
```
