// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

/// @title IDirector
/// @notice Recovered interface for Robinhood Director `0xD83e…3aBA2`.
/// @dev Implementation source is unpublished. Selectors from runtime bytecode + OpenChain;
///      views checked onchain 2026-08-28. Launch selector `0x0d029267` is unpublished.
interface IDirector {
    struct LaunchConfig {
        uint96 seedOrMinQuote;
        uint16 creatorBps;
        uint16 lpBps;
        uint16 platformBps;
        int24 initTick;
        uint32 unused0;
        uint16 unused1;
        uint16 fieldA;
        uint32 fieldB;
        uint32 windowSecs;
        uint16 fieldC;
        uint32 fieldD;
        uint16 tickSpacingField;
        uint16 fieldE;
    }

    error InsufficientQuoteBalance();
    error AuthorizationExpired();
    error TokenOrderingBroken();
    error PoolPriceMismatch();
    error UnknownConfig();
    error ReentrancyGuardReentrantCall();
    error FeeTierMismatch();
    error RoomAlreadyLaunched();
    error RecipientUnset();
    error InvalidTickConfig();
    error TradingNotOpen();
    error OwnableUnauthorizedAccount(address account);
    error SafeERC20FailedOperation(address token);

    function owner() external view returns (address);
    function pendingOwner() external view returns (address);
    function transferOwnership(address newOwner) external;
    function acceptOwnership() external;
    function renounceOwnership() external;

    function officialFactory() external view returns (address);
    function splitterDeployer() external view returns (address);
    function v3Factory() external view returns (address);
    function npm() external view returns (address);
    function swapRouter() external view returns (address);
    function registry() external view returns (address);
    function quote() external view returns (address);
    function defaultOperator() external view returns (address);
    function authority() external view returns (address);

    function VANITY_SUFFIX() external view returns (bytes2);
    function TOTAL_SUPPLY() external view returns (uint256);
    function POOL_FEE() external view returns (uint24);
    function TICK_SPACING() external view returns (int24);
    function TICK_LOWER() external view returns (int24);
    function MAX_INIT_TICK() external view returns (int24);
    function configCount() external view returns (uint32);
    function configAt(uint32 id) external view returns (LaunchConfig memory);

    function appendConfig(LaunchConfig calldata cfg) external;
    function setDefaultOperator(address op) external;
    function setAuthority(address newAuthority) external;
    function setOperator(address op) external;

    function predictToken(string calldata name, string calldata symbol, bytes32 salt)
        external
        view
        returns (address);

    function economicsHash(
        uint32 configId,
        uint256 a,
        uint256 b,
        string calldata name,
        string calldata symbol,
        string calldata description,
        string calldata website,
        string calldata image
    ) external view returns (bytes32);
}
