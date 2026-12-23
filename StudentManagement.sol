// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StudentManagement {
    struct Student {
        uint id;
        string name;
        uint age;
        string department;
    }

    // student id => student data
    mapping(uint => Student) private students;

    // student id => whether that student has been added
    mapping(uint => bool) private exists;

    event StudentAdded(uint id, string name, uint age, string department);
    event StudentUpdated(uint id, string name, uint age, string department);

    // Stops the function if the student has not been added yet
    modifier studentExists(uint _id) {
        require(exists[_id], "Student does not exist");
        _;
    }

    // Add a new student. Each id can only be used once.
    function addStudent(
        uint _id,
        string memory _name,
        uint _age,
        string memory _department
    ) public {
        require(!exists[_id], "Student already exists");

        students[_id] = Student(_id, _name, _age, _department);
        exists[_id] = true;

        emit StudentAdded(_id, _name, _age, _department);
    }

    // Update the name, age and department of an existing student
    function updateStudent(
        uint _id,
        string memory _name,
        uint _age,
        string memory _department
    ) public studentExists(_id) {
        Student storage student = students[_id];
        student.name = _name;
        student.age = _age;
        student.department = _department;

        emit StudentUpdated(_id, _name, _age, _department);
    }

    // Get the details of an existing student
    function getStudent(uint _id)
        public
        view
        studentExists(_id)
        returns (uint id, string memory name, uint age, string memory department)
    {
        Student storage student = students[_id];
        return (student.id, student.name, student.age, student.department);
    }
}
