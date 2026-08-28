// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {IERC721Receiver} from "./oz/IERC721Receiver.sol";

/// @title IRoomFeeSplitter
/// @notice Recovered interface for per-token splitter `0xc3a353…4004a` (PONSU room 2).
interface IRoomFeeSplitter is IERC721Receiver {
    error ProposalExpired();

    function operator() external view returns (address);
    function token() external view returns (address);
    function pool() external view returns (address);
    function quote() external view returns (address);
    function npm() external view returns (address);
    function swapRouter() external view returns (address);
    function registry() external view returns (address);
    function deployer() external view returns (address);

    function roomId() external view returns (uint256);
    function positionTokenId() external view returns (uint256);
    function creatorBps() external view returns (uint16);
    function platformBps() external view returns (uint16);
    function creatorRecipient() external view returns (address);
    function pendingCreatorRecipient() external view returns (address);

    function proposeCreatorRecipient(address next) external;
    function acceptCreatorRecipient() external;
    function setOperator(address op) external;

    function registerPosition(uint256 positionId) external;
    function convertAndDistribute() external;
    function claim(uint8 bucket) external;
}
