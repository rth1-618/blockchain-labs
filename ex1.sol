//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract SlotAllocation {
    address public addr1;
    bool public bool1;
    uint8 public x1;
    uint8 public x2;
    uint256 public ctr0;
    address public addr2;
    bytes2 public z;
    uint8 public ctrU;
    uint public x3;
    uint public constant x = 8;
    string public s1;

    // Assign values indicated by the comments in the PDF listing.
    function populate() external {
        addr1 = 0x5B38Da6a701c568545dCfcB03FcB875f56beddC4;
        bool1 = true;
        x1 = 10;
        x2 = 48;
        ctr0 = 32;
        addr2 = 0xAb8483F64d9C6d1EcF9b849Ae677dD3315835cb2;
        z = 0x0065; // bytes2; 0x65 shown in the PDF, stored as 0x0065
        ctrU = 128;
        x3 = 0x512;
        s1 = "hello";
    }
    
    // Helper: read a specific slot using assembly.
    function getSlot(uint256 slot) external view returns (bytes32 value) {
        assembly {
            value := sload(slot)
        }
    }
}
