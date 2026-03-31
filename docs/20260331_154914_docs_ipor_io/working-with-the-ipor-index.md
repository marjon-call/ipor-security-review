---
source: https://docs.ipor.io/ipor-derivatives/ipor-index/working-with-the-ipor-index
crawled_at: 2026-03-31T15:49:14.128451
---

There are at least three ways to query IPOR Index. Each way to query an index has its intended use and has certain advantages.

## [hashtag](https://docs.ipor.io/ipor-derivatives/ipor-index/working-with-the-ipor-index\#reading-ipor)    Reading IPOR

**From the oracle contract**

- It's the most gas efficient, as reading the values on-chain does not require complex calculations or calls to external contracts.

- It provides additional params such as exponential moving average or exponential moving variance calculated on-chain

- It allows for calculating the average IPOR rate between 2 points in time, thanks to the IBT.

- IPOR swaps use this method to read the IPOR rate


[https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876#readProxyContractetherscan.iochevron-right](https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876#readProxyContract)

Copy

```
getIndex(asset address) // pass address of ERC token for which to read IPOR
```

If you want to read the value of IPOR along with the most recent IBT value then use

Copy

```
getAccruedIndex(asset address, timestamp uint256)
// pass address of ERC token for which to read IPOR,
// and current timestamp
```

### [hashtag](https://docs.ipor.io/ipor-derivatives/ipor-index/working-with-the-ipor-index\#from-the-index-calculation-contract)    **From the index calculation contract**

- It provides the real-time IPOR for a given block.


[https://etherscan.io/address/0x9D4BD8CB9DA419A9cA1343A5340eD4Ce07E85140#readProxyContractetherscan.iochevron-right](https://etherscan.io/address/0x9D4BD8CB9DA419A9cA1343A5340eD4Ce07E85140#readProxyContract)

Copy

```
calculateIpor(asset address) // pass address of ERC token for which to calculate IPOR
```

**From the API**

- Does not require a connection to the blockchain

- It provides historical data.

- Does not require any authentication, and it's free to query.


[https://api.ipor.io/data/chartsapi.ipor.iochevron-right](https://api.ipor.io/data/charts)

Currently, the front-end application uses API for reading the IPOR to display the charts. A dedicated API will be provided.

## [hashtag](https://docs.ipor.io/ipor-derivatives/ipor-index/working-with-the-ipor-index\#publishing-ipor)    Publishing IPOR

Because the calculation of IPOR is done on-chain in the calculation index, it is possible for specific DAO-appointed validators to run an on-chain update of the oracle contract. Albeit not the most gas efficient, it may be beneficial in some cases to force an update of IPOR if you rely on the most recent data in our integration.

[https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876#writeProxyContractetherscan.iochevron-right](https://etherscan.io/address/0x421C69EAa54646294Db30026aeE80D01988a6876#writeProxyContract)

Copy

```
updateIndex(asset address)
```

[PreviousWhat is the IPOR Indexchevron-left](https://docs.ipor.io/ipor-derivatives/ipor-index/what-is-the-ipor-index) [NextIPOR stETH Indexchevron-right](https://docs.ipor.io/ipor-derivatives/ipor-index/ipor-steth-index)

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject