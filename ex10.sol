//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract ex10 {
    uint8 public size = 100;

    mapping (uint => address) public addressMapping;

    address[100] public addressArray;
    uint public maxIndex;

    function addAddressBookEntry(address _entry) public {
        require(maxIndex < size, "address book full");
        maxIndex += 1;
        addressMapping[maxIndex] = _entry;
    }

    function convertToArray() public {
        for (uint i = 1; i <= maxIndex; i++) {
            addressArray[i - 1] = addressMapping[i];
        }
    }
}