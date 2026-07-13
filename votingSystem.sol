// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Decentralized Voting System
contract VotingSystem {

    // Structure to store candidate details
    struct Candidate {
        uint id;
        string name;
        uint voteCount;
    }

    // Stores all candidates
    mapping(uint => Candidate) public candidates;

    // Tracks whether a voter has already voted
    mapping(address => bool) public hasVoted;

    // Total number of candidates
    uint public candidatesCount;

    // Constructor adds initial candidates
    constructor() {
        addCandidate("Alice");
        addCandidate("Bob");
        addCandidate("Charlie");
    }

    // Add a new candidate
    function addCandidate(string memory _name) private {
        candidatesCount++;
        candidates[candidatesCount] = Candidate(candidatesCount, _name, 0);
    }

    // Vote for a candidate
    function vote(uint _candidateId) public {

        require(!hasVoted[msg.sender], "You have already voted.");

        require(
            _candidateId > 0 &&
            _candidateId <= candidatesCount,
            "Invalid candidate."
        );

        hasVoted[msg.sender] = true;

        candidates[_candidateId].voteCount++;
    }
}