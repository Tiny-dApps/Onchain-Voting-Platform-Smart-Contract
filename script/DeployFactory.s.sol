// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {ElectionFactory} from "../src/Factory.sol";

contract DeployElectionFactory is Script {
    function run() external {
        vm.startBroadcast();
        new ElectionFactory();
        vm.stopBroadcast();
    }
}
