// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "forge-std/Test.sol";

// =============================================================================
// MINIMAL INTERFACES — Do NOT import from src (cross-profile compilation issues)
// =============================================================================

interface IERC20 {
    function name() external view returns (string memory);
    function symbol() external view returns (string memory);
    function decimals() external view returns (uint8);
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function allowance(address owner, address spender) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transfer(address to, uint256 amount) external returns (bool);
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
}

interface IIpToken is IERC20 {
    function getAsset() external view returns (address);
    function getTokenManager() external view returns (address);
    function mint(address account, uint256 amount) external;
    function burn(address account, uint256 amount) external;
}

interface IAmmTreasury {
    function getVersion() external pure returns (uint256);
    function getConfiguration()
        external
        view
        returns (address asset, uint256 decimals, address ammStorage, address assetManagement, address router);
    function depositToAssetManagementInternal(uint256 wadAssetAmount) external;
    function withdrawFromAssetManagementInternal(uint256 wadAssetAmount) external;
    function withdrawAllFromAssetManagementInternal() external;
    function pause() external;
    function unpause() external;
    function paused() external view returns (bool);
    function owner() external view returns (address);
}

interface IAmmTreasuryBaseV2 {
    function getVersion() external pure returns (uint256);
    function getLiquidityPoolBalance() external view returns (uint256);
    function depositToAssetManagementInternal(uint256 wadAssetAmount) external;
    function withdrawFromAssetManagementInternal(uint256 wadAssetAmount) external;
    function withdrawAllFromAssetManagementInternal() external;
    function pause() external;
    function unpause() external;
    function paused() external view returns (bool);
    function owner() external view returns (address);
}

interface IAmmStorage {
    function getVersion() external pure returns (uint256);
    function getConfiguration() external view returns (address ammTreasury, address router);
    function getLastSwapId() external view returns (uint256);
    function owner() external view returns (address);
    function paused() external view returns (bool);
}

interface IAmmStorageBaseV1 {
    function getVersion() external pure returns (uint256);
    function getLastSwapId() external view returns (uint256);
    function owner() external view returns (address);
}

interface IIporOracle {
    function getVersion() external pure returns (uint256);
    function getConfiguration()
        external
        view
        returns (
            address usdt,
            uint256 usdtInitialIbtPrice,
            address usdc,
            uint256 usdcInitialIbtPrice,
            address dai,
            uint256 daiInitialIbtPrice
        );
    function owner() external view returns (address);
    function paused() external view returns (bool);
}

interface IIporProtocolRouter {
    // The router delegates via fallback; call specific service interfaces through it
    function owner() external view returns (address);
}

interface ISpreadRouter {
    function getVersion() external pure returns (uint256);
    function owner() external view returns (address);
}

// =============================================================================
// PoC TEST CONTRACT
// =============================================================================

contract PoCTest is Test {
    // =========================================================================
    // PROXY ADDRESSES (use these for PoC — they hold all state)
    // =========================================================================

    // IpToken proxies (direct deployments, not behind ERC1967)
    address constant IP_USDT     = 0x9Bd2177027edEE300DC9F1fb88F24DB6e5e1edC6; // ipUSDT
    address constant IP_USDC     = 0x7c0e72f431FD69560D951e4C04A4de3657621a88; // ipUSDC
    address constant IP_WEETH    = 0xaC5B04988BC71bEE96f8D93040777Db3ef166125; // ipweETH
    address constant IP_STETH    = 0xc40431b6C510AeB45Fbb5e21E40D49F12b0c1F0c; // ipstETH

    // AmmStorage proxies → impl AmmStorage (0x91c3..., 0x6228...)
    address constant AMM_STORAGE_USDC  = 0xB3d1c1aB4D30800162da40eb18B3024154924ba5;
    address constant AMM_STORAGE_USDT  = 0x364f116352EB95033D73822bA81257B8c1f5B1CE;

    // AmmStorage proxy → impl AmmStorageBaseV1 (0x4f4f...)
    address constant AMM_STORAGE_WEETH = 0x77Fe3a8E8d1d73Df54Ca07674Bf1bD6C5841e3b5;

    // AmmTreasury proxies → impl AmmTreasury (0x866d..., 0xabcb...)
    address constant AMM_TREASURY_USDC = 0x137000352B4ed784e8fa8815d225c713AB2e7Dc9;
    address constant AMM_TREASURY_USDT = 0x28BC58e600eF718B9E97d294098abecb8c96b687;

    // AmmTreasury proxy → impl AmmTreasuryBaseV2 (0xb1c0..., 0x30ae...)
    address constant AMM_TREASURY_ETH  = 0x63395EDAF74a80aa1155dB7Cd9BBA976a88DeE4E;
    address constant AMM_TREASURY_WEETH = 0xcC2fF2D38666723ea56c122097F6215B90d74196;

    // IporProtocolRouter proxy → impl IporProtocolRouterEthereum (0xcc73...)
    address constant IPOR_ROUTER = 0x16d104009964e694761C0bf09d7Be49B7E3C26fd;

    // IporOracle (not in bounty scope but needed for context)
    address constant IPOR_ORACLE = 0xCF7124e93Ad63D25B26B67bA79B0bdb53Cd71221;

    // =========================================================================
    // EXTERNAL TOKENS
    // =========================================================================
    address constant USDT  = 0xdAC17F958D2ee523a2206206994597C13D831ec7;
    address constant USDC  = 0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48;
    address constant WETH  = 0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2;
    address constant STETH = 0xae7ab96520DE3A18E5e111B5EaAb095312D7fE84;
    address constant WEETH = 0xCd5fE23C85820F7B72D0926FC9b05b43E359b7ee;
    address constant DAI   = 0x6B175474E89094C44Da98b954EedeAC495271d0F;

    // =========================================================================
    // SETUP
    // =========================================================================

    function setUp() public {
        vm.createSelectFork(vm.envString("MAINNET_RPC_URL"));
    }

    // =========================================================================
    // PoC — fill in your exploit below
    // =========================================================================

    function test_PoC() public {
        // Your exploit code here
    }

}
