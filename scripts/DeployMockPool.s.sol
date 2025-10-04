// SPDX-License-Identifier: MIT
pragma solidity ^0.8.12;

import "forge-std/Script.sol";
import "../src/MockUniswapV3Pool.sol";

contract DeployMockPool is Script {
    function run() external {
        // initial liquidity (example: 10000)
        uint128 initialLiquidity = 10000;

        uint256 deployerKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerKey);

        MockUniswapV3Pool mock = new MockUniswapV3Pool(initialLiquidity);

        vm.stopBroadcast();

        console2.log("MockUniswapV3Pool deployed at:", address(mock));
    }
}
