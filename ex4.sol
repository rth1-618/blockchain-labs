//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract ex4 {
    uint public stateUint = 10;
    event display(uint v);
    // Rule 6 style: state assigned from local, then local changes independently
    function getUint() public returns (uint) {
        uint localUint = 20;
        stateUint = localUint; // copy value into state
        localUint = 2; // local changes, state remains 20
        emit display(localUint);
        return stateUint; // returns 20
    }
    // Rule 7 style: local assigned from state, then local changes independently
    function rule7() public returns (uint) {
        uint localUint = stateUint; // copy state value into local
        localUint = localUint + 5; // local changes only
        emit display(localUint);
        return localUint;
    }
}