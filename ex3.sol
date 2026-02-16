// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.0;
contract ex2 {
    uint[2] x = [10,20];
    uint[2] y = [1,2];

    event Display(uint[2] x);

    function modXY() public returns (uint) {
        x = y;
        y[1] = 7;
        emit Display(y);
        return x[1];
    } 

}