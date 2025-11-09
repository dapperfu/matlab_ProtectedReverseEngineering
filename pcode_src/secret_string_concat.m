function result = secret_string_concat(str1, str2)
%SECRET_STRING_CONCAT Concatenate two strings
%   RESULT = SECRET_STRING_CONCAT(STR1, STR2) concatenates two strings.
%
%   Inputs:
%       STR1 - First string
%       STR2 - Second string
%
%   Outputs:
%       RESULT - Concatenated string
%
%   Example:
%       result = secret_string_concat('hello', 'world');  % Returns 'helloworld'
%
%   See also: STRCAT, HORZCAT

    result = [str1, str2];
end

