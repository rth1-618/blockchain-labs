//SPDX-License-Identifier: GPL-2.0
pragma solidity ^0.8.0;
contract ex1 {
    uint private age;
    string private name;
    function setAge(uint x) public {
        age = x;
    }
    function setName(string memory x) public {
        name = x;
    }
    function getAge() public view returns (uint) {
        return age;
    }
    function getName() public view returns (string memory) {
        return name;
    }
}