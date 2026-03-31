---
source: https://docs.ipor.io/fusion-for-institutions/institutional-grade-infrastructure
crawled_at: 2026-03-31T15:49:14.124369
---

Fusion is built on a foundation of strict asset segregation and standardized interoperability, mirroring the structure of **Separately Managed Accounts (SMAs)**.

## [hashtag](https://docs.ipor.io/fusion-for-institutions/institutional-grade-infrastructure\#segregated-mandate-vehicles)    **Segregated Mandate Vehicles**

Each **Fusion Vault** is an isolated **Mandate Vehicle** with:

- **Dedicated Custody:** Assets are owned directly by the specific vault contract and cannot be commingled across different vehicles.

- **Independent Configuration:** Every mandate has its own dedicated market whitelist, risk parameters, and fee structures.

- [**ERC-4626**](https://docs.ipor.io/build-on-fusion/architecture-overview/what-is-a-fusion-vault#erc4626) **Compliance:** The use of the industry-standard tokenized vault interface ensures seamless integration with institutional custody solutions, reporting tools, and collateral management systems.

- **Upgrade Safety:** Logic can be updated without the risk of corrupting existing vault data or asset balances, providing institutional-grade continuity.


## [hashtag](https://docs.ipor.io/fusion-for-institutions/institutional-grade-infrastructure\#modular-execution-adapters-the-fuse-system)    **Modular Execution Adapters (The Fuse System)**

The protocol interacts with external DeFi venues (e.g., Aave, Morpho, Uniswap) via **Execution Adapters**, referred to as [Fuses](https://docs.ipor.io/build-on-fusion/architecture-overview/what-is-a-fuse). These are immutable, stateless connectors that act as "pipes" between the vault and the market.

- **Curated Universe:** The Vault Curator defines the authorized "investment universe" by whitelisting specific Fuses. Assets never leave this defined environment.

- **Stateless Execution:** Fuses contain only the logic for protocol interaction; all assets and accounting remains within the vault's primary contract logic.


[PreviousExecutive Summary: The Prime Brokerage Protocol of DeFichevron-left](https://docs.ipor.io/fusion-for-institutions) [NextGovernance & Operational Controlchevron-right](https://docs.ipor.io/fusion-for-institutions/governance-and-operational-control)

Last updated 2 days ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject