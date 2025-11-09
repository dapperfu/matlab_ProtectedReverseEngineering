function result = secret_pipeline(data, operations)
%SECRET_PIPELINE Multi-step processing pipeline calling other protected functions
%   RESULT = SECRET_PIPELINE(DATA, OPERATIONS) applies a series of operations
%   to DATA in sequence, where each operation calls a protected function.
%
%   Inputs:
%       DATA - Input data (numeric array)
%       OPERATIONS - Cell array of operation strings: {'sum', 'multiply', 'power'}
%
%   Outputs:
%       RESULT - Final result after all operations
%
%   Dependencies:
%       - secret_array_sum2 (for 'sum')
%       - secret_multiplier2 (for 'multiply')
%       - secret_power2 (for 'power')
%
%   Example:
%       result = secret_pipeline([1, 2, 3], {'sum'});  % Returns 6
%       result = secret_pipeline(2, {'multiply', 'power'});  % Chain operations
%
%   See also: SECRET_ARRAY_SUM, SECRET_MULTIPLIER, SECRET_POWER

    result = data;
    
    for i = 1:length(operations)
        op = operations{i};
        
        switch lower(op)
            case 'sum'
                if isnumeric(result) && numel(result) > 1
                    result = secret_array_sum(result);
                end
            case 'multiply'
                if isnumeric(result) && isscalar(result)
                    result = secret_multiplier(result, 2);
                end
            case 'power'
                if isnumeric(result) && isscalar(result)
                    result = secret_power(result, 2);
                end
            otherwise
                warning('Unknown operation: %s, skipping', op);
        end
    end
end

