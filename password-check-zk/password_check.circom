pragma circom 2.0.0;

include "./node_modules/circomlib/circuits/poseidon.circom";

template PasswordCheck() {
    signal input password;
    signal input hash;

    component poseidon = Poseidon(1);
    poseidon.inputs[0] <== password;

    hash === poseidon.out;
}

component main {public [hash]} = PasswordCheck();
