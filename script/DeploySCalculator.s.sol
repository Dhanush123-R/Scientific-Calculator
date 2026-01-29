//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Script} from "forge-std/Script.sol";
import {SCalculator} from "src/SCalculator.sol";

contract DeploySCalculator is Script {
    SCalculator scalculator;

    function run() public returns (SCalculator) {
        vm.startBroadcast();
        scalculator = new SCalculator();
        vm.stopBroadcast();
        return scalculator;
    }
}
