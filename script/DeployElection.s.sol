// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {Election} from "../src/Election.sol";

contract DeployElection is Script {
    function run() external {
        vm.startBroadcast();
        new Election("Lorem Ipsum", msg.sender);
        vm.stopBroadcast();
    }
}
