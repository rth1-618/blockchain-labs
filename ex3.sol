//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract Called {
    uint256 public counter; // slot 0
    function increment() public {
        counter++;
    }
}
contract CallerWrong {
    // slot 0 is NOT counter: it is calledAddress -> collision risk!
    address public calledAddress;
    constructor(address _calledAddress) {
        calledAddress = _calledAddress;
    }
    function delegateIncrement() public {
        (bool success, ) = calledAddress.delegatecall(
            abi.encodeWithSignature("increment()")
        );
        require(success, "delegatecall failed");
    }
}
contract CallerFixed {
    // Fix: match storage layout with Called:
    // slot 0 must be counter, so put counter FIRST
    uint256 public counter; // slot 0 (matches Called.counter)
    address public calledAddress; // slot 1
    constructor(address _calledAddress) {
        calledAddress = _calledAddress;
    }
    function delegateIncrement() public {
        (bool success, ) = calledAddress.call(
            abi.encodeWithSignature("increment()")
        );
        require(success, "delegatecall failed");
    }
}
