//SPDX-License-Identifier: GPL-2.0
pragma solidity ^0.8.0;
contract ex8 {
    uint public size = 1000;
    uint[] public array;

    constructor() {
        array = new uint[](size);
    }

    function populate() public {
        for (uint i = 0; i < size; i++) {
            array[i] = i;
        }
    }

    function sumArray() public view returns (uint) {
        uint sum = 0;
        for (uint i = 0; i < size; i++) {
            sum += array[i];
        }
        return sum;
    }
}
