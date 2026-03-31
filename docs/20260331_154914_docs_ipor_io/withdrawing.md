---
source: https://docs.ipor.io/fusion-for-liquidity-providers/user-guide/withdrawing
crawled_at: 2026-03-31T15:49:14.126524
---

Withdrawing from Fusion vaults depends on the type of vault. Please refer to the next subsections to learn more.

chevron-rightInstant Withdrawal [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/user-guide/withdrawing#instant-withdrawal)

Vaults that support the instant withdrawal method allow users to withdraw their assets immediately without any waiting period. This is particularly true for vaults with liquid strategies, such as a lending optimizer vault.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F3230227844-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FtCmHUPokv1qQ5OTCbUd2%252Fuploads%252FnS8h2naYLm2JZ8AUSXXR%252Fimage.png%3Falt%3Dmedia%26token%3D058beb6f-f236-4574-95fe-5682b877b1c2&width=768&dpr=3&quality=100&sign=352e5302&sv=2)

chevron-rightScheduled Withdrawal [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/user-guide/withdrawing#scheduled-withdrawal)

Withdrawing from some types of Fusion vaults (like leveraged looping) requires unwinding a complex \[leveraged\] position. As a result, withdrawals must be scheduled in advance to give the Atomist sufficient time to prepare the necessary liquidity.

Scheduling a withdrawal is a two-step process:

1. **Request Withdrawal**: First, submit a withdrawal request. The vault manager has a specific time, individually specified for each vault, to process and fulfill it. Monitor the withdrawal page to check the status.

2. **Finalize Withdrawal**: Once the vault owner approves the request, the funds will become available for withdrawal.


> NOTE: Missing the withdrawal window will restart the two-step process and incur an additional [Offboarding Contribution](https://docs.ipor.io/fusion-for-liquidity-providers/user-guide/vault-fees/onboarding-and-offboarding-contributions), if this is levied in the respective vault.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F3230227844-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FtCmHUPokv1qQ5OTCbUd2%252Fuploads%252FDn7droVD1geDvprIz4OF%252Fimage.png%3Falt%3Dmedia%26token%3D0a5b0cf4-03b7-450a-aaeb-909c5279aada&width=768&dpr=3&quality=100&sign=59c84a90&sv=2)

chevron-rightHybrid Withdrawal [hashtag](https://docs.ipor.io/fusion-for-liquidity-providers/user-guide/withdrawing#hybrid-withdrawal)

All vaults have hybrid withdrawals enabled, which means that they can support both scheduled and instant withdrawals. If a scheduled withdrawal vault has a buffer of liquid assets, it may permit instant withdrawals when the requested amount is equal to or less than the available (unused) liquidity.

[PreviousWhy is my position worth less than my deposit?chevron-left](https://docs.ipor.io/fusion-for-liquidity-providers/user-guide/depositing/why-is-my-position-worth-less-than-my-deposit) [NextTracking Your Positionchevron-right](https://docs.ipor.io/fusion-for-liquidity-providers/user-guide/tracking-your-position)

Last updated 2 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject