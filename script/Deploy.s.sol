// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console2} from "forge-std/Script.sol";
import {Box} from "../src/Box.sol";
import {GovToken} from "../src/GovToken.sol";
import {MyGovernor} from "../src/MyGovernor.sol";
import {TimeLock} from "../src/TimeLock.sol";

/// @title DAO deployment script
/// @notice Deploys the token, timelock, governor, and an example governed Box.
contract Deploy is Script {
    /// @notice Deploys and configures the DAO using the supplied environment variables.
    /// @return govToken The deployed governance token.
    /// @return timelock The deployed timelock.
    /// @return governor The deployed governor.
    /// @return box The deployed example target.
    function run() external returns (GovToken govToken, TimeLock timelock, MyGovernor governor, Box box) {
        uint256 privateKey = vm.envUint("PRIVATE_KEY");
        uint256 initialSupply = vm.envUint("INITIAL_SUPPLY");
        uint256 minDelay = vm.envUint("MIN_DELAY");
        address deployer = vm.addr(privateKey);

        require(initialSupply > 0, "INITIAL_SUPPLY must be positive");
        require(minDelay > 0, "MIN_DELAY must be positive");

        address[] memory noProposers = new address[](0);
        address[] memory noExecutors = new address[](0);

        vm.startBroadcast(privateKey);

        govToken = new GovToken();
        govToken.mint(deployer, initialSupply);
        govToken.delegate(deployer);

        timelock = new TimeLock(minDelay, noProposers, noExecutors);
        governor = new MyGovernor(govToken, timelock);

        timelock.grantRole(timelock.PROPOSER_ROLE(), address(governor));
        timelock.grantRole(timelock.EXECUTOR_ROLE(), address(governor));

        box = new Box();
        box.transferOwnership(address(timelock));
        govToken.transferOwnership(address(timelock));

        timelock.revokeRole(timelock.DEFAULT_ADMIN_ROLE(), deployer);

        vm.stopBroadcast();

        console2.log("Deployer:", deployer);
        console2.log("GovToken:", address(govToken));
        console2.log("TimeLock:", address(timelock));
        console2.log("MyGovernor:", address(governor));
        console2.log("Box:", address(box));
    }
}
