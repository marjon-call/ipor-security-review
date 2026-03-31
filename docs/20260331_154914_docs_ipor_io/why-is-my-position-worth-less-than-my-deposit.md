---
source: https://docs.ipor.io/fusion-for-liquidity-providers/user-guide/depositing/why-is-my-position-worth-less-than-my-deposit
crawled_at: 2026-03-31T15:49:14.129081
---

If your Fusion Vault position's value is less than your initial deposit, several factors could be at play.

The most common reason is the vault's strategy, which can cause short-term fluctuations in Net Asset Value (NAV). This is particularly true for strategies involving borrowing and swapping assets, especially those with leveraged looping. For instance, even minor shifts in a stablecoin's peg can lead to small, yet measurable, NAV fluctuations. Consider a scenario where the vault has borrowed USDC and swapped it for USDe. If the USDC/USDe exchange rate, as reported by the market price oracle, drops from 1.00 to 0.999, the vault's NAV will decrease. Consequently, the share price and the value of each user's position will also fall. The extent of this fluctuation depends on the vault's leverage. Historically, such exchange rate imbalances tend to correct themselves over time, as illustrated in the following example:

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F3230227844-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FtCmHUPokv1qQ5OTCbUd2%252Fuploads%252FJMGKWWgSO1jy041yGAZu%252FCleanShot%25202025-12-16%2520at%252016.54.06%25402x.png%3Falt%3Dmedia%26token%3D3da3ccf5-4ca9-405a-920f-68eff0a7296d&width=768&dpr=3&quality=100&sign=e76d5237&sv=2)

See also:

[Share Price Dynamics](https://docs.ipor.io/build-on-fusion/atomists/curating-a-fusion-vault/share-price-dynamics)

[Understanding Performance of a Vault](https://docs.ipor.io/build-on-fusion/atomists/curating-a-fusion-vault/understanding-performance-of-a-vault)

[PreviousDepositingchevron-left](https://docs.ipor.io/fusion-for-liquidity-providers/user-guide/depositing) [NextWithdrawingchevron-right](https://docs.ipor.io/fusion-for-liquidity-providers/user-guide/withdrawing)

Last updated 2 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject