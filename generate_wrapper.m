function generate_wrapper(p_file_or_name, output_dir)
%GENERATE_WRAPPER Generate wrapper function for a protected .p file
%   GENERATE_WRAPPER(P_FILE_OR_NAME) generates a wrapper .m file for the
%   specified protected .p file.
%
%   GENERATE_WRAPPER(P_FILE_OR_NAME, OUTPUT_DIR) specifies the output
%   directory for the wrapper file.
%
%   Inputs:
%       P_FILE_OR_NAME - Path to .p file or function name (without .p extension)
%       OUTPUT_DIR - Output directory (optional, defaults to current directory)
%
%   The wrapper function:
%   - Uses varargin/varargout for flexible input/output handling
%   - Calls the protected function (renamed with '2' suffix)
%   - Handles both functions with and without outputs
%
%   Example:
%       generate_wrapper('secret_adder.p')
%       generate_wrapper('secret_adder', './wrappers/')
%
%   See also: GENERATE_WRAPPERS_BATCH, PCODE_GEN

    % Default output directory
    if nargin < 2
        output_dir = pwd;
    end
    
    % Ensure output directory exists
    if ~exist(output_dir, 'dir')
        mkdir(output_dir);
    end
    
    % Determine function name
    if endsWith(p_file_or_name, '.p')
        [~, fcn_name, ~] = fileparts(p_file_or_name);
    else
        fcn_name = p_file_or_name;
    end
    
    % Check if .p file exists (with or without '2' suffix)
    p_file = [fcn_name, '.p'];
    p_file2 = [fcn_name, '2.p'];
    
    if ~exist(p_file, 'file') && ~exist(p_file2, 'file')
        error('MATLAB:generate_wrapper:file_not_found', ...
            'Protected file not found: %s or %s', p_file, p_file2);
    end
    
    % If original .p exists, rename it to .p2
    if exist(p_file, 'file') && ~exist(p_file2, 'file')
        try
            movefile(p_file, p_file2);
            fprintf('Renamed %s to %s\n', p_file, p_file2);
        catch ME
            error('MATLAB:generate_wrapper:rename_failed', ...
                'Failed to rename %s to %s: %s', p_file, p_file2, ME.message);
        end
    end
    
    % Generate wrapper code
    wrapper_code = sprintf(['function varargout = %s(varargin)\n' ...
        '%%%s Wrapper function for protected .p file\n' ...
        '%%   This wrapper provides access to the protected function %s2.p\n' ...
        '%%\n' ...
        '%%   Usage:\n' ...
        '%%       result = %s(arg1, arg2, ...)\n' ...
        '%%\n' ...
        '%%   See also: %s2\n' ...
        '\n' ...
        'varargout = {};\n' ...
        'wrapped_fcn = sprintf(''%%s2'', mfilename);\n' ...
        'if nargout(wrapped_fcn) == 0\n' ...
        '    feval(wrapped_fcn, varargin{:});\n' ...
        'else\n' ...
        '    out = feval(wrapped_fcn, varargin{:});\n' ...
        '    if ~isempty(out)\n' ...
        '        if iscell(out)\n' ...
        '            varargout = out;\n' ...
        '        else\n' ...
        '            varargout = {out};\n' ...
        '        end\n' ...
        '    end\n' ...
        'end\n' ...
        'end\n'], ...
        fcn_name, upper(fcn_name), fcn_name, fcn_name, fcn_name);
    
    % Write wrapper file
    wrapper_file = fullfile(output_dir, [fcn_name, '.m']);
    try
        fid = fopen(wrapper_file, 'w');
        if fid == -1
            error('MATLAB:generate_wrapper:cannot_open', ...
                'Cannot open file for writing: %s', wrapper_file);
        end
        
        fprintf(fid, '%s', wrapper_code);
        fclose(fid);
        
        fprintf('Wrapper generated: %s\n', wrapper_file);
        
    catch ME
        if exist('fid', 'var') && fid ~= -1
            fclose(fid);
        end
        error('MATLAB:generate_wrapper:write_failed', ...
            'Failed to write wrapper file: %s', ME.message);
    end
end

