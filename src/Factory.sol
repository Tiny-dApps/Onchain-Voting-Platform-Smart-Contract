// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Election} from "../src/Election.sol";

contract ElectionFactory {
    event ElectionCreated(address indexed electionAddress, address creator);

    // Deploy a new Election contract and return its address
    function createElection(string memory _name) external returns (address) {
        Election newElection = new Election(_name, msg.sender);
        emit ElectionCreated(address(newElection), msg.sender);
        return address(newElection);
    }
}
