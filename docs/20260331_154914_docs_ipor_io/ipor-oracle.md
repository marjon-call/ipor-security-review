---
source: https://docs.ipor.io/ipor-derivatives/developers-docs/ipor-oracle
crawled_at: 2026-03-31T15:49:14.132495
---

> ### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/ipor-oracle\#someones-sitting-in-the-shade-today-because-someone-planted-a-tree-a-long-time-ago)    “Someone’s sitting in the shade today because someone planted a tree a long time ago.”
>
> Warren Buffet

### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/ipor-oracle\#oracle-structure)    Oracle structure

Oracle structure consists of 2 contracts and an off-chain component.

1. Rate calculation contract: [https://etherscan.io/address/0x9D4BD8CB9DA419A9cA1343A5340eD4Ce07E85140arrow-up-right](https://etherscan.io/address/0x9D4BD8CB9DA419A9cA1343A5340eD4Ce07E85140)



This stateless contract fetches the data from all the protocols supported by IPOR Index and runs all the calculations to compute IPOR Rate.

2. Oracle contract
This contract keeps the state of the IPOR rate and IBT. Oracle contract allows for permissionless update of the IPOR rate (as long as requested is willing to cover the gas costs associated with the rate calculation) by invoking updateIndex(asset Address) function.

3. Rate publication off-chain oracle service.
This service reads the value calculated in the rate calculation contract are publishes it to the IPOR Oracle contract. This is mainly done due to gas optimization reasons.


#### [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/ipor-oracle\#public-functions)    Public Functions

Function

Notes

[getIndexarrow-up-right](https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876#readProxyContract#F3) (address asset)

It returns the most recently published IPOR value for a given asset.

[getAccruedIndexarrow-up-right](https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876#readProxyContract#F2)(uint256 calcTimestamp, address asset)

It returns the structure with:
\- the most recent IPOR Index
\- IBT as calculated to the current timestamp. See calculateAccruedIbtPrice

[calculateAccruedIbtPricearrow-up-right](https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876#readProxyContract#F1) (address asset, uint256 calcTimestamp)

For a given asset it calculates the current value of IBT considering the time passed from the last IPOR publication. Change in IBT is made based on the recently published IPOR.

[updateIndexarrow-up-right](https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876#writeProxyContract#F12) (address asset, uint256 value)

Function available only to whitelisted addresses. It allows for IPOR publication. This function will also trigger a recalculation of IBT.

[updateIndexarrow-up-right](https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876#writeProxyContract#F13) (address asset)

Function available only to whitelisted addresses. When invoked, it will make a request to [index-calculating smart contractarrow-up-right](https://etherscan.io/address/0x9D4BD8CB9DA419A9cA1343A5340eD4Ce07E85140) (also used by the off-chain oracle) publish the index, and return value (same sa getIndex)

[updateIndexesarrow-up-right](https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876#writeProxyContract#F14) (address\[\] assets, uint256\[\] values)

Allows IPOR updating for multiple assets simultaneously.

[addUpdaterarrow-up-right](https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876#writeProxyContract#F2) (address updater)

Available for Owner only. Adds address to whitelist of IPOR index updaters

[removeUpdaterarrow-up-right](https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876#writeProxyContract#F7) (address updater)

Available for Owner only. Removes address from the whitelist of IPOR index updaters

[addAssetarrow-up-right](https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876#writeProxyContract#F1) (address asset, uint256 updateTimestamp

Available for Owner only. Adds asset for which IPOR can be compiled.

[removeAssetarrow-up-right](https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876#writeProxyContract#F6) (address asset)

Available for Owner only. It removes asset.

[PreviousV2 changeschevron-left](https://docs.ipor.io/ipor-derivatives/developers-docs/v2-changes) [NextDecentralizing IPORchevron-right](https://docs.ipor.io/ipor-derivatives/developers-docs/decentralizing-ipor)

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject