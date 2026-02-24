//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract Example {
    struct Name {
        bytes32 givenName; // 32 bytes -> full slot
        bytes32 familyName; // 32 bytes -> full slot
        uint8 age; // 1 byte -> will be packed in a slot of its own for this struct
    }
    uint public x; // slot 0
    Name[3] public persons; // starts at slot 1 (fixed-size array)
    uint public y; // after the array
    function populate() public {
        // persons[0]
        persons[0].givenName = bytes32("Ian");
        persons[0].familyName = bytes32("Mitchell");
        persons[0].age = 40;
        // persons[1]
        persons[1].givenName = bytes32("Mohamed");
        persons[1].familyName = bytes32("Ali");
        persons[1].age = 30;
        // persons[2]
        persons[2].givenName = bytes32("Bashar");
        persons[2].familyName = bytes32("Alhnaity");
        persons[2].age = 35;
        x = 111;
        y = 999;
    }
    function getPerson(uint index) public view returns (bytes32, bytes32, uint8) {
        Name storage individual = persons[index];
        return (individual.givenName, individual.familyName, individual.age);
    }
    // Return base slots:
    // slotA = slot of x
    // slotP = base slot of persons[0]
    // slotB = slot of y
    function getSlot( uint _index ) public pure returns (uint slotA, uint slotP, uint slotB) {
        slotA = 0;
        // persons is fixed-size array starting at slot 1
        // Each struct consumes 3 slots here:
        // - givenName (1 slot)
        // - familyName (1 slot)
        // - age (packed into its own slot because it follows two full slots)
        // So persons[i] base slot is: 1 + i*3
        slotP = 1 + (_index * 3);
        // y stored after 3 structs * 3 slots = 9 slots starting at slot 1
        // persons occupies slots 1..9 inclusive, so y is at slot 10
        slotB = 10;
    }
    function readSlot(uint256 slot) external view returns (bytes32 value) {
        assembly {
            value := sload(slot)
        }
    }
}
