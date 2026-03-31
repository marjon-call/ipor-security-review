---
source: https://docs.ipor.io/ipor-derivatives/developers-docs/working-with-ipor-router
crawled_at: 2026-03-31T15:49:14.132015
---

IPOR Protocol utilizes a diamond proxy pattern to interact with every contract in the suite. The IPOR Router is an entry point to the entire IPOR Protocol. To interact with IPOR, you should call the methods directly on the router. The calls will be delegated to the relevant contract.

Router ABI and address can be found here: [IPOR Protocol Router](https://docs.ipor.io/ipor-derivatives/developers-docs/deployed-contracts/contracts-overview#ipor-protocol-router)

## [hashtag](https://docs.ipor.io/ipor-derivatives/developers-docs/working-with-ipor-router\#calling-functions-on-the-router-from-etherscan)    Calling functions on the router from Etherscan

Etherscan does not allow importing ABI for the contract that uses the structure of Diamond Proxy. The "one proxy - many implementations" pattern is not yet supported at the time of writing this documentation.

If you still want to use Etherscan to interact with the IPOR Router, you can do it by using custom ABI:

1. Given **you are logged** in to Etherscan, go to [https://etherscan.io/mycustomabiarrow-up-right](https://etherscan.io/mycustomabi)

2. Click "Add."

3. Fill the form with the following:



1. Title: **IPOR Protocol**

2. Address: **0x16d104009964e694761C0bf09d7Be49B7E3C26fd**

3. Custom ABI: Use the contents of the file from this repository
      [https://github.com/IPOR-Labs/ipor-abi/blob/main/mainnet/mainnet-ethereum/abis/ugly/IporProtocolRouterProxy.abi.jsonarrow-up-right](https://github.com/IPOR-Labs/ipor-abi/blob/main/mainnet/mainnet-ethereum/abis/ugly/IporProtocolRouterProxy.abi.json)


After adding this custom setup, you can call the functions directly on the IPOR Router. Etherscan, as long as you're logged in, will show more methods when you open the router page:

![](https://docs.ipor.io/~gitbook/image?url=https%3A%2F%2Fcontent.gitbook.com%2Fcontent%2FOtovJE7zoKEcRr7kInUn%2Fblobs%2FrsTULc8q1m6m0R8PdoCs%2FRouterCustomABI.png&width=768&dpr=3&quality=100&sign=d8656bf3&sv=2)

Custom methods on IPOR Router

[PreviousAuditschevron-left](https://docs.ipor.io/ipor-derivatives/developers-docs/audits) [NextABIchevron-right](https://docs.ipor.io/ipor-derivatives/developers-docs/abi)

Was this helpful?

This site uses cookies to deliver its service and to analyze traffic. By browsing this site, you accept the [privacy policy](https://policies.gitbook.com/privacy/cookies).

close

AcceptReject