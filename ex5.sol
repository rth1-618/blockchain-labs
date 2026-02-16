//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract ex5 {
function test() public pure returns (uint) {
uint a = 5;
uint b = 1;
a = b;
b = 100;
return a; // returns 1
}
}