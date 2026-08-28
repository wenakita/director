// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

/// @notice Uniswap UERC20Factory `ITokenFactory` surface used by Director.
interface ITokenFactory {
    function createToken(
        string memory name,
        string memory symbol,
        uint8 decimals,
        uint256 totalSupply,
        address recipient,
        bytes calldata data,
        bytes32 graffiti
    ) external returns (address tokenAddress);
}
