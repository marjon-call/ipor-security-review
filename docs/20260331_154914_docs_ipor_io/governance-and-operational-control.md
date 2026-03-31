---
source: https://docs.ipor.io/fusion-for-institutions/governance-and-operational-control
crawled_at: 2026-03-31T15:49:14.124524
---

Fusion enables a clear **Separation of Duties** through a hierarchical [Role-Based Access Control](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step/access-management) (RBAC) system. This ensures that strategy execution remains bounded by administrative guardrails.

## [hashtag](https://docs.ipor.io/fusion-for-institutions/governance-and-operational-control\#operational-roles)    **Operational Roles**

- **Portfolio Manager/Vault Curator (“** [**Atomist**](https://docs.ipor.io/build-on-fusion/architecture-overview/quickstart) **”):** Acts as the primary strategy or mandate architect, defining the "Walled Garden" environment. They select the approved assets, Execution Adapters (Fuses), and risk bounds.

- **Strategy Executor (“** [**Alpha**](https://docs.ipor.io/build-on-fusion/architecture-overview/publish-your-docs) **”):** Operates like a trader with **limited API keys**. They are free to execute active strategies and rebalance positions, but only within the pre-defined execution envelope. They cannot exfiltrate funds or interact with unauthorized protocols.

- **Risk Manager:** Monitors exposure in real-time and adjusts safety parameters as market conditions evolve. This role can be integrated with professional external risk providers to provide continuous parameter optimization, market stress testing, and quantitative risk modeling.

- **Emergency Controller (“Guardian”):** A specialized responder role capable of pausing operations or cancelling scheduled transactions with zero delay during market anomalies or security events. This role is designed to be integrated with real-time monitoring solutions to enable automated responses to detected threats.


## [hashtag](https://docs.ipor.io/fusion-for-institutions/governance-and-operational-control\#execution-control-and-delay-management)    Execution Control & Delay Management

Fusion provides granular control over how and when governance actions are finalized:

- **Flexible Timelocks:** Different accounts assigned to the same role can have different execution delays. A cold-storage **Multisig** can be configured with zero delay for emergency responses, while an operational **EOA (Externally Owned Account)** could be subject to a mandatory 24-hour timelock for the same role.

- **Global Safety Margins:** The **Owner** can enforce global minimum execution delays per role. This ensures that sensitive changes (e.g., modifying fee structures or adding new fuses) always provide a predictable audit window for stakeholders before completion.


## [hashtag](https://docs.ipor.io/fusion-for-institutions/governance-and-operational-control\#institutional-tooling-and-automation)    **Institutional Tooling & Automation**

To support programmatic strategy execution, Fusion provides a comprehensive [**Python SDK**](https://docs.ipor.io/build-on-fusion/alpha/sdk). This allows Portfolio Managers to implement complex logic and automate rebalancing workflows without writing Solidity code, maintaining operational efficiency while staying strictly within the vault's secure execution envelope.

## [hashtag](https://docs.ipor.io/fusion-for-institutions/governance-and-operational-control\#transparency-and-auditability)    **Transparency & Auditability**

Every governance action, parameter change, and strategy interaction is recorded as a discrete onchain event. This provides a permanent, **event-level audit trail** for compliance officers, risk ratings agencies, insurers, and external regulators.

#### [hashtag](https://docs.ipor.io/fusion-for-institutions/governance-and-operational-control\#undefined)

[PreviousInstitutional-Grade Infrastructurechevron-left](https://docs.ipor.io/fusion-for-institutions/institutional-grade-infrastructure) [NextProgrammable Risk & Circuit Breakerschevron-right](https://docs.ipor.io/fusion-for-institutions/programmable-risk-and-circuit-breakers)

Last updated 2 days ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject