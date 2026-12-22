pragma circom 2.0.0;

template PrivateVoting() {

    signal input vote;
    signal output isValid;

// A valid vote must be either 0 or 1
    vote * (vote - 1) === 0; 
 // if vote 0: 0 x (0 - 1) = 0 | 0 x (-1) = 0
 // if vote 1: 1 x (1 - 1) = 0 | 1 x 0 = 0

    //If the constraint is satisfied, the vote is valid
    isValid <== 1;

}

component main = PrivateVoting();