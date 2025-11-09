function result = secret_calculator(a, b, operation)
%SECRET_CALCULATOR Perform calculator operations using other protected functions
%   RESULT = SECRET_CALCULATOR(A, B, OPERATION) performs the specified
%   operation on A and B using chained protected function calls.
%
%   Inputs:
%       A - First number
%       B - Second number
%       OPERATION - Operation string: 'add', 'subtract', 'multiply', 'divide'
%
%   Outputs:
%       RESULT - Result of the operation
%
%   Dependencies:
%       - secret_adder2 (for 'add')
%       - secret_subtractor2 (for 'subtract')
%       - secret_multiplier2 (for 'multiply')
%       - secret_divider2 (for 'divide')
%
%   Example:
%       result = secret_calculator(10, 3, 'add');      % Returns 13
%       result = secret_calculator(10, 3, 'subtract'); % Returns 7
%
%   See also: SECRET_ADDER, SECRET_SUBTRACTOR, SECRET_MULTIPLIER, SECRET_DIVIDER

    switch lower(operation)
        case 'add'
            result = secret_adder(a, b);
        case 'subtract'
            result = secret_subtractor(a, b);
        case 'multiply'
            result = secret_multiplier(a, b);
        case 'divide'
            result = secret_divider(a, b);
        otherwise
            error('Unknown operation: %s', operation);
    end
end

