// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

import {TimelockController} from "@openzeppelin/contracts/governance/TimelockController.sol";

/// @title DAO timelock
/// @notice Holds governed assets and delays execution of approved operations.
contract TimeLock is TimelockController {
    /// @param minDelay Minimum delay, in seconds, before an operation can execute.
    /// @param proposers Accounts allowed to schedule operations.
    /// @param executors Accounts allowed to execute ready operations.
    constructor(uint256 minDelay, address[] memory proposers, address[] memory executors)
        TimelockController(minDelay, proposers, executors, msg.sender)
    {}
}
