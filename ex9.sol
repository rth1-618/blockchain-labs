//SPDX-License-Identifier: GPL-2.0
pragma solidity ^0.8.0;
contract ex9 {
    uint8 public size = 20;
    uint[] public array;
    
    event notifySum(uint sum);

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

    function sumEven() public {
        uint sum = 0;
        for (uint i = 0; i < size; i++) {
            if (array[i] % 2 == 0) {
                sum += array[i];
            }
        }
        emit notifySum(sum);
    }

    function sumOdd() public {
        uint sum = 0;
        for (uint i = 0; i < size; i++) {
            if (array[i] % 2 == 0) {
                continue;
            }
            sum += array[i];
        }
        emit notifySum(sum);
    }

    function sumUpto(uint n) public {
        require(n < size, "n must be < 20");
        uint sum = 0;
        for (uint i = 0; i < size; i++) {
            if (i > n) { break; }
            sum += array[i];
        }
        emit notifySum(sum);
    }
}