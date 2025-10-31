# 🎵 FavoriteRecords Solidity Contract

A Solidity exercise focused on **mappings**, **custom errors**, and **data organization** for user-specific collections.

---

## 🎯 Objective

Create a contract named **`FavoriteRecords`** that allows users to mark approved music albums as their favorites while enforcing approval and validation rules.

---

## 🧱 Contract Overview

### 🗂️ State Variables

Your contract should define:

- `mapping(string => bool) public approvedRecords`  
  Returns `true` if an album is on the approved list, otherwise `false`.

- `mapping(address => mapping(string => bool)) userFavorites`  
  Stores each user’s favorite albums, returning `true` if the user has marked it as a favorite.

> 🧠 You may add supporting variables if needed to make data retrieval easier.

---

## 🎧 Approved Albums

Preload the following albums into `approvedRecords` (using your preferred initialization method):

1. Thriller  
2. Back in Black  
3. The Bodyguard  
4. The Dark Side of the Moon  
5. Their Greatest Hits (1971–1975)  
6. Hotel California  
7. Come On Over  
8. Rumours  
9. Saturday Night Fever  

---

## 🧮 Functions

### 1️⃣ `getApprovedRecords()`
- Returns a **list of all approved album names** currently stored in `approvedRecords`.

---

### 2️⃣ `addRecord(string memory _albumName)`
- Allows a user to mark an album as a favorite.  
- Only approved albums can be added.
- If the album is **not approved**, revert with the custom error:

```solidity
error NotApproved(string albumName);
