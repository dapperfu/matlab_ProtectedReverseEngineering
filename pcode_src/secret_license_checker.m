function is_valid = secret_license_checker(license_key)
%SECRET_LICENSE_CHECKER Simulated license validation logic
%   IS_VALID = SECRET_LICENSE_CHECKER(LICENSE_KEY) validates a license key
%   using simulated validation logic.
%
%   Inputs:
%       LICENSE_KEY - License key string or number
%
%   Outputs:
%       IS_VALID - Logical true if license is valid, false otherwise
%
%   Validation Rules (simulated):
%       - Key must be numeric or convertible to number
%       - Sum of digits must be > 10
%       - Key must be positive
%
%   Example:
%       is_valid = secret_license_checker('12345');  % Returns true
%       is_valid = secret_license_checker('123');    % Returns false
%
%   See also: SECRET_VALIDATOR_CHAIN

    % Convert to string for processing
    if isnumeric(license_key)
        key_str = num2str(license_key);
    else
        key_str = char(license_key);
    end
    
    % Check if all characters are digits
    if ~all(isstrprop(key_str, 'digit'))
        is_valid = false;
        return;
    end
    
    % Convert to number
    key_num = str2double(key_str);
    
    % Check if positive
    if key_num <= 0
        is_valid = false;
        return;
    end
    
    % Sum of digits
    digits = arrayfun(@str2double, num2cell(key_str));
    digit_sum = sum(digits);
    
    % Validation: sum must be > 10
    is_valid = digit_sum > 10;
end

