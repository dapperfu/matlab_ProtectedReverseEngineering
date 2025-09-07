% Test script for MATLAB R2018a
fprintf('MATLAB R2018a Test Script\n');
fprintf('Current directory: %s\n', pwd);

% Test basic functionality
a = 1 + 2;
fprintf('Basic math test: 1 + 2 = %d\n', a);

% Test pcode generation
script_dir = fileparts(mfilename('fullpath'));
pcode_src = fullfile(script_dir, 'pcode_src');
addpath(pcode_src);

scripts = dir(fullfile(pcode_src, '*.m'));
fprintf('Found %d source files in pcode_src:\n', length(scripts));

for i = 1:length(scripts)
    script = scripts(i);
    [~, fcn_name] = fileparts(script.name);
    fprintf('  - %s\n', fcn_name);
    
    % Generate pcode
    try
        pcode(fcn_name);
        fprintf('    Generated %s.p\n', fcn_name);
    catch ME
        fprintf('    Error generating %s.p: %s\n', fcn_name, ME.message);
    end
end

rmpath(pcode_src);
fprintf('Test completed.\n');
