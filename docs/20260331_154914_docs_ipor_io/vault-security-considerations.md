---
source: https://docs.ipor.io/fusion-for-liquidity-providers/vault-security-considerations
crawled_at: 2026-03-31T15:49:14.126320
---

When selecting a vault, there are several essential factors liquidity providers should keep in mind:

chevron-rightWho is the Fusion vault's Atomist? [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/vault-security-considerations#who-is-the-fusion-vaults-atomist)

IPOR Fusion allows [Atomists](https://docs.ipor.io/build-on-fusion/architecture-overview/quickstart) to run their public or private strategies and others to participate in profits. When selecting a vault, apart from APYs you may want to consider who is "behind the wheel" of the vault. This can be found on the web app interface in the "Atomist" column.

> _**Note**_ _: The Atomists own the Fusion vaults. For vault-specific questions, please contact the relevant Atomist in their dedicated channel on the IPOR Protocol Discord server, under the Atomist Support category._

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F3230227844-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FtCmHUPokv1qQ5OTCbUd2%252Fuploads%252Fef1sPplg2cfTWGoT80ER%252Fimage.png%3Falt%3Dmedia%26token%3D596f9555-2d84-40ab-a09c-77c54444b63e&width=768&dpr=3&quality=100&sign=28b0011f&sv=2)

chevron-rightWhat type of withdrawal method does the Fusion vault employ? [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/vault-security-considerations#what-type-of-withdrawal-method-does-the-fusion-vault-employ)

For certain strategies, such as leveraged looping or staking, it may not be prudent or possible to move assets quickly or cost-effectively. Depending on the vault's strategy, the Atomist may enable instant or scheduled withdrawals. This is particularly important if you need to access your liquidity promptly without waiting for the vault to make funds available. To learn more about the type of withdrawals, please refer to the [Withdrawing section](https://docs.ipor.io/fusion-for-liquidity-providers/user-guide/withdrawing).

chevron-rightWhat strategy is the Fusion vault implementing? [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/vault-security-considerations#what-strategy-is-the-fusion-vault-implementing)

One of the most important things to check is the strategy the vault is using. The easiest way to check the strategy is to look at the Fusion vaults page. You can learn more about each strategy in the [Fusion vault types](https://docs.ipor.io/fusion-for-liquidity-providers/fusion-vault-types) section.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F3230227844-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FtCmHUPokv1qQ5OTCbUd2%252Fuploads%252F1Tq7oi46GdgwFGgzcRkC%252Fhttps___content.gitbook.com_content_tCmHUPokv1qQ5OTCbUd2_blobs_77id7wqill1eZi14EZTo_CleanShot%2525202025-07-22%252520at%25252016.56.10%25402x.webp%3Falt%3Dmedia%26token%3Dbbbc0bad-1012-48df-873b-9e0e224f3463&width=768&dpr=3&quality=100&sign=66441a86&sv=2)

chevron-rightWhat is the timelock for vault changes? [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/vault-security-considerations#what-is-the-timelock-for-vault-changes)

Although the vaults themselves are not upgradable, many of the settings can be modified by the [Atomist](https://docs.ipor.io/build-on-fusion/architecture-overview/quickstart). Every change is subject to a minimum timelock set by the vault owner. The minimum timelock value indicates the amount of time you have from the moment the Atomist proposes a change to the vault's settings (such as changing the [Fuse](https://docs.ipor.io/build-on-fusion/architecture-overview/what-is-a-fuse) configuration) until it is implemented.

chevron-rightWhat is a Fusion vault's Risk Rating? [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/vault-security-considerations#what-is-a-fusion-vaults-risk-rating)

All IPOR Fusion vaults will soon receive independent risk ratings from [Xerberusarrow-up-right](https://www.xerberus.io/), marking the industry's first dedicated vault risk rating system.

Liquidity providers can quickly assess each vault's risk at a glance using the familiar credit-style rating scale (e.g., AAA, AA, A, BBB).

In addition, every Fusion vault will feature a direct link to a comprehensive risk rating report prepared by Xerberus. Liquidity providers are strongly encouraged to review this report in detail before depositing funds.

chevron-rightHow to get notified about strategy changes by the Atomist? [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/vault-security-considerations#how-to-get-notified-about-strategy-changes-by-the-atomist)

IPOR Fusion does not provide a notification system for proposed vault changes. However, each Atomist has a dedicated channel in the IPOR Labs Discord server. It's recommended that you join the channels for all Fusion vaults where you have funds to stay up to date on announcements from the [Atomists](https://docs.ipor.io/build-on-fusion/architecture-overview/quickstart). [Join the IPOR Labs Discord server.arrow-up-right](https://discord.gg/zGUZUY43FE)

If you want to learn more about IPOR Fusion security properties, consider the next sections.

[PreviousSecurity Featureschevron-left](https://docs.ipor.io/fusion-for-liquidity-providers/security-features) [NextDepositingchevron-right](https://docs.ipor.io/fusion-for-liquidity-providers/user-guide/depositing)

Last updated 3 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject