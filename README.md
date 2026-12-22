# Audit Toolkit — untuk auditor eksternal SealedPay

Repository ini disiapkan untuk **auditor eksternal SealedPay**.
Isinya scope, fokus pemeriksaan, checklist, template laporan, dan
prosedur pelaporan temuan kepada project owner.

## Scope SealedPay

- **Repo target:** https://github.com/Simplemon-41/sealedpay
- **Demo live:** https://sealedpay.cmd.page/
- **Jaringan:** BSC testnet (chain 97), BNB Privacy Hackathon, Zama track.
  Deadline 15 Jan 2027 23:59 UTC.
- **Kontrak aktif** (audit-fix redeploy 16 Des 2026, dari README SealedPay):

  | Contract | Address |
  | --- | --- |
  | PayrollVault (cPAY, gasless) | `0x893b79b266988Dd05931738809e741Db13751E0f` |
  | PayrollVault (cUSDCMock, gasless) | `0xeFa9e7Eb65cE296d9d4098360cC91d954fe063dA` |
  | PayrollVault (cUSDCMock, first live run) | `0x61486F5C6B6e2ff65e55e251E15957C3caA47aea` |
  | cPAY (fixed supply 100M) | `0x03f858dAa54d72f3448051B221030757460F721f` |
  | PAY (public ERC-20) | `0x420c0D7ca289A1f85af50241e3e75Cc200FAC672` |
  | SimpleSwap | `0xc0E90EC0625226ae6e4453d4Ed65DAa4F77fAAc5` |
  | USDT mock | `0x7EaaCD8F2B8fF692a8B0cCD96D72dE438F87dA39` |
  | cUSDCMock (ERC-7984, Zama wrapper) | `0xbD875FBC6048461f703691793049Da082CeF9e78` |
  | USDCMock (underlying) | `0xF468c93b4F9c5Fc72698d0674B7C5c61ceD124DC` |

  Alamat superseded/pre-audit-fix di README SealedPay **di luar scope**
  kecuali untuk memeriksa frontend tidak lagi menunjuk ke sana.

## Fokus audit: ACL/decrypt auditor-only

Keputusan project owner (22 Des 2026): **total run auditor-only, tidak ada opsi
publicly decryptable.** Periksa terutama:

1. Gaji individu hanya bisa didecrypt vault + karyawan itu sendiri.
   Employer, auditor, dan publik tidak bisa.
2. Run total (euint128) hanya vault + auditor. Tidak ada jalur publik,
   termasuk fallback frontend saat permit auditor gagal.
3. Satu-satunya nilai publicly decryptable yang sah: sum-check boolean,
   dan amount unwrap/faucet yang memang by-design. Verifikasi tidak ada
   `makePubliclyDecryptable` lain yang menyentuh gaji/total.
4. ACL setiap handle baru hasil operasi FHE di-reapply dengan benar
   (`FHE.allowThis` + `FHE.allow` hanya pihak berhak).
5. Auditor ACL tidak bisa dicabut untuk handle lama; rotasi auditor
   hanya menahan handle berikutnya. `grantAuditor` tidak menolak
   employer/karyawan sebagai auditor (policy, bukan code) — nilai
   apakah ini perlu diperketat.
6. Replay, access control, overflow, double claim, forged finalize
   (KMS proof), operator grant window, gasless `claimFor` nonce/deadline.
7. Klaim README/WHITEPAPER vs kode, secret bocor, dependensi rentan.

Checklist lengkap: `checklists/AUDIT_CHECKLIST.md`.

## Titik awal: self-audit 22 Des 2026

SealedPay sudah diaudit internal 16 & 22 Des 2026
(`SECURITY_AUDIT.md` dan `SELF_AUDIT_20261222.md` di repo SealedPay;
contoh tersanitasi di `examples/`). Itu **titik awal, bukan pengganti
auditmu**: periksa ulang klaimnya, cari yang terlewat, dan jangan
percaya kesimpulan self-audit tanpa bukti sendiri.

## Prosedur kerja dan pelaporan temuan

1. Clone repo SealedPay, jalankan `forge test` (63/63 saat self-audit)
   dan script bantu di `scripts/` repo ini pada repo target.
2. Setiap temuan wajib bukti: PoC/test yang gagal dulu, baru dicatat.
   Tidak ada "probably vulnerable". Severity jujur, jangan dilebihkan.
3. Tulis laporan dari `templates/SELF_AUDIT_TEMPLATE.md` (sesuaikan
   judulnya jadi laporan audit eksternal), sertakan area bersih
   beserta buktinya, bukan sekadar "aman".
4. Kirim laporan kepada **project owner** melalui kanal yang disepakati,
   satu temuan satu entri: judul, severity, lokasi kode, PoC, dampak,
   saran perbaikan. Temuan kritis sampaikan duluan, jangan tunggu
   laporan lengkap.
5. Jangan publikasikan temuan sebelum project owner menyetujui, jangan
   sentuh mainnet/dana nyata, jangan masukkan secret/kunci ke laporan.

## Prinsip

- Bukti, bukan tebakan.
- Audit ini untuk testnet hackathon; audit eksternal profesional tetap
  wajib sebelum mainnet/dana nyata.
- Confidential bukan anonymous: alamat, timing, fungsi publik; yang
  tersembunyi hanya nilai. Nilai klaim SealedPay dari batas itu.
