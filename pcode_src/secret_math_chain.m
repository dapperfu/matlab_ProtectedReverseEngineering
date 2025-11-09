function result = secret_math_chain(a, b, c)
%SECRET_MATH_CHAIN Complex mathematical chain (add → multiply → power)
%   RESULT = SECRET_MATH_CHAIN(A, B, C) performs a chain of operations:
%   1. Add A and B
%   2. Multiply result by C
%   3. Raise to power of 2
%
%   Inputs:
%       A - First number
%       B - Second number
%       C - Multiplier
%
%   Outputs:
%       RESULT - Final result: ((A + B) * C)^2
%
%   Dependencies:
%       - secret_adder2
%       - secret_multiplier2
%       - secret_power2
%
%   Example:
%       result = secret_math_chain(1, 2, 3);  % ((1+2)*3)^2 = 81
%
%   See also: SECRET_ADDER, SECRET_MULTIPLIER, SECRET_POWER

    % Step 1: Add
    step1 = secret_adder(a, b);
    
    % Step 2: Multiply
    step2 = secret_multiplier(step1, c);
    
    % Step 3: Power
    result = secret_power(step2, 2);
end

