// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

/// @title IRoomRegistry
/// @notice Recovered interface for helper `0x69b9…225f` (Director.registry).
interface IRoomRegistry {
    error NotProvisioner();
    error RenounceDisabled();
    error ZeroRecipient();
    error OwnableUnauthorizedAccount(address account);

    function owner() external view returns (address);
    function pendingOwner() external view returns (address);
    function transferOwnership(address newOwner) external;
    function acceptOwnership() external;
    function renounceOwnership() external;

    function provisioner() external view returns (address);
    function setProvisioner(address newProvisioner) external;
}
