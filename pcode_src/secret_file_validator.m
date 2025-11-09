function is_valid = secret_file_validator(filename, validation_type)
%SECRET_FILE_VALIDATOR Simulated file existence/validation logic
%   IS_VALID = SECRET_FILE_VALIDATOR(FILENAME, VALIDATION_TYPE) validates
%   a filename using simulated file system checks.
%
%   Inputs:
%       FILENAME - File name or path string
%       VALIDATION_TYPE - Type of validation: 'exists', 'extension', 'length'
%
%   Outputs:
%       IS_VALID - Logical true if validation passes, false otherwise
%
%   Validation Types:
%       - 'exists': Checks if file name is non-empty (simulated)
%       - 'extension': Checks if file has .m or .mat extension
%       - 'length': Checks if filename length is reasonable
%
%   Example:
%       is_valid = secret_file_validator('test.m', 'extension');  % Returns true
%
%   See also: EXIST, FILEPARTS

    if nargin < 2
        validation_type = 'exists';
    end
    
    if ~ischar(filename) && ~isstring(filename)
        is_valid = false;
        return;
    end
    
    filename = char(filename);
    
    switch lower(validation_type)
        case 'exists'
            % Simulated: check if non-empty
            is_valid = ~isempty(filename);
            
        case 'extension'
            % Check for valid extensions
            [~, ~, ext] = fileparts(filename);
            valid_extensions = {'.m', '.mat', '.txt', '.json'};
            is_valid = any(strcmpi(ext, valid_extensions));
            
        case 'length'
            % Check if length is reasonable (1-255 characters)
            is_valid = length(filename) >= 1 && length(filename) <= 255;
            
        otherwise
            error('Unknown validation type: %s', validation_type);
    end
end

