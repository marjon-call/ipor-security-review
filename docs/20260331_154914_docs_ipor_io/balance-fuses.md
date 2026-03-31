---
source: https://docs.ipor.io/build-on-fusion/developer-guide/balance-fuses
crawled_at: 2026-03-31T15:49:14.136942
---

#### [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/balance-fuses\#short-summary)    Short Summary

**Balance fuses shift accounting and validation from opaque, manual, and mutable off-chain spreadsheets to small, auditable, onchain modules that read vault state and market data, enforce whitelists/constraints, and produce verifiable outputs.** That architectural change gives permissionless verification, immutable audit trails, and automated enforcement — properties that Excel cannot provide.

* * *

> How do Balance Fuses in IPOR Fusion work, and why do they offer more security than Excel spreadsheets in offchain accounting (as seen in other protocols like Stream Finance)?

IPOR Fusion’s **balance fuses** are a concrete example of how onchain, composable guards can replace fragile off-chain bookkeeping (like Excel) and give vaults provable, auditable accounting and behavior. Below is explained what they are, how they work (at a technical level you can audit), and exactly why that is materially more secure than maintaining off-chain spreadsheets.

## [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/balance-fuses\#what-a-balance-fuse-is-short)    What a “balance fuse” is (short)

A **balance fuse** in IPOR Fusion is an onchain, market-specific fuse module whose job is to _determine and/or validate balances for a market or integration_ and to enforce constraints the vault relies on when routing assets through external protocols. Balance fuses are one type of “fuse” in the Fusion architecture — small, purpose-built, immutable onchain components that the vault calls when performing actions.

## [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/balance-fuses\#how-they-work-mechanics-you-can-audit)    How they work — mechanics you can audit

1. **Onchain interface** — balance fuses implement a defined interface (e.g. `IMarketBalanceFuse`) exposing functions such as a market-balance query (get user/market balance in USD or shares). That means external actors (and auditors) can call and inspect exactly how balances are derived.

2. **Vault-level accounting remains authoritative** — The fuse itself _never holds funds or persistent accounting state_; the vault remains the single source of truth for tokens/shares. The fuse is a verification/adapter layer that reads vault state, reads market/substrate data (oracles, onchain positions), and returns validated numbers or allows/blocks actions. This reduces complexity and centralizes accounting to an auditable smart contract. It allows also for instant withdrawals (if configured for the vault) with accurate share valuation.

3. **Market-specific logic & whitelisting** — a balance fuse is written for a particular market/substrate and can include checks like allowed assets, allowed method signatures, and validation constraints. Vaults can be configured only to accept whitelisted/verified fuses and markets, and non-whitelisted custom fuses trigger alerts in the Fusion UI. That restricts what external integrations can do.

4. **Price oracles & middleware tie-ins** — balance fuses integrate with Fusion’s price oracle middleware and market substrate configs so the numeric balances they return are grounded in onchain price feeds and standardized market identifiers (not an off-chain spreadsheet cell someone updated).

5. **Immutable, auditable code** — fuses are immutable (non-upgradable) pieces of code: you can review their logic onchain or in the project repo and reason about exactly how a balance was computed. Every call and event is logged on the blockchain.


## [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/balance-fuses\#why-this-is-more-secure-than-excel-off-chain-accounting-concrete-comparisons)    Why this is more secure than Excel/off-chain accounting (concrete comparisons)

**1) Immutability vs. silent edits**

- Excel: a spreadsheet cell can be changed, copied, or deleted without an immutable audit trail. A malicious or accidental edit can silently change reported balances.

- Balance fuse: logic lives onchain and is immutable (or at least upgrade paths are explicit and auditable). Any change requires a transaction and is visible onchain.


**2) Single source of truth vs. manual reconciliation**

- Excel: reconciliation requires manual imports/exports from multiple protocols and human consolidation — error-prone and inconsistent.

- Fusion: the vault is the authoritative contract; fuses read the vault and onchain markets directly and return validated numbers. No manual patching of “what the ledger says.”


**3) Permissioned behavior vs. ad-hoc scripts**

- Excel: operators often use ad-hoc scripts or spreadsheets to decide swaps/allocations; those scripts can call unsafe contracts or be manipulated.

- Balance fuses: constrain what external protocols/methods are allowed (whitelists, allowed signatures) and can refuse actions that would break rules. Non-whitelisted fuses trigger UI alerts.


**4) Onchain verifiability vs. opaque off-chain proofs**

- Excel: even with csv exports, a counterparty or auditor must trust that the exported file was correct; proving the file maps to onchain state is extra work.

- Balance fuse: anyone can call the same onchain functions, re-derive balances from onchain data, and verify results match what the vault used — cryptographically verifiable.


**5) Event logs & monitoring vs. manual logs**

- Excel: change history depends on systems (file history, emails); detection of tampering or mistakes is slow.

- Balance fuse + vault: every call, rebalancing, or state change emits events onchain. The system can emit alerts when a non-whitelisted fuse is used or when constraints are violated, enabling automated monitoring.


## [hashtag](https://docs.ipor.io/build-on-fusion/developer-guide/balance-fuses\#practical-examples-what-a-balance-fuse-prevents)    Practical examples (what a balance fuse prevents)

- A bad agent tries to report inflated collateral or misprice an Illiquid token in a spreadsheet to justify an unsafe leverage step → onchain fuse uses oracle data and vault accounting and rejects the action.

- A manager wants to route funds into a non-whitelisted market with custom call signatures → vault/fuse whitelists prevent the call or trigger alarms before funds move.


[PreviousDeveloping a Fusechevron-left](https://docs.ipor.io/build-on-fusion/developer-guide/developing-a-fuse) [NextGeneral share price calculation ruleschevron-right](https://docs.ipor.io/build-on-fusion/developer-guide/general-share-price-calculation-rules)

Last updated 2 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject