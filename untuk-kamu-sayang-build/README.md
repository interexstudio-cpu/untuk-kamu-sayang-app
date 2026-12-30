# Ruang Teduh Untukmu (15 Babak)

Aplikasi web interaktif romantis **100% offline** (tanpa library luar, tanpa MP3 eksternal, suara piano & efek sintetis langsung dari Web Audio API browser).

## Isi Paket
- `index.html` — Aplikasi utama (15 babak lengkap, responsif full-screen tanpa scroll).
- `manifest.json` — Konfigurasi PWA agar bisa di-install ke layar utama HP seperti aplikasi native.
- `sw.js` — Service worker agar tetap jalan meski tanpa sinyal internet.
- `icon.svg` — Ikon hati bunga pink & cincin emas.

## Cara Menjalankan di Termux
```bash
pkg update && pkg install python unzip -y
unzip untuk-kamu-sayang-app.zip -d ruang-teduh
cd ruang-teduh
python -m http.server 8080
```
Buka browser di HP lalu kunjungi: `http://localhost:8080`

## Cara Upload ke GitHub Pages (Bisa Dibuka dari HP Pacar!)
```bash
cd ruang-teduh
git init
git add .
git commit -m "Ruang Teduh Untukmu"
git branch -M main
git remote add origin https://github.com/USERNAME/NAMA-REPO.git
git push -u origin main
```
1. Buka repo di GitHub -> **Settings** -> **Pages**.
2. Pada **Source**, pilih branch `main`, folder `/ (root)` -> **Save**.
3. Kirim link `https://USERNAME.github.io/NAMA-REPO/` ke dia.
4. Di Chrome/Safari HP dia, ketuk menu titik tiga -> **Add to Home screen / Tambahkan ke Layar Utama** biar jadi aplikasi full-screen tanpa address bar!
