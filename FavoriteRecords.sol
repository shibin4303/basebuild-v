// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;

contract FavoriteRecords {
    // Public mapping to track approved albums
    mapping(string => bool) public approvedRecords;

    // Nested mapping to track user favorites
    mapping(address => mapping(string => bool)) public userFavorites;

    // Store all approved record names for easy retrieval
    string[] private approvedList;

    // Custom error for unapproved albums
    error NotApproved(string albumName);

    // Load approved albums in constructor
    constructor() {
        approvedList = [
            "Thriller",
            "Back in Black",
            "The Bodyguard",
            "The Dark Side of the Moon",
            "Their Greatest Hits (1971-1975)",
            "Hotel California",
            "Come On Over",
            "Rumours",
            "Saturday Night Fever"
        ];

        for (uint i = 0; i < approvedList.length; i++) {
            approvedRecords[approvedList[i]] = true;
        }
    }

    // Return all approved records
    function getApprovedRecords() public view returns (string[] memory) {
        return approvedList;
    }

    // Add a record to the caller's favorites (if approved)
    function addRecord(string memory albumName) public {
        if (!approvedRecords[albumName]) {
            revert NotApproved(albumName);
        }
        userFavorites[msg.sender][albumName] = true;
    }

    // Get all favorite records for a user
    function getUserFavorites(address user) public view returns (string[] memory) {
        uint count = 0;
        for (uint i = 0; i < approvedList.length; i++) {
            if (userFavorites[user][approvedList[i]]) {
                count++;
            }
        }

        string[] memory favorites = new string[](count);
        uint index = 0;

        for (uint i = 0; i < approvedList.length; i++) {
            if (userFavorites[user][approvedList[i]]) {
                favorites[index] = approvedList[i];
                index++;
            }
        }

        return favorites;
    }

    // Reset sender's favorites
    function resetUserFavorites() public {
        for (uint i = 0; i < approvedList.length; i++) {
            userFavorites[msg.sender][approvedList[i]] = false;
        }
    }
}
