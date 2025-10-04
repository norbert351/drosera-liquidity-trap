// SPDX-License-Identifier: MIT
pragma solidity ^0.8.12;

contract LiquidityResponse {
    event LiquidityWithdrawal(
        address pool,
        uint128 prevLiquidity,
        uint128 newLiquidity,
        uint128 withdrawn
    );

    function handleLiquidity(
        address pool,
        uint128 prevLiquidity,
        uint128 newLiquidity
    ) external {
        uint128 diff = prevLiquidity > newLiquidity ? prevLiquidity - newLiquidity : 0;
        require(diff > 0, "No withdrawal");
        emit LiquidityWithdrawal(pool, prevLiquidity, newLiquidity, diff);
    }
}
