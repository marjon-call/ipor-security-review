# IPOR Protocol — Security Review

Immunefi bug bounty scope: https://immunefi.com/bug-bounty/ipor/scope/#top

## In-Scope Contracts

65 Solidity files across the IPOR Protocol on Ethereum mainnet. See `nexus.scope.md` for the full file list.

Key contracts:
- **IporProtocolRouterEthereum** — Main entry point (Diamond-like router with delegatecall)
- **AmmTreasury / AmmTreasuryBaseV2** — Treasury logic for USDC, USDT, ETH, weETH pools
- **AmmStorage / AmmStorageBaseV1** — Swap and balance storage
- **SpreadRouter** — Spread calculation (28/60/90 day tenors)
- **IporOracle** — IPOR index oracle
- **IpToken variants** — LP tokens (ipUSDT, ipUSDC, ipstETH, ipweETH)

## Build

```bash
forge build
```

## PoC Testing

```bash
MAINNET_RPC_URL=$MAINNET_RPC_URL forge test --match-contract PoCTest -vvv
```

See `poc.md` for detailed PoC guidance and `test/PoC.t.sol` for the template.

## Documentation

- `ipor-docs-summary.md` — Comprehensive protocol documentation summary
- `docs/` — Raw crawled documentation from docs.ipor.io
