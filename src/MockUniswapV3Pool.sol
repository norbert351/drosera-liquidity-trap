// SPDX-License-Identifier: MIT
pragma solidity ^0.8.12;

/// @notice Minimal Mock of UniswapV3 Pool exposing liquidity()
contract MockUniswapV3Pool {
    uint128 private _liquidity;
    address public owner;

    event LiquiditySet(uint128 oldVal, uint128 newVal);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor(uint128 initialLiquidity) {
        owner = msg.sender;
        _liquidity = initialLiquidity;
    }

    /// @notice Returns the current liquidity (mimics UniswapV3 pool function)
    function liquidity() external view returns (uint128) {
        return _liquidity;
    }

    /// @notice Set liquidity for testing (onlyOwner)
    function setLiquidity(uint128 newLiquidity) external onlyOwner {
        uint128 old = _liquidity;
        _liquidity = newLiquidity;
        emit LiquiditySet(old, newLiquidity);
    }
}
