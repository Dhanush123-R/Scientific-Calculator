//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test} from "forge-std/Test.sol";
import {SCalculator} from "src/SCalculator.sol";
import {DeploySCalculator} from "script/DeploySCalculator.s.sol";

contract SCalculatorFuzzTest is Test {
    SCalculator scalculator;
    DeploySCalculator deployer;

    function setUp() public {
        deployer = new DeploySCalculator();
        scalculator = deployer.run();
    }

    function testFuzz_Addition(uint256[] memory inputs) public view {
        // -------- Bound array length --------
        vm.assume(inputs.length >= 2);
        vm.assume(inputs.length <= 20);

        // -------- Bound each input to safe range --------
        for (uint256 i = 0; i < inputs.length; i++) {
            inputs[i] = bound(inputs[i], 0, 1e18);
        }

        // -------- Manual sum --------
        uint256 expectedSum = 0;
        for (uint256 i = 0; i < inputs.length; i++) {
            expectedSum += inputs[i];
        }

        // -------- Call calculator --------
        uint256 result = scalculator.calculate(1, inputs);

        // -------- Assert --------
        assertEq(result, expectedSum);
    }

    function testFuzz_Subtraction(uint256[] memory inputs) public view {
        vm.assume(inputs.length >= 2);
        vm.assume(inputs.length <= 20);

        for (uint256 i = 0; i < inputs.length; i++) {
            inputs[i] = bound(inputs[i], 0, 100000);
        }

        uint256 expectedSub = inputs[0];
        for (uint256 i = 1; i < inputs.length; i++) {
            //vm.assume(expectedSub >= inputs[i]); // prevents underflow
            inputs[i] = bound(inputs[i], 0, expectedSub);
            expectedSub -= inputs[i];
        }

        uint256 result = scalculator.calculate(2, inputs);

        assertEq(result, expectedSub);
    }

    function testFuzz_Multiplication(uint256[] memory inputs) public view {
        vm.assume(inputs.length >= 2);
        vm.assume(inputs.length <= 20);

        for (uint256 i = 0; i < inputs.length; i++) {
            inputs[i] = bound(inputs[i], 0, 10);
        }

        uint256 expectedMul = 1;
        for (uint256 i = 0; i < inputs.length; i++) {
            if (inputs[i] == 0) {
                expectedMul = 0;
                break;
            }
            expectedMul *= inputs[i];
        }

        uint256 result = scalculator.calculate(3, inputs);

        assertEq(result, expectedMul);
    }

    function testFuzz_Division(uint256[] memory inputs) public view {
        vm.assume(inputs.length >= 2);
        vm.assume(inputs.length <= 20);

        for (uint256 i = 0; i < inputs.length; i++) {
            inputs[i] = bound(inputs[i], 1, 100);
        }

        uint256 expectedDiv = inputs[0];
        for (uint256 i = 1; i < inputs.length; i++) {
            vm.assume(inputs[i] > 0);
            expectedDiv /= inputs[i];
        }

        uint256 result = scalculator.calculate(4, inputs);
        assertEq(result, expectedDiv);
    }

    function testFuzz_Modulus(uint256[] memory inputs) public view {
        vm.assume(inputs.length >= 2);
        vm.assume(inputs.length <= 10);

        for (uint256 i = 0; i < inputs.length; i++) {
            inputs[i] = bound(inputs[i], 1, 1e18);
        }

        uint256 expectedMod = inputs[0];
        for (uint256 i = 1; i < inputs.length; i++) {
            expectedMod %= inputs[i];
        }

        uint256 result = scalculator.calculate(5, inputs);
        assertEq(result, expectedMod);
    }

    // function testFuzz_Sqrt(uint256 x) public view {
    //     x = bound(x, 1, 10);

    //     uint256;
    //     inputs[0] = x;

    //     uint256 result = scalculator.calculate(6, inputs);

    //     assertLe(result * result, x);
    //     assertGt((result + 1) * (result + 1), x);
    // }

    function testFuzz_Power(uint256[] memory inputs) public view {
        vm.assume(inputs.length >= 2);
        vm.assume(inputs.length <= 10);

        for (uint256 i = 0; i < inputs.length; i++) {
            inputs[i] = bound(inputs[i], 0, 2);
        }

        uint256 expectedPower = inputs[0] ** inputs[1];
        for (uint256 i = 2; i < inputs.length; i++) {
            expectedPower = expectedPower ** inputs[i];
        }

        uint256 result = scalculator.calculate(7, inputs);

        assertEq(result, expectedPower);
    }

    // function testFuzz_Log10(uint256[] memory inputs) public view {
    //     vm.assume(inputs.length == 1);

    //     inputs[0] = bound(inputs[0], 0, 20);

    //     uint256 result = scalculator.calculate(8, inputs);

    //     // property:
    //     // 10^result <= x < 10^(result+1)
    //     uint256 lower = result == 0 ? 1 : 10 ** result;
    //     uint256 upper = 10 ** (result + 1);

    //     assertLe(lower, inputs[0] == 0 ? 1 : inputs[0]);
    //     assertGt(upper, inputs[0] == 0 ? 1 : inputs[0]);
    // }

    // function testFuzz_Factorial(uint256 x) public view {
    //     x = bound(x, 1, 5);

    //     uint256 expected = 1;
    //     for (uint256 i = 1; i <= x; i++) {
    //         expected *= i;
    //     }

    //     uint256[] memory inputs;
    //     inputs[0] = x;

    //     uint256 result = scalculator.calculate(9, inputs);
    //     assertEq(result, expected);
    // }

    // function testFuzz_Base10Power(uint256 x) public view {
    //     x = bound(x, 1, 5);

    //     uint256 expected = 10 ** x;

    //     uint256[] memory inputs;
    //     inputs[0] = x;

    //     uint256 result = scalculator.calculate(10, inputs);
    //     assertEq(result, expected);
    // }
}
