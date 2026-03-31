---
source: https://docs.ipor.io/fusion-for-liquidity-providers/security-features
crawled_at: 2026-03-31T15:49:14.126220
---

chevron-rightSiloed Risk Management [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/security-features#siloed-risk-management)

IPOR Fusion's modular architecture isolates risks within individual vaults, ensuring that potential losses in one vault do not affect others. Risks are siloed to the particular markets and assets a vault is connected with via Fuses and substrates. This design bolsters security by preventing risk spillover across the ecosystem, empowering investors to choose strategies that match their risk appetite.

chevron-rightModular Architecture [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/security-features#modular-architecture)

Modularity is a cornerstone innovation of the IPOR Fusion infrastructure, enabling:

- Isolated risk management.

- Reusability of existing components in new strategies.

- Seamless strategy upgrades.

- Trust-minimized third-party strategy management.

- Onchain market and asset enforcement.

- Flexible access configurations.

- Efficient fee and reward mechanisms.

- Onchain governance enabled.

- Integration of Guardians for proactive risk monitoring and protective measures.


All Fusion vaults adhere to the ERC-4626 standard, ensuring exceptional interoperability, simplicity, transparency, and composability.

chevron-rightBalance Fuses [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/security-features#balance-fuses)

Fusion's accounting uses [Balance Fuses](https://docs.ipor.io/build-on-fusion/developer-guide/balance-fuses). That means the vaults account for them self. While other vaults require "trust me bro" accounting fed from offchain by the curator, Fusion vaults known their own balance.

chevron-rightAudits [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/security-features#audits)

Fusion is [audited](https://docs.ipor.io/build-on-fusion/developer-guide/security-and-audits).

chevron-rightActive Risk Monitoring [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/security-features#active-risk-monitoring)

To ensure ongoing security, the IPOR Fusion infrastructure supports guardian roles that can be assigned to specialized security firms such as smart contract exploit detectors. These entities actively monitor onchain risks and can take immediate protective actions, such as pausing strategies if anomalies are detected.

An [Atomist](https://docs.ipor.io/build-on-fusion/architecture-overview/quickstart) could also delegate a special Alpha role to recall funds from external protocols to the vault in case of threats.

Other risk modules can be built and customized, such as monitoring for things like asset depegs, economic risks, and more.

This proactive approach reduces the likelihood of loss, reinforcing the integrity of vault assets.

[PreviousFusion Vault Typeschevron-left](https://docs.ipor.io/fusion-for-liquidity-providers/fusion-vault-types) [NextVault Security Considerationschevron-right](https://docs.ipor.io/fusion-for-liquidity-providers/vault-security-considerations)

Last updated 2 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject