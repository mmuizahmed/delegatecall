// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {ContractA, ContractB} from "../src/DelegateCallExample.sol";

contract DelegateCallExampleTest is Test {
    ContractA a;
    ContractB b;
    address alice = makeAddr("alice");

    function setUp() public {
        b = new ContractB();
        a = new ContractA(address(b));
    }

    function testDelegatecallWritesToAStorage() public {
        vm.prank(alice);
        a.setValueViaDelegatecall(123);

        assertEq(a.value(), 123);
        assertEq(b.value(), 0);
    }

    function testMsgSenderIsOriginalCaller() public {
        vm.prank(alice);
        a.setValueViaDelegatecall(7);

        assertEq(a.lastCaller(), alice);
        assertEq(b.lastCaller(), address(0));
    }
}
