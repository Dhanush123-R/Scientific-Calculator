//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test} from "forge-std/Test.sol";
import {SCalculator} from "src/SCalculator.sol";
import {DeploySCalculator} from "script/DeploySCalculator.s.sol";

contract SCalculatorTest is Test {
    SCalculator scalculator;
    DeploySCalculator deployer;

    function setUp() public {
        deployer = new DeploySCalculator();
        scalculator = deployer.run(); // for this, script need to return the deployed contract instance
        //scalculator = new SCalculator();
    }

    function testRevertNotEnoughInputs() public {
        uint256[] memory inputs = new uint256[](1);
        inputs[0] = 10;

        // Checking the Custom error is working for ADDITION function
        vm.expectRevert(SCalculator.SCalculator__NotEnoughInputs.selector);
        scalculator.addition(inputs);

        // Checking the Custom error is working for SUBTRACTION function
        vm.expectRevert(SCalculator.SCalculator__NotEnoughInputs.selector);
        scalculator.subtraction(inputs);

        // Checking the Custom error is working for MULTIPLICATION function
        vm.expectRevert(SCalculator.SCalculator__NotEnoughInputs.selector);
        scalculator.multiplication(inputs);

        // Checking the Custom error is working for DIVISION function
        vm.expectRevert(SCalculator.SCalculator__NotEnoughInputs.selector);
        scalculator.division(inputs);

        // Checking the Custom error is working for MODULUS function
        vm.expectRevert(SCalculator.SCalculator__NotEnoughInputs.selector);
        scalculator.modulus(inputs);

        // Checking the Custom error is working for POWER function
        vm.expectRevert(SCalculator.SCalculator__NotEnoughInputs.selector);
        scalculator.power(inputs);

        /**
         * This below test is, checking the specific 4 function having only 1 input
         */
        uint256[] memory input = new uint256[](2);
        input[0] = 10;
        input[1] = 15;

        // Checking the Custom error is working for SQRT function
        vm.expectRevert(SCalculator.SCalculator__ExtraInputsGiven.selector);
        scalculator.sqrt(input);

        // Checking the Custom error is working for LOG10 function
        vm.expectRevert(SCalculator.SCalculator__ExtraInputsGiven.selector);
        scalculator.log10(input);

        // Checking the Custom error is working for FACTORIAL function
        vm.expectRevert(SCalculator.SCalculator__ExtraInputsGiven.selector);
        scalculator.factorial(input);

        // Checking the Custom error is working for BASE10POWER function
        vm.expectRevert(SCalculator.SCalculator__ExtraInputsGiven.selector);
        scalculator.base10Power(input);
    }

    function testRevertInputLimitExceed() public {
        uint256[] memory inputs = new uint256[](21);

        for (uint256 i = 0; i < inputs.length; i++) {
            inputs[i] = 1;
        }

        //checking the Custom Error is working for ADDITION
        vm.expectRevert(SCalculator.SCalculator__InputLimitExceeded.selector);
        scalculator.addition(inputs);

        //checking the Custom Error is working for SUBTRACTION
        vm.expectRevert(SCalculator.SCalculator__InputLimitExceeded.selector);
        scalculator.subtraction(inputs);

        //checking the Custom Error is working for MULTIPLICATION
        vm.expectRevert(SCalculator.SCalculator__InputLimitExceeded.selector);
        scalculator.multiplication(inputs);

        //checking the Custom Error is working for DIVISION
        vm.expectRevert(SCalculator.SCalculator__InputLimitExceeded.selector);
        scalculator.division(inputs);

        //checking the Custom Error is working for MODULUS
        vm.expectRevert(SCalculator.SCalculator__InputLimitExceeded.selector);
        scalculator.modulus(inputs);

        //checking the Custom Error is working for POWER
        vm.expectRevert(SCalculator.SCalculator__InputLimitExceeded.selector);
        scalculator.power(inputs);

        /**
         * Below functions only takes only 1 input & checking the value is higher than expected
         */
        uint256[] memory input = new uint256[](1);
        input[0] = 55;

        //checking the Custom Error is working for LOG10
        vm.expectRevert(SCalculator.SCalculator__InputLimitExceeded.selector);
        scalculator.log10(input);

        //checking the Custom Error is working for FACTORIAL
        vm.expectRevert(SCalculator.SCalculator__InputLimitExceeded.selector);
        scalculator.sqrt(input);

        //checking the Custom Error is working for FACTORIAL
        vm.expectRevert(SCalculator.SCalculator__InputLimitExceeded.selector);
        scalculator.factorial(input);

        //checking the Custom Error is working for BASE10POWER
        vm.expectRevert(SCalculator.SCalculator__InputLimitExceeded.selector);
        scalculator.base10Power(input);
    }

    function testCalculateValidOperation() public view {
        uint256[] memory inputs = new uint256[](2);
        inputs[0] = 10;
        inputs[1] = 5;

        uint256 result = scalculator.calculate(2, inputs);
        assertEq(result, 5);
    }

    function testCalculateRevertOnInvalidMode() public {
        uint256[] memory inputs = new uint256[](1);
        inputs[0] = 12;

        vm.expectRevert(SCalculator.SCalculator__InvalidOpreation.selector);
        scalculator.calculate(13, inputs);
    }

    function testAdditionWorks() public view {
        uint256[] memory inputs = new uint256[](5);
        inputs[0] = 10;
        inputs[1] = 10;
        inputs[2] = 10;
        inputs[3] = 10;
        inputs[4] = 10;

        uint256 result = scalculator.addition(inputs);
        assertEq(result, 50);
    }

    function testSubtractionWorks() public view {
        uint256[] memory inputs = new uint256[](5);
        inputs[0] = 100;
        inputs[1] = 10;
        inputs[2] = 10;
        inputs[3] = 10;
        inputs[4] = 10;

        uint256 result = scalculator.subtraction(inputs);
        assertEq(result, 60);
    }

    function testNegativeAnswerInSubtraction() public {
        uint256[] memory inputs = new uint256[](3);
        inputs[0] = 100;
        inputs[1] = 20;
        inputs[2] = 150;

        //checking the custom error(negative numbers) in SUBTRACTION function
        vm.expectRevert(SCalculator.SCalculator__NegativeNumbersCalculation.selector);
        scalculator.subtraction(inputs);
    }

    function testMultiplicationWorks() public view {
        uint256[] memory inputs = new uint256[](5);
        inputs[0] = 10;
        inputs[1] = 10;
        inputs[2] = 10;
        inputs[3] = 10;
        inputs[4] = 10;

        uint256 result = scalculator.multiplication(inputs);
        assertEq(result, 100000);
    }

    function testDivisionWorks() public view {
        uint256[] memory inputs = new uint256[](4);
        inputs[0] = 100;
        inputs[1] = 3;
        inputs[2] = 4;
        inputs[3] = 6;

        uint256 result = scalculator.division(inputs);
        assertEq(result, 1);
    }

    function testZeroDivisionErrorWorks() public {
        uint256[] memory inputs = new uint256[](3);
        inputs[0] = 10;
        inputs[1] = 2;
        inputs[2] = 0;

        vm.expectRevert(SCalculator.SCalculator__ZeroDivisionError.selector);
        scalculator.division(inputs);
    }

    function testModulusWorks() public view {
        uint256[] memory inputs = new uint256[](3);
        inputs[0] = 2456;
        inputs[1] = 22;
        inputs[2] = 10;

        uint256 result = scalculator.modulus(inputs);
        assertEq(result, 4);
    }

    function testSqrtWorks() public view {
        uint256[] memory inputs = new uint256[](1);
        inputs[0] = 15;

        uint256 result = scalculator.sqrt(inputs);
        assertEq(result, 3);
    }

    function testPowerWorks() public view {
        uint256[] memory inputs = new uint256[](4);
        inputs[0] = 2;
        inputs[1] = 4;
        inputs[2] = 6;
        inputs[3] = 8;

        uint256 result = scalculator.power(inputs);
        assertEq(result, 16 ** 48);
    }

    function testLog10Works() public view {
        uint256[] memory inputs = new uint256[](1);
        inputs[0] = 4;

        uint256 result = scalculator.log10(inputs);
        assertEq(result, 0);
    }

    function testFactorialWorks() public view {
        uint256[] memory inputs = new uint256[](1);
        inputs[0] = 13;

        uint256 result = scalculator.factorial(inputs);
        assertEq(result, 6227020800);
    }

    function testBase10PowerWorks() public view {
        uint256[] memory inputs = new uint256[](1);
        inputs[0] = 7;

        uint256 result = scalculator.base10Power(inputs);
        assertEq(result, 10000000);
    }

    function testDeploymentWorks() public view {
        address calculateAddress = address(scalculator);

        assertTrue(calculateAddress != address(0));
    }
}
