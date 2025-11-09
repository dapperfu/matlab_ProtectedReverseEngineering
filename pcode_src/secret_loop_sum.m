function result = secret_loop_sum(n)
%SECRET_LOOP_SUM Sum numbers from 1 to N using a loop
%   RESULT = SECRET_LOOP_SUM(N) sums all integers from 1 to N using
%   a loop-based approach.
%
%   Inputs:
%       N - Positive integer
%
%   Outputs:
%       RESULT - Sum of 1 + 2 + ... + N
%
%   Example:
%       result = secret_loop_sum(5);  % Returns 15 (1+2+3+4+5)
%
%   See also: SUM, SECRET_ARRAY_SUM

    if n < 1 || mod(n, 1) ~= 0
        error('N must be a positive integer');
    end
    
    result = 0;
    for i = 1:n
        result = result + i;
    end
end

