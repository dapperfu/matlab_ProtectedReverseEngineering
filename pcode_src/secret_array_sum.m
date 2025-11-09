function result = secret_array_sum(arr)
%SECRET_ARRAY_SUM Sum all elements in an array with validation
%   RESULT = SECRET_ARRAY_SUM(ARR) sums all elements in the array ARR.
%
%   Inputs:
%       ARR - Numeric array (vector or matrix)
%
%   Outputs:
%       RESULT - Sum of all elements
%
%   Example:
%       result = secret_array_sum([1, 2, 3, 4]);  % Returns 10
%       result = secret_array_sum(magic(3));       % Returns 45
%
%   See also: SUM, SECRET_ADDER

    % Validate input
    if ~isnumeric(arr)
        error('Input must be numeric');
    end
    
    if isempty(arr)
        result = 0;
        return;
    end
    
    % Sum all elements
    result = sum(arr(:));
end

