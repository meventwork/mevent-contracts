// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;
import {CommitmentRegistry} from "../src/CommitmentRegistry.sol";
contract Sender { function submit(CommitmentRegistry registry, bytes32 id, bytes32 root) external { registry.record(id, root); } }
contract CommitmentRegistryTest {
    CommitmentRegistry registry;
    function setUp() public { registry = new CommitmentRegistry(); }
    function testRecord() public { registry.record(bytes32(uint256(1)),bytes32(uint256(2))); require(registry.commitments(address(this),bytes32(uint256(1)))==bytes32(uint256(2))); }
    function testRejectOverwrite() public {
        registry.record(bytes32(uint256(1)),bytes32(uint256(2)));
        (bool ok,)=address(registry).call(abi.encodeCall(registry.record,(bytes32(uint256(1)),bytes32(uint256(3)))));
        require(!ok); require(registry.commitments(address(this),bytes32(uint256(1)))==bytes32(uint256(2)));
    }
    function testRejectZero() public { (bool ok,)=address(registry).call(abi.encodeCall(registry.record,(bytes32(uint256(1)),bytes32(0))));require(!ok); }
    function testSenderIsolation() public {
        Sender other=new Sender(); bytes32 id=bytes32(uint256(1));
        registry.record(id,bytes32(uint256(2))); other.submit(registry,id,bytes32(uint256(3)));
        require(registry.commitments(address(this),id)==bytes32(uint256(2))); require(registry.commitments(address(other),id)==bytes32(uint256(3)));
    }
}
