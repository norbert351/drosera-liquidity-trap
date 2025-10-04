// SPDX-License-Identifier: MIT
pragma solidity ^0.8.12;

import {ITrap} from "drosera-contracts/interfaces/ITrap.sol";

interface IUniswapV3Like {
    function liquidity() external view returns (uint128);
}

contract LiquidityTrap is ITrap {
    /// @dev Drosera passes config_data appended to calldata
    /// Format: abi.encode(address pool, uint128 threshold)
    function collect() external view override returns (bytes memory) {
        if (msg.data.length < 4 + 32 + 32) {
            // not enough data provided, fail gracefully
            return abi.encode(address(0), uint128(0), uint128(0));
        }

        (address pool, uint128 threshold) = abi.decode(msg.data[4:], (address, uint128));

        uint128 currentLiquidity = 0;
        // try-catch to avoid reverts if pool isn’t callable
        try IUniswapV3Like(pool).liquidity() returns (uint128 liq) {
            currentLiquidity = liq;
        } catch {
            return abi.encode(pool, uint128(0), threshold);
        }

        return abi.encode(pool, currentLiquidity, threshold);
    }

    function shouldRespond(bytes[] calldata data)
        external
        pure
        override
        returns (bool, bytes memory)
    {
        (address pool, uint128 currentLiquidity, uint128 threshold) =
            abi.decode(data[0], (address, uint128, uint128));

        if (currentLiquidity < threshold && pool != address(0)) {
            return (true, abi.encode(pool, currentLiquidity, threshold));
        }
        return (false, "");
    }
}
