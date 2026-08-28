// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

/// @title IRoomFeeSplitterFactory
/// @notice Recovered interface for splitter deployer `0x0B2CCD…3189`.
/// @dev Created by Director. Deploys per-room `RoomFeeSplitter` clones/instances.
///      Most instance getters revert on the factory itself.
interface IRoomFeeSplitterFactory {
    error NotDeployer();
    error ProposalExpired();

    function registerPosition(address token, uint256 positionId) external;
    function registerPosition(uint256 positionId) external;
}
