// SPDX-License-Identifier: MIT
pragma solidity ^0.8.12;

import "forge-std/Script.sol";
import "../src/LiquidityResponse.sol";

contract DeployResponse is Script {
    function run() external {
        // Load deployer private key from environment
        uint256 deployerKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerKey);

        // Deploy the response contract
        LiquidityResponse response = new LiquidityResponse();

        vm.stopBroadcast();

        console2.log("LiquidityResponse deployed at:", address(response));
    }
}
