// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test, console} from "forge-std/Test.sol";
import {Token} from "../src/Token.sol";

contract TokenTest is Test {
    Token public token;

    error Token_InsufficientBalance(uint256 balance, uint256 needed);
    error Token_InvalidReceiver(address receiver);

    function setUp() public {
        token = new Token("Maja", "MAJA", 1000000, 8);
        uint256 totalSupply = token.totalSupply();
        uint256 balance = token.balanceOf(address(this));

        console.log("Total Supply: ", totalSupply);
        console.log("Your address balance: ", balance);
    }

    function testTransferWithInvalidReceiver() public {
        vm.expectRevert(
            abi.encodeWithSelector(Token_InvalidReceiver.selector, address(0))
        );

        token.transfer(address(0), 1);
    }

    function testTransferWithInvalidAmount() public {
        vm.expectRevert(
            abi.encodeWithSelector(
                Token_InsufficientBalance.selector,
                100000000000000,
                100000000000001
            )
        );
        token.transfer(makeAddr("address"), 100000000000001);
    }

    function testTransfer() public {
        address receiverAddress = makeAddr("address");
        uint256 tokens = 1;
        uint256 beforeSendingBalance = token.balanceOf(address(this));
        uint256 beforeReceivingBalance = token.balanceOf(receiverAddress);

        token.transfer(receiverAddress, tokens);
        uint256 afterSendingBalance = token.balanceOf(address(this));
        uint256 afterReceivingBalance = token.balanceOf(receiverAddress);
        console.log("Sender address balance: ", afterSendingBalance);
        console.log("Receiver address balance: ", afterReceivingBalance);

        assertEq(beforeSendingBalance, afterSendingBalance + tokens);
        assertEq(beforeReceivingBalance, afterReceivingBalance - tokens);
    }

    function testApproveOverwritesAllowance() public {
    address spenderAddress = makeAddr("spender");

    token.approve(spenderAddress, 100);
    token.approve(spenderAddress, 50);

    assertEq(token.allowance(address(this), spenderAddress), 50);
    }

    function testTransferFrom() public {
    address spenderAddress = makeAddr("spender");
    address receiverAddress = makeAddr("receiver");
    token.approve(spenderAddress, 100);

    vm.prank(spenderAddress);
    token.transferFrom(address(this), receiverAddress, 30);

    assertEq(token.balanceOf(receiverAddress), 30);
    assertEq(token.allowance(address(this), spenderAddress), 70);
}
}
