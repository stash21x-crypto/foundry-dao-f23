// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

/// @title Governance-controlled example storage
/// @notice Stores a number that can be changed by the owner.
contract Box is Ownable {
    uint256 private s_number;

    event NumberChanged(uint256 number);

    constructor() Ownable(msg.sender) {}

    /// @notice Updates the stored number.
    /// @param newNumber The value to store.
    function store(uint256 newNumber) public onlyOwner {
        s_number = newNumber;
        emit NumberChanged(newNumber);
    }

    /// @notice Returns the currently stored number.
    /// @return The stored number.
    function getNumber() external view returns (uint256) {
        return s_number;
    }
}
