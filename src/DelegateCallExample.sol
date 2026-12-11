// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// B has the logic, A and B must have the same storage layout.
contract ContractB {
    uint256 public value;
    address public lastCaller;

    function setValue(uint256 _value) public {
        value = _value;
        lastCaller = msg.sender;
    }
}

contract ContractA {
    uint256 public value;
    address public lastCaller;
    address public contractB;

    constructor(address _contractB) {
        contractB = _contractB;
    }

    function setValueViaDelegatecall(uint256 _value) public {
        bytes memory data = abi.encodeWithSignature("setValue(uint256)", _value);
        (bool success,) = contractB.delegatecall(data);
        require(success, "delegatecall failed");
    }
}
