
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Logic} from "../src/Logic.sol";
import {Delegator} from "../src/Delegator.sol";

contract DelegatorTest is Test {
    Logic logic;
    Delegator delegator;

    function setUp() public {
        logic = new Logic();
        delegator = new Delegator(address(logic));
    }

    function test_DelegateCallUpdatesDelegatorStorage() public {
        delegator.setNumber(100);

        assertEq(delegator.number(), 100);
    }

    function test_LogicStorageRemainsUnchanged() public {
        delegator.setNumber(100);

        assertEq(logic.number(), 0);
    }

    function test_LogicAddressIsCorrect() public view {
        assertEq(delegator.logicContract(), address(logic));
    }

function test_DelegateCallPreservesOriginalSender() public {
    address user = address(0x1234);

    vm.prank(user);
    delegator.setNumber(100);

    assertEq(delegator.sender(), user);
}

}