// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;
contract CommitmentRegistry {
    error ZeroCommitment();
    error AlreadyRecorded();
    mapping(address => mapping(bytes32 => bytes32)) public commitments;
    event CommitmentRecorded(uint256 indexed chainId, address indexed operator, bytes32 indexed batchId, bytes32 root);
    function record(bytes32 batchId, bytes32 root) external {
        if (root == bytes32(0)) revert ZeroCommitment();
        if (commitments[msg.sender][batchId] != bytes32(0)) revert AlreadyRecorded();
        commitments[msg.sender][batchId] = root;
        emit CommitmentRecorded(block.chainid, msg.sender, batchId, root);
    }
}
