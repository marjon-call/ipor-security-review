---
source: https://docs.ipor.io/build-on-fusion/atomists/curating-a-fusion-vault/on-and-offboarding-contributions
crawled_at: 2026-03-31T15:49:14.135793
---

circle-info

Read first: [What are On- and Offboarding Contributions?](https://docs.ipor.io/fusion-for-liquidity-providers/user-guide/vault-fees/onboarding-and-offboarding-contributions)

This document is intended to serve as a decision-making aid for Atomists who are considering whether or not to charge on- or offboarding contributions in their Fusion vault.

In principle, any Fusion vault can charge on- and offboarding contributions. They can either be set when the vault is created or added later. The amount of the contributions can also be changed.

## [hashtag](https://docs.ipor.io/build-on-fusion/atomists/curating-a-fusion-vault/on-and-offboarding-contributions\#when-can-it-make-sense-to-charge-contributions)    When can it make sense to charge contributions?

There are some fusion vaults that contain strategies whose execution is associated with costs. The classic example is a leveraged looping vault. For example, the user deposits asset A, which is then deposited by the vault as collateral on a credit market to borrow asset B, which is then swapped into asset A and also deposited on the credit market. Each swap in these loops is associated with costs, the amount of which depends on the A/B exchange rate and the DEX fees. Transaction costs are not considered here.

These costs are socialized in the vault and reflected in the share prices.

If a new looping vault is set up, which must first grow, each new user deposit causes the leverage to initially decrease and then increase again through further looping, incurring costs that are socialized. This leads to the growth of the share price being lower than it should be based on the profitability of the strategy. In extreme cases, it can even lead to share prices falling even though the strategy is profitable:

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F1011095567-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FoaErR6oxxmjeJRJYOuXH%252Fuploads%252FUerwnW5QKJVNQv7Sx9jt%252Funknown.png%3Falt%3Dmedia%26token%3D31b47a44-7072-4830-ae32-e2f9ab333862&width=768&dpr=3&quality=100&sign=16af0213&sv=2)

_Example: falling share price despite positive 7d APY_

This result can be frustrating for existing users, as they pay for new users to join the vault. A vault with a declining share price can also discourage new users.

On- and offboarding contributions in such vaults would be a way to create more fairness between individual users, as they lead to an increase in the share price. The amount of the contribution should roughly correspond to the costs that experience shows when opening a new leveraged position.

However, charging contributions also has disadvantages, as they could be perceived as a hindrance by users themselves or could impair the composability of the vault.

Ultimately, each Atomist must assess the vault's goals and target audience and, based on this analysis, decide whether or not to charge a contribution. If fairness and a rising share price are particularly important, the Atomist could even choose to slightly overcharge, so that the share price still does not decrease even with unfavorable swap conditions. If integrability is particularly important, the Atomist could also charge a low contribution or even waive a contribution altogether.

[PreviousShare Price Dynamicschevron-left](https://docs.ipor.io/build-on-fusion/atomists/curating-a-fusion-vault/share-price-dynamics) [NextUnderstanding Performance of a Vaultchevron-right](https://docs.ipor.io/build-on-fusion/atomists/curating-a-fusion-vault/understanding-performance-of-a-vault)

Last updated 2 months ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject