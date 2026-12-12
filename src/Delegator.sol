
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Delegator {
    uint256 public number;
    address public sender;
    address public logicContract;

    constructor(address _logicContract) {
        logicContract = _logicContract;
    }

    function setNumber(uint256 _number) public {
        (bool success, ) = logicContract.delegatecall(
            abi.encodeWithSignature("setNumber(uint256)", _number)
        );

        require(success, "Delegatecall failed");
    }
}
