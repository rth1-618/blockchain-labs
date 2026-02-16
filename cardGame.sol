//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract cardGame {
    enum Suit {hearts, diamonds, clubs, spades}
    enum Value {ace, two, three, four, five, six, seven, eight, nine, ten, jack, queen, king}

    struct Card{
        Suit suit;
        Value value;
        }

    Card public p1Card;
    Card public p2Card;

    function selectP1Card (Suit s, Value v) public {
        p1Card = Card(s,v);
    }
    function selectP2Card (Suit s, Value v) public {
        p2Card = Card(s,v);
    }
    
    function compareCards() view public returns (string memory) {
        if(p1Card.suit == p2Card.suit && p1Card.value == p2Card.value){
            return "YOU WON!!";
        }
        return "TRY AGAIN :)";
    }

}
