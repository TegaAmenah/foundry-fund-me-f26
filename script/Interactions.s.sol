// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script, console} from "forge-std/Script.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";
import {FundMe} from "../../src/FundMe.sol";

contract FundFundMe is Script {
    uint256 constant SEND_VALUE = 0.1 ether;

    function CheckFundFundMe(address payable mostRecentDeployed) public {
        FundMe(mostRecentDeployed).fund{value: SEND_VALUE}();
       
        console.log("Funded FundMe contract with %s", SEND_VALUE);
    }
    
    function run() external {
        vm.startBroadcast();
        address payable mostRecentDeveloped = payable(DevOpsTools.get_most_recent_deployment("FundMe", block.chainid));
        CheckFundFundMe(mostRecentDeveloped);
        vm.stopBroadcast();
    }
}

contract WithdrawFundMe is Script {
    function CheckWithdrawFundMe(address payable mostRecentDeployed) public {
        FundMe(payable(mostRecentDeployed)).withdraw();
    }
    
    function run() external {
        vm.startBroadcast();
        address payable mostRecentDeveloped = payable(DevOpsTools.get_most_recent_deployment("FundMe", block.chainid));
        CheckWithdrawFundMe(mostRecentDeveloped);
        vm.stopBroadcast();
    }
}