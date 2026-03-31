---
source: https://docs.ipor.io/build-on-fusion/architecture-overview/general
crawled_at: 2026-03-31T15:49:14.133027
---

> IPOR Fusion's architecture is modular, built with flexibility and composability in mind.

It consists of three core elements:

- [**Vaults**](https://docs.ipor.io/build-on-fusion/architecture-overview/what-is-a-fusion-vault) (ERC4626 compliant) accept deposits and put capital to work by deploying it in a series of strategies that will be dynamically managed by Alpha Keepers (Alphas for short);

- [**Fuses**](https://docs.ipor.io/build-on-fusion/architecture-overview/what-is-a-fuse) are small contracts that connect vaults with specific actions within DeFi protocols;

- [**Atomists**](https://docs.ipor.io/build-on-fusion/architecture-overview/quickstart) are curators that design the strategy of the vault;

- [**Alphas**](https://docs.ipor.io/build-on-fusion/architecture-overview/publish-your-docs) are the off-chain agents or bots responsible for maintaining the strategy operations of a specific vault. They run off-chain automated software to optimize asset allocation by calling functions on Fuses within the limits set by the Atomist.


![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F1011095567-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FoaErR6oxxmjeJRJYOuXH%252Fuploads%252Fr6GJBwIrKJksO9ITDHbK%252FChart-3.jpg%3Falt%3Dmedia%26token%3Dda8b80e5-c168-4525-a5fc-2cac4b9448b0&width=768&dpr=3&quality=100&sign=2856ac2&sv=2)

Diagram of operational vaults with fuses and alpha connected

## [hashtag](https://docs.ipor.io/build-on-fusion/architecture-overview/general\#asset-ownership)    Asset Ownership

All deposited assets are held by the vault and can not be shared in any way between multiple vaults. That makes things like taking loans against deposited assets possible so that the strategies like leveraged looping are possible on Fusion.

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2F1011095567-files.gitbook.io%2F%7E%2Ffiles%2Fv0%2Fb%2Fgitbook-x-prod.appspot.com%2Fo%2Fspaces%252FoaErR6oxxmjeJRJYOuXH%252Fuploads%252FKyx9Svup18B05xH1rUsn%252FScreenshot%25202024-09-12%2520at%25209.27.00%2520AM.png%3Falt%3Dmedia%26token%3D987eab49-26fa-4708-b93f-64aecdf71fc0&width=768&dpr=3&quality=100&sign=21c76556&sv=2)

## [hashtag](https://docs.ipor.io/build-on-fusion/architecture-overview/general\#upgradability-and-configuration)    Upgradability and Configuration

Vaults and fuses are not upgradable. Their functionality, however, can be extended by connecting new fuses, or removing unused fuses. Vaults allow for a certain degree of configuration (see more here: [Configuration](https://docs.ipor.io/build-on-fusion/atomists/vault-configuration-step-by-step))

[PreviousFusion Introductionchevron-left](https://docs.ipor.io/build-on-fusion) [NextWhat is a Fusion vault?chevron-right](https://docs.ipor.io/build-on-fusion/architecture-overview/what-is-a-fusion-vault)

Last updated 1 month ago

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject