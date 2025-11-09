function is_valid = secret_validator_chain(value, validators)
%SECRET_VALIDATOR_CHAIN Chain multiple validation functions
%   IS_VALID = SECRET_VALIDATOR_CHAIN(VALUE, VALIDATORS) applies a chain
%   of validation functions to VALUE. Returns true only if all validators pass.
%
%   Inputs:
%       VALUE - Value to validate
%       VALIDATORS - Cell array of validator function names or strings
%
%   Outputs:
%       IS_VALID - Logical true if all validations pass, false otherwise
%
%   Dependencies:
%       - secret_conditional2 (for threshold validation)
%
%   Example:
%       is_valid = secret_validator_chain(5, {'positive', 'threshold'});
%
%   See also: SECRET_CONDITIONAL

    is_valid = true;
    
    for i = 1:length(validators)
        validator = validators{i};
        
        switch lower(validator)
            case 'positive'
                if value <= 0
                    is_valid = false;
                    return;
                end
            case 'threshold'
                % Use conditional to check if value > 1
                check = secret_conditional(value, 1);
                if check ~= 1
                    is_valid = false;
                    return;
                end
            otherwise
                warning('Unknown validator: %s', validator);
        end
    end
end

