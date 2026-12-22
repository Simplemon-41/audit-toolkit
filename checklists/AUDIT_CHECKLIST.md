# Checklist Audit

## Scope
- [ ] Kontrak/file dalam scope, versi/commit persis, yang di luar scope
- [ ] Deployment aktif vs source: alamat dan bytecode cocok

## Kontrak
- [ ] Access control tiap fungsi sensitif, role immutable atau bisa diganti siapa
- [ ] Replay: nonce, domain binding, signature malleability (s/v), deadline
- [ ] Overflow/underflow, unchecked block, batas tipe
- [ ] Reentrancy: callback token, CEI, nonReentrant
- [ ] Akuntansi: counter vs saldo nyata, invariant dibuktikan bukan dipercaya
- [ ] Zero-output/zero-amount, rounding, presisi desimal
- [ ] Front-running/sandwich: minOut, deadline, oracle

## ACL / Decrypt (confidential/FHE)
- [ ] Daftar semua handle terenkripsi dan siapa boleh decrypt
- [ ] Semua jalur publicly decryptable: memang disengaja?
- [ ] Fallback frontend tidak membuka jalur publik diam-diam
- [ ] Grant tidak bisa dicabut? Rotasi role bagaimana
- [ ] Nilai terdekripsi dibersihkan saat ganti wallet/akun

## Frontend
- [ ] XSS: innerHTML/dangerouslySetInnerHTML/eval
- [ ] Alamat kontrak dari input user diverifikasi sebelum grant/approve
- [ ] Durasi operator/allowance seminimal mungkin
- [ ] State UI lengkap vs state kontrak

## Klaim vs Kode
- [ ] README/docs/whitepaper: setiap klaim keamanan cocok dengan kode
- [ ] Angka (test count, alamat, URL) tidak basi
- [ ] Batasan yang diketahui ditulis, bukan disembunyikan

## Secret & Dependensi
- [ ] Scan secret di source, bundle, git history
- [ ] npm audit / OSV scan, CVE dicatat dengan keputusan sadar
- [ ] CSP/header keamanan hosting
