# Number Theory: Subtraction

In this lab you've learned the basics of number theory as it relates to subtraction.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Names

Seth Walowski
Will White

## Summary

In this lab we practiced using ones and twos compliments to perform basic arithmetic. We used our full adders from the last project to add together two 4-bit numbers in ones compliment to represent positive and negative numbers. We also used these full adders to convert 8-bit values into twos-compliment.

## Lab Questions

### 1 - Explain the differences between our Half Adder from last lab and the Half Subtractor from this lab.

This difference is between the carry out of the adder, and the borrow of the subtractor. Half adder's carry out equation is (A & B), but the half subtractor's borrow equation is (!A & B). So essentially the only difference is A and !A. The sum output is identical. 

### 2 - What about the end around carry of One’s Complement makes it hard to use and implement?

It requires an entire new round of addition after the original addition to add the end around carry. 

### 3 - What is the edge case and problem with Two’s Complement number representation?

The edge case with two-compliment representation is where one more negative number can be represented than positive numbers. This can cause an overflow if not accounted for. For example, an 8-bit system in twos-compliment represents a range from -128 to +127. We cannot convert from -128 to +128 in an 8-bit twos-compliment system.

