// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.0;
contract ex2 {
    uint public x;
    uint public y;
    event display(uint value);

    function setXY(uint a, uint b) public {
        x = a;
        y = b;
    }
    function modY() public returns (uint) {
        x = y;
        y *= 10;
        emit display(y);
        return x;
    }

    function getX() public view returns (uint){
        return x;
    }

    function getY() public view returns (uint){
        return y;
    }

    function setX(uint a) public{
        x = a;
    } 

    function setY(uint b) public{
        y = b;
    }
}
