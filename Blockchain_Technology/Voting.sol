// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Voting {
    struct Candidate {
        uint256 id;
        string name;
        uint256 voteCount;
    }

    Candidate[] private candidates;
    mapping(address => bool) private voters;

    event VoteCast(address indexed voter, uint256 indexed candidateId, uint256 newVoteCount);

    constructor() {
        candidates.push(Candidate(0, "Alice", 0));
        candidates.push(Candidate(1, "Bob", 0));
        candidates.push(Candidate(2, "Charlie", 0));
    }

    function vote(uint256 candidateId) external {
        require(candidateId < candidates.length, "Invalid candidate");
        require(!voters[msg.sender], "Already voted");

        voters[msg.sender] = true;
        candidates[candidateId].voteCount += 1;

        emit VoteCast(msg.sender, candidateId, candidates[candidateId].voteCount);
    }

    function getCandidate(uint256 candidateId)
        external
        view
        returns (uint256 id, string memory name, uint256 voteCount)
    {
        require(candidateId < candidates.length, "Invalid candidate");
        Candidate storage c = candidates[candidateId];
        return (c.id, c.name, c.voteCount);
    }

    function getCandidateCount() external view returns (uint256) {
        return candidates.length;
    }

    function hasVoted(address voter) external view returns (bool) {
        return voters[voter];
    }
}