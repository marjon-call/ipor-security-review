# IPOR Protocol — PoC Guide

## PoC Template

Use `test/PoC.t.sol` as the starting point for all Proof of Concept exploits. It includes:
- Minimal interfaces for all in-scope contracts (do NOT import from src/)
- All proxy addresses (use these, not implementation addresses)
- Common external token addresses (USDT, USDC, WETH, stETH, weETH, DAI)
- Fork test setup against Ethereum mainnet

## Running PoC Tests

```bash
MAINNET_RPC_URL=$MAINNET_RPC_URL forge test --match-contract PoCTest -vvv
```

## Key Architecture Notes

### Proxy Pattern
All core contracts use ERC1967 proxies. Always interact with the **proxy address** (which holds state), not the implementation address. The proxy-to-implementation mapping:

| Proxy (interact with this) | Implementation Contract |
|---|---|
| 0x137000352B4ed784e8fa8815d225c713AB2e7Dc9 | AmmTreasury (USDC) |
| 0x28BC58e600eF718B9E97d294098abecb8c96b687 | AmmTreasury (USDT) |
| 0x63395EDAF74a80aa1155dB7Cd9BBA976a88DeE4E | AmmTreasuryBaseV2 (ETH) |
| 0xcC2fF2D38666723ea56c122097F6215B90d74196 | AmmTreasuryBaseV2 (weETH) |
| 0xB3d1c1aB4D30800162da40eb18B3024154924ba5 | AmmStorage (USDC) |
| 0x364f116352EB95033D73822bA81257B8c1f5B1CE | AmmStorage (USDT) |
| 0x77Fe3a8E8d1d73Df54Ca07674Bf1bD6C5841e3b5 | AmmStorageBaseV1 (weETH) |
| 0x16d104009964e694761C0bf09d7Be49B7E3C26fd | IporProtocolRouterEthereum |

IpTokens (ipUSDT, ipUSDC, ipweETH, ipstETH) are direct deployments, not behind proxies.

### Router Pattern
The IporProtocolRouter uses a Diamond-like fallback pattern. All user-facing operations (open swap, close swap, provide liquidity, withdraw) go through the Router at `0x16d104009964e694761C0bf09d7Be49B7E3C26fd`. The Router delegates to specific service contracts via `delegatecall`. To call specific services, encode the function selector and call the Router directly.

### Common PoC Patterns

**Funding an attacker:**
```solidity
address attacker = makeAddr("attacker");
deal(USDC, attacker, 1_000_000e6);
vm.startPrank(attacker);
IERC20(USDC).approve(IPOR_ROUTER, type(uint256).max);
```

**Impersonating privileged roles:**
```solidity
address owner = IAmmTreasury(AMM_TREASURY_USDC).owner();
vm.prank(owner);
```

## Bug Bounty Rules (Immunefi)

- **PoC Required**: All submissions must include an executable proof of concept
- **Local Fork Only**: All testing must be done on local forks of public networks. DO NOT test on mainnet.
- **Severity Rewards**: Critical up to $20,000, High up to $5,000, Medium $2,000
- **Payment**: 50% USDC / 50% IPOR tokens for critical vulnerabilities
- **Out of Scope**: Broken link hijacking, IPOR index manipulation via AAVE/Compound, zero-balance LP scenarios, 51% attacks, centralization risks
- **Known Issues**: Previously audited bugs from the audit report repository are ineligible

## Protocol Reference

See `ipor-docs-summary.md` for comprehensive protocol documentation including formulas, parameters, and risk factors.
