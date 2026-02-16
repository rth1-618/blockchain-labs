//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract ex11 {
    uint public date = block.timestamp;
    uint public remaining;
    
    event display(uint secondsRemaining);

    function secondsToNextBirthday(uint bday) public {
        require(bday >= block.timestamp, "birthday must be in the future");
        remaining = bday - block.timestamp;
        emit display(remaining);
    }   
}