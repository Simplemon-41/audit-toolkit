# Audit Checklist

## Scope
- [ ] Contracts/files in scope, exact version/commit, and what is out of scope
- [ ] Active deployment versus source: addresses and bytecode match

## Contracts
- [ ] Access control on every sensitive function; which roles are immutable
      and who can change the rest
- [ ] Replay: nonce, domain binding, signature malleability (s/v), deadline
- [ ] Overflow/underflow, unchecked blocks, type bounds
- [ ] Reentrancy: token callbacks, checks-effects-interactions, nonReentrant
- [ ] Accounting: counters versus actual balances; invariants proven, not assumed
- [ ] Zero-output/zero-amount cases, rounding, decimal precision
- [ ] Front-running/sandwiching: minOut, deadline, oracle

## ACL / Decryption (confidential/FHE)
- [ ] Inventory of every encrypted handle and who may decrypt it
- [ ] Every publicly decryptable path: is it intentional?
- [ ] Frontend fallbacks do not silently open a public path
- [ ] Irrevocable grants? How does role rotation work?
- [ ] Decrypted values are cleared on wallet/account switch

## Frontend
- [ ] XSS: innerHTML/dangerouslySetInnerHTML/eval
- [ ] User-supplied contract addresses are verified before grant/approve
- [ ] Operator/allowance duration is as short as possible
- [ ] UI state is complete versus contract state

## Claims versus Code
- [ ] README/docs/whitepaper: every security claim matches the code
- [ ] Figures (test counts, addresses, URLs) are not stale
- [ ] Known limitations are documented, not hidden

## Secrets & Dependencies
- [ ] Secret scan across source, bundle, and git history
- [ ] npm audit / OSV scan; CVEs recorded with a conscious decision
- [ ] CSP / hosting security headers
