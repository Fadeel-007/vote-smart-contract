// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract simplevoting{
    struct candidate{
        string name;
        uint voteCount;
    }

    candidate[] public candidates;
    mapping(address => bool) public hasVoted;

    // lets use a dynaic version of adding our candidets

    function addCandidate(string memory _name) public {
        candidates.push(candidate(_name,0));
    }
    function vote(uint candidateIndex)  public {
        require(!hasVoted[msg.sender] , "you have already voted ");
        require(candidateIndex < candidates.length , " the vote number you chose is invalid");

        candidates[candidateIndex].voteCount++ ;
        hasVoted[msg.sender] = true ;

    }

    function getCandidateCount() public view returns (uint) {
    return candidates.length;
    }
    function getWinner() public view returns (string  memory winner) {
        uint maxVotes = 0;
        uint WinnerIndex = 0;
        for (uint i= 0 ; i< candidates.length ; i++) {
            if(candidates[i].voteCount > maxVotes ){
                maxVotes = candidates[i].voteCount ;
                WinnerIndex = i; 
            
            }
        
        }
        return candidates[WinnerIndex].name;
    }


}