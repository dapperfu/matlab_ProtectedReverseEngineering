function result = secret_recursive_factorial(n)
%SECRET_RECURSIVE_FACTORIAL Calculate factorial using recursion
%   RESULT = SECRET_RECURSIVE_FACTORIAL(N) calculates N! using recursive
%   function calls.
%
%   Inputs:
%       N - Non-negative integer
%
%   Outputs:
%       RESULT - Factorial of N (N!)
%
%   Example:
%       result = secret_recursive_factorial(5);  % Returns 120
%
%   See also: FACTORIAL

    if n < 0
        error('N must be non-negative');
    end
    
    if n == 0 || n == 1
        result = 1;
    else
        result = n * secret_recursive_factorial(n - 1);
    end
end

