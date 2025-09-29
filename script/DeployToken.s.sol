// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {NewToken} from "../src/NewToken.sol";

contract DeployToken is Script {
    uint256 public constant INITIAL_SUPPLY = 10000 ether;

    function run() external returns (NewToken) {
        vm.startBroadcast();
        NewToken nt = new NewToken(INITIAL_SUPPLY);

        vm.stopBroadcast();
        return nt;
    }
}
