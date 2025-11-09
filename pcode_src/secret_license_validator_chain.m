function is_valid = secret_license_validator_chain(license_key, validators)
%SECRET_LICENSE_VALIDATOR_CHAIN License validation that calls multiple protected validation functions
%   IS_VALID = SECRET_LICENSE_VALIDATOR_CHAIN(LICENSE_KEY, VALIDATORS) validates
%   a license key using a chain of protected validation functions.
%
%   Inputs:
%       LICENSE_KEY - License key to validate
%       VALIDATORS - Cell array of validator names (optional)
%
%   Outputs:
%       IS_VALID - Logical true if all validations pass
%
%   Dependencies:
%       - secret_license_checker2
%       - secret_validator_chain2
%       - secret_file_validator2
%
%   Example:
%       is_valid = secret_license_validator_chain('12345', {'license', 'positive'});
%
%   See also: SECRET_LICENSE_CHECKER, SECRET_VALIDATOR_CHAIN

    if nargin < 2
        validators = {'license', 'positive'};
    end
    
    is_valid = true;
    
    for i = 1:length(validators)
        validator = validators{i};
        
        switch lower(validator)
            case 'license'
                % Use license checker
                if ~secret_license_checker(license_key)
                    is_valid = false;
                    return;
                end
                
            case 'positive'
                % Use validator chain for positive check
                if isnumeric(license_key)
                    if ~secret_validator_chain(license_key, {'positive'})
                        is_valid = false;
                        return;
                    end
                end
                
            case 'file_format'
                % Use file validator to check format
                if ischar(license_key) || isstring(license_key)
                    if ~secret_file_validator(char(license_key), 'extension')
                        is_valid = false;
                        return;
                    end
                end
                
            otherwise
                warning('Unknown validator: %s', validator);
        end
    end
end

