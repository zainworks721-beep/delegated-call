
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Logic {
    uint256 public number;
    address public sender;

    function setNumber(uint256 _number) public {
        number = _number;
        sender = msg.sender;
    }
}
