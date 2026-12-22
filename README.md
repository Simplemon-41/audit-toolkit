# Audit Toolkit

Toolkit audit keamanan yang bisa dipakai ulang untuk membantu audit proyek
teman/klien: kontrak, ACL/decrypt, frontend, klaim vs kode, secret, dan
dependensi. Polanya dari audit internal SealedPay (16 & 22 Des 2026).

## Cara pakai

1. Baca `checklists/AUDIT_CHECKLIST.md`, tentukan scope dan yang di luar scope.
2. Jalankan script bantu di `scripts/` pada repo target.
3. Setiap temuan wajib dibuktikan: PoC/test gagal dulu, baru dicatat.
   Area bersih dicatat buktinya, bukan sekadar "aman".
4. Tulis laporan dari `templates/SELF_AUDIT_TEMPLATE.md`.
5. Reviewer kedua (manusia/AI lain) memeriksa ulang tanpa secret apa pun.
6. Perbaiki, tambah regression test, verifikasi ulang, baru klaim selesai.

## Prinsip

- Bukti, bukan tebakan. Tidak ada "probably vulnerable".
- Severity jujur, jangan dilebihkan.
- Self-audit bukan audit independen; tulis apa adanya.
- Audit eksternal tetap wajib sebelum mainnet/dana nyata.
- Jangan pernah memasukkan secret/kunci ke repo atau laporan.
