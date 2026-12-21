# Age Verification Using Zero-Knowledge Proofs

## What is happening?

The circuit takes two inputs:

- `age` – My actual age. This is private.
- `minimumAge` – The minimum required age. This is public.

It then checks whether my age is greater than or equal to the required age.

For example:

| Actual age | Required age | Result |
|---|---|---|
| 23 | 18 | Eligible |
| 18 | 18 | Eligible |
| 17 | 18 | Not eligible |

The interesting part is that the circuit doesn't need to reveal my actual age to establish eligibility.

## A little about the circuit

Used Circom to write the circuit and introduced a comparator using `LessThan(8)` from circomlib.

The logic is essentially:

1. Check whether the supplied age is less than the minimum age.
2. Reverse the result to determine eligibility.
3. Enforce that the eligibility output must equal `1`.

## What happens behind the scenes?

Groth16 proving system with snarkjs.

The general flow looks like this:

`Circom Circuit → R1CS → Witness → Proof → Verification`

A few concepts I encountered:

- **R1CS:** The mathematical constraint system generated from the circuit.
- **Witness:** The values that satisfy the circuit's constraints.
- **Proving key:** Used to generate a cryptographic proof.
- **Proof:** Evidence that the constraints were satisfied.
- **Verification key:** Used to check whether the proof is valid.

The actual age is used during witness generation, but it isn't included in the public signals returned by this circuit.

## One important limitation

This is an educational experiment, not a production-ready age verification system.

The circuit only proves that the supplied number meets the minimum age requirement. It doesn't verify whether that number represents someone's actual age.

A real-world implementation would need an authenticated identity or age credential as well.

## Tech Stack

- [Circom](https://docs.circom.io/)
- [circomlib](https://github.com/iden3/circomlib)
- [snarkjs](https://github.com/iden3/snarkjs)
- Groth16

---

