# Audit Toolkit — for the external auditor of SealedPay

This repository is prepared for the **external auditor of SealedPay**.
It contains the audit scope, areas of focus, a checklist, a report
template, and the procedure for reporting findings to the project owner.

## SealedPay scope

- **Target repository:** https://github.com/Simplemon-41/sealedpay
- **Live demo:** https://sealedpay.cmd.page/
- **Network:** BSC testnet (chain 97), BNB Privacy Hackathon, Zama track.
  Deadline 15 Jan 2027 23:59 UTC.
- **Active contracts** (audit-fix redeploy, 16 Dec 2026, per the SealedPay
  README):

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

  Superseded / pre-audit-fix addresses in the SealedPay README are
  **out of scope**, except to verify the frontend no longer points to them.

## Audit focus: auditor-only ACL / decryption

Project-owner decision (22 Dec 2026): **the run total is auditor-only;
there is no publicly decryptable option.** Please examine in particular:

1. An individual salary can be decrypted only by the vault and that
   employee. The employer, the auditor, and the public cannot.
2. The run total (euint128) is accessible only to the vault and the
   auditor. There is no public path, including a frontend fallback when
   the auditor permit fails.
3. The only legitimately publicly decryptable values are the sum-check
   boolean and the unwrap/faucet amounts, which are public by design.
   Verify that no other `makePubliclyDecryptable` call touches salaries
   or the run total.
4. The ACL of every new handle produced by an FHE operation is correctly
   reapplied (`FHE.allowThis`, plus `FHE.allow` only for entitled parties).
5. Auditor ACL grants cannot be revoked for existing handles; auditor
   rotation only withholds future handles. `grantAuditor` does not reject
   the employer or an employee as auditor (policy, not code) — assess
   whether this should be tightened.
6. Replay, access control, overflow, double claim, forged finalize
   (KMS proof), operator grant window, and the gasless `claimFor`
   nonce/deadline.
7. README/WHITEPAPER claims versus code, leaked secrets, and vulnerable
   dependencies.

Full checklist: `checklists/AUDIT_CHECKLIST.md`.

## Starting point: self-audit of 22 Dec 2026

SealedPay was audited internally on 16 and 22 Dec 2026
(`SECURITY_AUDIT.md` and `SELF_AUDIT_20261222.md` in the SealedPay
repository; a sanitised example is in `examples/`). That is a
**starting point, not a substitute for your audit**: re-verify its
claims, look for what it missed, and do not trust its conclusions
without your own evidence.

## Working procedure and reporting findings

1. Clone the SealedPay repository, run `forge test` (63/63 at the time
   of the self-audit), and run the helper scripts in this repository's
   `scripts/` directory against the target repository.
2. Every finding requires evidence: a failing PoC/test first, then the
   write-up. No "probably vulnerable". Severity must be honest, never
   inflated.
3. Write the report from `templates/SELF_AUDIT_TEMPLATE.md` (retitle it
   as an external audit report), including clean areas together with
   their evidence, not merely "safe".
4. Send the report to the **project owner** through the agreed channel,
   one finding per entry: title, severity, code location, PoC, impact,
   and suggested fix. Report critical findings immediately; do not wait
   for the complete report.
5. Do not publish findings before the project owner approves, do not
   touch mainnet or real funds, and do not include secrets or keys in
   the report.

## Principles

- Evidence, not guesswork.
- This audit covers a testnet hackathon build; a professional external
  audit remains mandatory before mainnet or real funds.
- Confidential is not anonymous: addresses, timing, and functions are
  public; only values are hidden. Assess SealedPay's claims against
  that boundary.
