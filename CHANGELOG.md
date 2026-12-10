# Changelog

## 0.2.0 - Tahap 1 & 2 (belum diuji di Godot)
- Tahap 1: struktur repo modular, project.godot (Godot 4.3, landscape), autoload Game/SaveSystem/AssetLoader, database tim, asset manifest, validator statis, tes dasar, GitHub Actions (belum diuji).
- Tahap 2: match engine 11 vs 11 top-down real-time: bola berfisika (z/lambung), pass pendek/jauh, tembakan dengan power, skill, tackle/slide, stamina, AI rekan/lawan/kiper, foul + kartu, penalti, tendangan bebas, sudut, lemparan, tendangan gawang, babak 1/2, tambahan waktu, selebrasi gol sederhana, HUD, kontrol sentuh + keyboard.
- Career minimal: Player Creator, hub, XP/level, statistik, save 3 slot + autosave + backup + validasi checksum.
- Logo Man City dari file pengguna + 58 logo klub (Premier League, La Liga, Bundesliga) lewat tools/import_logos.py; warna kit klub baru = placeholder otomatis dari logo.
- 8 logo liga (PL, La Liga, Bundesliga, Serie A, Ligue 1, Primeira Liga, Brasileirão, Liga Profesional) lewat tools/import_league_logos.py; logo kompetisi tampil di scoreboard.

## 0.2.1 - Selebrasi, replay, scoreboard per liga (belum diuji di Godot)
- 5 selebrasi (lari tangan terangkat, knee slide, lompat, tunjuk ke langit, buka tangan) + acak; favorit disimpan di Settings dan dipakai untuk pemain pengguna.
- Reaksi: flash layar, penonton bergerak naik-turun, rekan setim berlari merayakan, banner GOAL dengan pencetak, menit, dan assist.
- Replay slow-motion 0.5x dari rekaman ~3,5 detik terakhir sebelum gol, bisa dilewati, bisa dimatikan di Settings.
- Scoreboard bergaya per liga (warna dan bentuk: Premier League, La Liga, Bundesliga, Serie A, Ligue 1) + logo liga. Ini desain orisinal berbasis warna, BUKAN grafik siaran resmi.

## 0.3.0 - Database klub/pemain + sistem update (belum diuji di Godot)
- Autoload Database: skuad per klub, best XI per formasi, paket update (validasi -> backup -> tulis -> rollback otomatis jika gagal), rollback manual, update online opsional via URL, tetap offline-friendly.
- Status transfer: official/agreement/negotiation/rumour/rejected/cancelled. Hanya `official` yang mengubah skuad; rumour tidak pernah.
- 60 skuad PLACEHOLDER (nama generik, bukan pemain nyata). Match memakai nama/nomor/rating dari skuad.
- tools/import_players_csv.py (CSV -> skuad atau paket update, dengan validasi), tools/gen_placeholder_squads.py, docs/DATABASE_FORMAT.md.
- Menu: halaman DATABASE (versi/tanggal, cek update URL, terapkan file lokal, rollback).

## 0.4.0 - Musim liga untuk Career Mode (belum diuji di Godot)
- Jadwal kandang-tandang (metode lingkaran, algoritma diverifikasi di Python: tiap pasangan tepat 1x per arah, 38 putaran untuk 20 klub), klasemen (poin, selisih gol, gol), simulasi skor laga klub lain berbasis rating (Poisson).
- Career Hub: putaran, laga berikutnya, klasemen (5 teratas + posisi Anda), musim baru setelah selesai (usia +1). Save lama tanpa musim dibuatkan otomatis.
- Liga yang belum lengkap di database (Serie A, Ligue 1: 1 klub) memakai "Liga Campuran" 20 klub rating tertinggi.
- Belum ada: piala, promosi/degradasi, pergantian jendela transfer, top skor liga.

## 0.5.0 - Transfer Market Career Mode (belum diuji di Godot)
- Kontrak (gaji mingguan, sisa tahun, klausul rilis), nilai pasar (atribut, umur, potensi, performa), uang karier (gaji dibayar tiap putaran).
- Tawaran klub (permanen/pinjaman/perpanjangan) setelah laga, hanya saat bursa buka; rumor tidak pernah bisa diterima. Negosiasi gaji (+0/10/25%): sepakat, tawar balik, ditolak, atau klub mundur. Konfirmasi -> status resmi, klub berganti (liga berbeda = musim baru di liga itu), bonus tanda tangan masuk.
- Pinjaman kembali ke klub asal saat musim baru; perpanjangan kontrak ditawarkan saat sisa kontrak <= 1 tahun.
- Halaman TRANSFER MARKET di Career Hub. Transfer Career TERPISAH dari database dunia nyata.
- Belum ada: agen (negosiasi lanjutan), tawaran dari klub luar daftar, kontrak habis -> free agent penuh (saat ini otomatis +1 tahun), ekonomi klub.

## 0.6.0 - Tim nasional (belum diuji di Godot)
- 25 tim nasional placeholder (database/national_teams.json: nama, warna, rating ESTIMASI). Tanpa bendera/logo federasi/jersey resmi.
- Player Creator: pilih negara. Panggilan timnas di jeda internasional (6 kali per musim) berdasarkan level & performa; jika tidak dipanggil, laga disimulasikan.
- Kualifikasi grup 4 tim (6 laga, memakai mesin musim), statistik timnas (caps/gol/assist/panggilan) terpisah dari statistik klub; Career Hub menampilkan panggilan dan tombol main untuk timnas.
- Belum ada: Piala Dunia/Euro/Copa/Asian Cup, kapten timnas, penghargaan internasional.

## 0.6.1 - Logo klub 15 liga (belum diuji di Godot)
- 236 logo klub baru dari 12 liga (Serie A, Ligue 1, Brasileirão, Eredivisie, Pro League, Süper Lig, Liga MX, MLS, Saudi Pro League, Scottish Premiership, Liga Profesional, Primeira Liga) lewat tools/import_club_logos_auto.py. Total 296 klub, 15 liga, semua punya logo.
- Nama, kode 3 huruf, dan warna kit klub baru diturunkan otomatis dari nama file/logo (placeholder, bisa meleset); rating = estimasi dasar per liga (placeholder). Koreksi di database/teams.json.
- 296 skuad placeholder dibuat ulang; asset_manifest dan leagues.json diperbarui. Beberapa liga berisi >20 klub karena isi folder dari pengguna (mis. Liga Profesional 30, MLS 30); jadwal musim mengikuti jumlah klub di folder.

## 0.7.0 - Kehidupan pemain (belum diuji di Godot)
- Kebutuhan: energi, lapar, tidur, kesehatan, mood, fitness, morale, reputasi. 3 slot aktivitas per putaran: tidur, makan, latihan (teknik/fisik/taktik), gym, teman, belanja, rumah sakit, temui agen.
- Kondisi memengaruhi pertandingan (atribut dan stamina awal pemain). Cedera acak setelah laga (absen 1-4 putaran; rumah sakit mengurangi).
- Keuangan: gaji, sponsor (dari reputasi >= 20), biaya hidup, rumah (kost/apartemen/rumah/villa), 7 kendaraan (beli/jual, perawatan, syarat reputasi).
- Halaman VIDA PEMAIN dan RUMAH & KENDARAAN di Career Hub. Ini antarmuka menu, BUKAN kota open world yang bisa dijelajahi.

## 0.8.0 - Football Media (belum diuji di Godot)
- Feed otomatis dari kejadian Career: hasil laga, rating/gol/assist, transfer resmi, negosiasi, rumor (selalu berlabel RUMOR), cedera, panggilan timnas.
- Suka/batal suka, komentar, balasan komentar, postingan pengguna, hashtag trending, notifikasi, profil (pengikut). Semua tersimpan di save Career.
- Gambar tiap post digambar prosedural dari warna dan logo klub (kartu), BUKAN foto asli.
- Belum ada: wawancara, foto pertandingan asli, reaksi penggemar yang bergantung pada klub favorit.

## 0.8.1 - Kualitas grafik Android (belum diuji di Godot)
- Settings: kualitas Rendah/Sedang/Tinggi (30 FPS tanpa penonton / 60 FPS / 60 FPS + MSAA 2D) dan tampilan FPS.
- Audit statis: 75 deklarasi `:=` diperiksa; tidak ada yang mengandalkan inferensi dari Variant.
