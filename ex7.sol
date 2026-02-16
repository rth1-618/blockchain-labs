//SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract ex7 {
    enum Gender { male, female, nonBinary }

    Gender constant MALE = Gender.male;
    Gender constant FEMALE = Gender.female;
    Gender constant NONBINARY = Gender.nonBinary;

    mapping (Gender => string) public genderNames;

    event GenderName(string name);

    constructor() {
        genderNames[MALE] = "male";
        genderNames[FEMALE] = "female";
        genderNames[NONBINARY] = "nonBinary";
    }

    struct Person {
        string firstName;
        string lastName;
        uint8 age;
        Gender gender;
    }

    Person public person;

    function setPerson(
        string memory _firstName,
        string memory _lastName,
        uint8 _age,
        Gender _gender
    ) public {
        person.firstName = _firstName;
        person.lastName = _lastName;
        person.age = _age;
        person.gender = _gender;
    }

    function getPerson() public view returns (Person memory) {
        return person;
    }

    function genderQ() public view returns (Gender) {
        return person.gender;
    }
}