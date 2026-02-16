//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract ex6 {
    uint public constant size = 5;
    uint[size] public sa = [uint(10), 20, 30, 40, 50];

    event display(uint sum);

    function sumArray() public {
        uint sum = 0;
        for (uint i = 0; i < size; i++) {
            sum += sa[i];
        }
        emit display(sum); // expected: 150
    }
}
