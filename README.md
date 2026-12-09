# Football Life: Next Gen (Tahap 1 & 2)

Game simulasi karier pesepak bola, Godot 4.3 + GDScript, Android landscape, offline.
Status: **build pengujian awal, belum pernah dijalankan di Godot oleh pengembang** (lihat `docs/REPORT.md`).

## Menjalankan
1. Buka folder ini di Godot 4.3+ (import pertama kali akan membuat `.godot/`).
2. Tekan F5. Menu: New Career / Continue / Load / Quick Match / Settings.
3. Kontrol desktop: WASD/panah = gerak, J = Pass, K = Shoot, Shift = Sprint, L = Tackle/Skill, Space = Switch.
   Sentuh: joystick kiri, tombol di kanan. Pass/Shoot dilepas: tahan lebih lama = umpan jauh / tembakan kuat.

## Struktur
- `scripts/core` autoload (Game, SaveSystem, AssetLoader)
- `scripts/match` match engine (match.gd, player.gd, ball.gd, pitch.gd)
- `scripts/ui` menu, HUD, kontrol sentuh
- `database/` teams.json (data placeholder), asset_manifest.json, kits_*.json
- `assets/clubs/` logo dan kit; `tools/` renderer kit + validator; `tests/run_tests.gd`

## Aset berlisensi
Logo ditaruh di `assets/clubs/logos/logo_<id>_128.png` dan didaftarkan di `database/asset_manifest.json`.
Jika file tidak ada, HUD menampilkan placeholder berwarna (bukan logo palsu).

## Build Android
Export preset ada di `export_presets.cfg` (ganti `package/unique_name`). Workflow `.github/workflows/android.yml` membuat APK debug (belum diuji). Jangan commit keystore.

## Validasi
`python3 tools/validate_static.py` (statis saja) dan `godot --headless --path . --script res://tests/run_tests.gd`.

## Database pemain
Skuad bawaan masih placeholder. Isi dengan data resmi/berlisensi Anda: `python3 tools/import_players_csv.py data.csv` (timpa langsung) atau `--package update.json --version N` (untuk Settings > Database). Format: `docs/DATABASE_FORMAT.md`.
