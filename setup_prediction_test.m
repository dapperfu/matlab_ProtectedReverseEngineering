% Setup script for prediction testing
fprintf('Setting up prediction test environment...\n');

% Rename .p files to .p2 files
p_files = dir('*.p');
fprintf('Found %d .p files:\n', length(p_files));

for i = 1:length(p_files)
    p_file = p_files(i).name;
    [~, fcn_name, ~] = fileparts(p_file);
    p2_file = [fcn_name '2.p'];
    
    % Rename .p to .p2
    movefile(p_file, p2_file);
    fprintf('  Renamed %s -> %s\n', p_file, p2_file);
    
    % Create wrapper function
    wrapper_code = sprintf(['function varargout = %s(varargin)\n' ...
        'varargout = {};\n' ...
        'wrapped_fcn = sprintf(''%%s2'', mfilename);\n' ...
        'if nargout(wrapped_fcn) == 0\n' ...
        '    feval(wrapped_fcn, varargin{:});\n' ...
        'else\n' ...
        '    out = feval(wrapped_fcn, varargin{:});\n' ...
        '    if ~isempty(out)\n' ...
        '        varargout = out{:};\n' ...
        '    end\n' ...
        'end\n'], fcn_name);
    
    fid = fopen([fcn_name '.m'], 'w');
    fprintf(fid, '%s', wrapper_code);
    fclose(fid);
    fprintf('  Created wrapper %s.m\n', fcn_name);
end

fprintf('Setup completed.\n');
