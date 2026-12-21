# Age Verification with Zero-Knowledge Proofs

## What's going on

A Circom circuit takes two inputs:

- `age`: my actual age (private)
- `minimumAge`: the required age (public)

It checks whether `age >= minimumAge`, and that's it.

| Actual age | Required age | Result |
|---|---|---|
| 23 | 18 | Eligible |
| 18 | 18 | Eligible |
| 17 | 18 | Not eligible |

## The circuit

Built in Circom using `LessThan(8)` from circomlib. The logic:

1. Check if `age < minimumAge`
2. Flip the result to get eligibility
3. Force the eligibility output to equal `1`

## Behind the scenes

Proofs are generated with Groth16 via snarkjs. The flow:

`Circom circuit → R1CS → Witness → Proof → Verification`

Quick glossary:

- **R1CS:** the constraint system the circuit compiles into
- **Witness:** the values that satisfy those constraints
- **Proving key:** used to generate the proof
- **Proof:** evidence the constraints were satisfied
- **Verification key:** used to check the proof is valid

My real age is used when generating the witness, but it never shows up in the public signals.

## Big limitation

This is a learning experiment, not a real age check. The circuit only proves that *a number* meets the minimum. It can't prove that number is actually my age. A real system would need a signed identity or age credential feeding into it.

## Tech stack

- [Circom](https://docs.circom.io/)
- [circomlib](https://github.com/iden3/circomlib)
- [snarkjs](https://github.com/iden3/snarkjs)
- Groth16

