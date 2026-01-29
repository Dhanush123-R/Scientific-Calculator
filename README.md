## Scientific Calculator

**This project is based on the real world scientific calculator but only contains a handful of operations.**

This Project contains 10 arithmetic functions
    - Addition
    - Subtraction
    - Multiplication
    - Division
    - Modulus
    - Square root(sqrt)
    - Power( a^b / a**b)
    - Factorial
    - Log10
    - Base10Power( 10**i)


## Code Development

Each function is only take the uint256 datatype as input, even in subtraction function int256 can be use, but I choose the uint256 datatype & inputs as **arrays**.


1) Blockchain is deterministic, so the floating number will problem for the consensus.

2) I choose arrays format as input to every function, because when we use calculator in real world, we give a lot of inputs, not only 2. By considering this, I gave arrays as inputs & write the logic based on this.

3) The input array size is also limited to prevent from the DOS(seen in online) & prevent from the slowdown of the Calculator.

4) Right now I use **loops** to do some operations, eventhough it will cost a lot of gas. But, In Future I will come up with the better solution.

5) I created a mapping to assign the mode(number) to call the function. **Mode is 1 to 10 are asssigned in the constructor, that holds the function reference** so that you can choose the arithmetic operation you want by giving the mode(1 to 10) & inputs(arrays) by calling **calculate** function

## Deployment

Deployment process is done by Deploy Script & I decided to write Helperconfig to give options for people to run this calculator, but I will do it in future, because of the project level(basic).

## Test

For Testing I first decided to write unit test, eventually also write the fuzz test.

unit test - SCalculatorTest.t.sol
fuzz test - SCalculatorFuzzTest.t.sol

right now I commented 4 fuzz test because i couldn't solve the puzzle about those test but it will be resolved in future
