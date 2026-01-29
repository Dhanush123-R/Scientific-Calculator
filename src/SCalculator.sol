//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

/**
 * @notice This Calculator project Logic is designed based on the real world logic,
 * @notice That's why arrays is used in input, in real world we don't only give 2 values
 * @notice We give many values as inputs to do the Arithmetic Operation
 * @notice But, I restrict the input value to certain limit to prevent from theh DOS attacks(Future Thinking)
 * @notice However, many functions are not like the real world calculator, why?
 * @notice Because log, power, sqrt kind of functions returns float numbers at certain outputs
 * @notice That's not gonna happen in Blockchain, because of Deterministic characteristic of Blockchain
 * @notice So, I used uint256 as datatype for all functions to only return the whole number
 * @notice Even for Subtraction I gave uint256 instead of int256, able to give the negative numbers
 * @notice I thought that will give the double work when the maximum hits at +ve & -ve side.
 */

contract SCalculator {
    error SCalculator__NegativeNumbersCalculation();
    error SCalculator__InvalidOpreation();
    error SCalculator__ZeroDivisionError();
    error SCalculator__ExtraInputsGiven();
    error SCalculator__NotEnoughInputs();
    error SCalculator__InputLimitExceeded();

    /**
     * @notice The below Mapping, Construction, calculate function are I created when I have an imagination
     * @notice about the Real world calculator UI(when press symbols to arithmetic operations) instead of symbols
     * @notice I used mode(numbers) to indicate the operation.
     * @notice However without these also the calculator operations will work(Tested).
     *
     */

    mapping(uint256 => function(uint256[] memory) pure returns (uint256)) ops;

    constructor() {
        ops[1] = addition;
        ops[2] = subtraction;
        ops[3] = multiplication;
        ops[4] = division;
        ops[5] = modulus;
        ops[6] = sqrt;
        ops[7] = power;
        ops[8] = log10;
        ops[9] = factorial;
        ops[10] = base10Power;
    }

    function calculate(uint256 mode, uint256[] memory inputs) public view returns (uint256) {
        //require(mode >= 1 && mode <= 10, "Invalid operation");
        if (mode < 1 || mode > 10) {
            revert SCalculator__InvalidOpreation();
        }
        return ops[mode](inputs);
    }

    /*////////////////////////////////////////////
                    OPERATIONS
    ////////////////////////////////////////////*/

    function addition(uint256[] memory a) public pure returns (uint256) {
        if (a.length < 2) {
            revert SCalculator__NotEnoughInputs();
        }
        if (a.length > 20) {
            revert SCalculator__InputLimitExceeded();
        }
        uint256 y = 0;
        for (uint256 i = 0; i < a.length; i++) {
            y += a[i];
        }
        return y;
    }

    function subtraction(uint256[] memory a) public pure returns (uint256) {
        if (a.length < 2) {
            revert SCalculator__NotEnoughInputs();
        }
        if (a.length > 20) {
            revert SCalculator__InputLimitExceeded();
        }
        uint256 y = a[0];
        for (uint256 i = 1; i < a.length; i++) {
            if (a[i] > y) {
                revert SCalculator__NegativeNumbersCalculation();
            }
            y -= a[i];
        }
        return y;
    }

    function multiplication(uint256[] memory a) public pure returns (uint256) {
        if (a.length < 2) {
            revert SCalculator__NotEnoughInputs();
        }
        if (a.length > 20) {
            revert SCalculator__InputLimitExceeded();
        }
        uint256 y = 1;
        for (uint256 i = 0; i < a.length; i++) {
            y *= a[i];
        }
        return y;
    }

    function division(uint256[] memory a) public pure returns (uint256) {
        if (a.length < 2) {
            revert SCalculator__NotEnoughInputs();
        }
        if (a.length > 20) {
            revert SCalculator__InputLimitExceeded();
        }
        uint256 y = a[0];
        for (uint256 i = 1; i < a.length; i++) {
            if (a[i] == 0) {
                revert SCalculator__ZeroDivisionError();
            }
            y /= a[i];
        }
        return y;
    }

    function modulus(uint256[] memory a) public pure returns (uint256) {
        if (a.length < 2) {
            revert SCalculator__NotEnoughInputs();
        }
        if (a.length > 10) {
            revert SCalculator__InputLimitExceeded();
        }
        uint256 y = a[0];
        for (uint256 i = 1; i < a.length; i++) {
            y %= a[i];
        }
        return y;
    }

    function sqrt(uint256[] memory a) public pure returns (uint256) {
        if (a.length != 1) {
            revert SCalculator__ExtraInputsGiven();
        } else {
            if (a[0] <= 50) {
                uint256 x = a[0];
                uint256 z = (x + 1) / 2;
                uint256 y = x;
                while (z < y) {
                    y = z;
                    z = (x / z + z) / 2;
                }
                return y;
            } else {
                revert SCalculator__InputLimitExceeded();
            }
        }
    }

    function power(uint256[] memory a) public pure returns (uint256) {
        if (a.length < 2) {
            revert SCalculator__NotEnoughInputs();
        }
        if (a.length > 10) {
            revert SCalculator__InputLimitExceeded();
        }
        uint256 y = a[0] ** a[1];
        for (uint256 i = 2; i < a.length; i++) {
            y = y ** a[i];
        }
        return y;
    }

    function log10(uint256[] memory a) public pure returns (uint256) {
        if (a.length != 1) {
            revert SCalculator__ExtraInputsGiven();
        } else {
            if (a[0] <= 20) {
                uint256 x = a[0];
                uint256 result = 0;
                while (x >= 10) {
                    x /= 10;
                    result++;
                }
                return result;
            } else {
                revert SCalculator__InputLimitExceeded();
            }
        }
    }

    function factorial(uint256[] memory a) public pure returns (uint256) {
        if (a.length != 1) {
            revert SCalculator__ExtraInputsGiven();
        } else {
            if (a[0] <= 20) {
                uint256 n = a[0];
                uint256 res = 1;
                for (uint256 i = 1; i <= n; i++) {
                    res *= i;
                }
                return res;
            } else {
                revert SCalculator__InputLimitExceeded();
            }
        }
    }

    function base10Power(uint256[] memory a) public pure returns (uint256) {
        if (a.length != 1) {
            revert SCalculator__ExtraInputsGiven();
        } else {
            if (a[0] <= 10) {
                return 10 ** a[0];
            } else {
                revert SCalculator__InputLimitExceeded();
            }
        }
    }
}
