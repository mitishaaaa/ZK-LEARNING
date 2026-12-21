pragma circom 2.1.6;

include "circomlib/circuits/comparators.circom";

template AgeVerification() {

    // Inputs
    signal input age;
    signal input minimumAge;

    // Public output
    signal output isEligible;

    // Compare age with minimumAge
    component ageIsTooYoung = LessThan(8);

    ageIsTooYoung.in[0] <== age;
    ageIsTooYoung.in[1] <== minimumAge;

    // If age is NOT less than minimumAge, eligibility = 1
    isEligible <== 1 - ageIsTooYoung.out;

    // Enforce eligibility
    isEligible === 1;
}

// minimumAge is public; age remains private.
component main {public [minimumAge]} = AgeVerification();
