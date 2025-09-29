// SPDX-License-Identifier: MIT

pragma solidity ^0.8.20;

import {DeployToken} from "../script/DeployToken.s.sol";
import {NewToken} from "../src/NewToken.sol";
import {Test, console2} from "forge-std/Test.sol";
import {StdCheats} from "forge-std/StdCheats.sol";

interface MintableToken {
    function mint(address, uint256) external;
}

contract NewTokenTest is StdCheats, Test {
    NewToken public newToken;
    DeployToken public deployer;

    function setUp() public {
        deployer = new DeployToken();
        newToken = deployer.run();
    }

    function testInitialSupply() public {
        assertEq(newToken.totalSupply(), deployer.INITIAL_SUPPLY());
    }

    function testUsersCantMint() public {
        vm.expectRevert();
        MintableToken(address(newToken)).mint(address(this), 1);
    }
}
