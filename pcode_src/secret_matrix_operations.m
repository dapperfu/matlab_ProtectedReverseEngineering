function result = secret_matrix_operations(A, B, operation)
%SECRET_MATRIX_OPERATIONS Complex matrix manipulations
%   RESULT = SECRET_MATRIX_OPERATIONS(A, B, OPERATION) performs various
%   matrix operations on matrices A and B.
%
%   Inputs:
%       A - First matrix
%       B - Second matrix or scalar
%       OPERATION - Operation string: 'add', 'multiply', 'transpose', 'sum'
%
%   Outputs:
%       RESULT - Result matrix or scalar
%
%   Example:
%       A = [1, 2; 3, 4];
%       B = [5, 6; 7, 8];
%       result = secret_matrix_operations(A, B, 'add');
%
%   See also: PLUS, MTIMES, TRANSPOSE, SUM

    switch lower(operation)
        case 'add'
            if isscalar(B)
                result = A + B;
            else
                result = A + B;
            end
        case 'multiply'
            if isscalar(B)
                result = A * B;
            else
                result = A * B;
            end
        case 'transpose'
            result = A';
        case 'sum'
            result = sum(A(:));
        otherwise
            error('Unknown operation: %s', operation);
    end
end

