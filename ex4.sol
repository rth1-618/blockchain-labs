//SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract Called {
    string public message;
    event Received(address sender, uint256 value, string note);
    event Notif(string s);
    fallback() external payable {
        emit Received(msg.sender, msg.value, "FB called");
    }
    receive() external payable {
        emit Received(msg.sender, msg.value, "RC called");
    }
    function setMessage(string memory _data) public payable {
        message = _data;
        emit Received(msg.sender, msg.value, _data);
    }
    function withdraw() public {
        (bool success, ) = address(this).call{value: address(this).balance}("");
        require(success, "Transfer failed");
        emit Notif("Withdraw successful");
    }
}
contract CallerFixed {
    string public message;
    event Response(bool success, bytes data);
    // CALL setMessage on the CALLED contract + forward value
    function callSM(address payable _addr, string memory _msg) public payable {
        (bool success, bytes memory data) = _addr.call{value: msg.value}(
            abi.encodeWithSignature("setMessage(string)", _msg)
        );
        emit Response(success, data);
        require(success, "callSM failed");
    }
    // Send ETH with empty calldata -> triggers receive()
    function callRC(address payable _addr) public payable {
        (bool success, bytes memory data) = _addr.call{value: msg.value}("");
        emit Response(success, data);
        require(success, "callRC failed");
    }
    // Send ETH with unknown selector -> triggers fallback()
    function callFB(address payable _addr) public payable {
        (bool success, bytes memory data) = _addr.call(
            abi.encodeWithSignature("withdraw()")
        );
        emit Response(success, data);
        require(success, "callFB failed");
    }
}
