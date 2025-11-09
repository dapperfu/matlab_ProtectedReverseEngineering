function result = secret_conditional(x, threshold)
%SECRET_CONDITIONAL Apply conditional logic based on threshold
%   RESULT = SECRET_CONDITIONAL(X, THRESHOLD) returns different values
%   based on whether X is greater than, equal to, or less than THRESHOLD.
%
%   Inputs:
%       X - Input value
%       THRESHOLD - Threshold value for comparison
%
%   Outputs:
%       RESULT - 1 if X > THRESHOLD, 0 if X == THRESHOLD, -1 if X < THRESHOLD
%
%   Example:
%       result = secret_conditional(5, 3);   % Returns 1
%       result = secret_conditional(3, 3);  % Returns 0
%       result = secret_conditional(1, 3);  % Returns -1
%
%   See also: GT, LT, EQ

    if x > threshold
        result = 1;
    elseif x == threshold
        result = 0;
    else
        result = -1;
    end
end

