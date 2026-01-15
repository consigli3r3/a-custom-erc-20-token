// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {Test} from "forge-std/Test.sol";
import {OurToken} from "../src/OurToken.sol";
import {DeployOurToken} from "../script/DeployOurToken.s.sol";

contract OurTokenTest is Test {
    OurToken public ourToken;
    DeployOurToken public deployer;

    address bob = makeAddr("bob");
    address alice = makeAddr("alice");

    uint256 constant STARTING_BALANCE = 100 ether;

    function setUp() public {
        deployer = new DeployOurToken();
        ourToken = deployer.run();

        vm.prank(msg.sender);
        ourToken.transfer(bob, STARTING_BALANCE); // transfer 100 tokens to Bob
    }

    function testBobBalance() public view {
        assertEq(STARTING_BALANCE, ourToken.balanceOf(bob));
    }

    function testAllowanceWorks() public {
        // transferFrom
        uint256 initalAllowance = 1000;

        // Bob approves Alice to spend 1000 tokens on his behalf
        vm.prank(bob);
        ourToken.approve(alice, initalAllowance);

        uint256 transferAmount = 500;

        vm.prank(alice);
        ourToken.transferFrom(bob, alice, transferAmount);

        assertEq(ourToken.balanceOf(alice), transferAmount);
        assertEq(ourToken.balanceOf(bob), STARTING_BALANCE - transferAmount);
        assertEq(
            ourToken.allowance(bob, alice),
            initalAllowance - transferAmount
        );
    }

    // Test transfers to zero address should revert
    function testCannotTransferToZeroAddress() public {
        vm.prank(bob);
        vm.expectRevert(); // OpenZeppelin ERC20 reverts with "ERC20: transfer to the zero address"
        ourToken.transfer(address(0), 1 ether);
    }

    // Test transfer more than balance should revert
    function testCannotTransferMoreThanBalance() public {
        uint256 bobBalance = ourToken.balanceOf(bob);
        vm.prank(bob);
        vm.expectRevert(); // "ERC20: transfer amount exceeds balance"
        ourToken.transfer(alice, bobBalance + 1);
    }

    // Test transfer of zero tokens should succeed
    function testTransferZeroAmount() public {
        uint256 bobBalanceBefore = ourToken.balanceOf(bob);
        uint256 aliceBalanceBefore = ourToken.balanceOf(alice);

        vm.prank(bob);
        bool success = ourToken.transfer(alice, 0);

        assertTrue(success);
        assertEq(ourToken.balanceOf(bob), bobBalanceBefore);
        assertEq(ourToken.balanceOf(alice), aliceBalanceBefore);
    }

    // Test approve sets allowance correctly
    function testApprove() public {
        uint256 amount = 1000;
        vm.prank(bob);
        bool success = ourToken.approve(alice, amount);

        assertTrue(success);
        assertEq(ourToken.allowance(bob, alice), amount);
    }

    // Test approve can overwrite existing allowance
    function testApproveOverwrite() public {
        vm.prank(bob);
        ourToken.approve(alice, 500);

        vm.prank(bob);
        ourToken.approve(alice, 1000);

        assertEq(ourToken.allowance(bob, alice), 1000);
    }

    // Test transferFrom without approval should revert
    function testCannotTransferFromWithoutApproval() public {
        vm.prank(alice);
        vm.expectRevert(); // "ERC20: insufficient allowance"
        ourToken.transferFrom(bob, alice, 100);
    }

    // Test transferFrom more than allowance should revert
    function testCannotTransferFromMoreThanAllowance() public {
        vm.prank(bob);
        ourToken.approve(alice, 500);

        vm.prank(alice);
        vm.expectRevert(); // "ERC20: insufficient allowance"
        ourToken.transferFrom(bob, alice, 501);
    }

    // Test transferFrom more than balance should revert
    function testCannotTransferFromMoreThanBalance() public {
        uint256 bobBalance = ourToken.balanceOf(bob);

        vm.prank(bob);
        ourToken.approve(alice, bobBalance + 1000);

        vm.prank(alice);
        vm.expectRevert(); // "ERC20: transfer amount exceeds balance"
        ourToken.transferFrom(bob, alice, bobBalance + 1);
    }

    // Test transferFrom to zero address should revert
    function testCannotTransferFromToZeroAddress() public {
        vm.prank(bob);
        ourToken.approve(alice, 1000);

        vm.prank(alice);
        vm.expectRevert(); // "ERC20: transfer to the zero address"
        ourToken.transferFrom(bob, address(0), 100);
    }

    // Test total supply is correct after deployment
    function testInitialSupply() public view {
        // Assuming deployer minted initial supply to msg.sender
        // and transferred STARTING_BALANCE to bob in setUp
        uint256 deployerBalance = ourToken.balanceOf(msg.sender);
        uint256 bobBalance = ourToken.balanceOf(bob);
        assertEq(ourToken.totalSupply(), deployerBalance + bobBalance);
    }

    // Test token metadata
    function testTokenMetadata() public view {
        assertEq(ourToken.name(), "OurToken");
        assertEq(ourToken.symbol(), "OTK");
        assertEq(ourToken.decimals(), 18); // default for OpenZeppelin ERC20
    }
}
