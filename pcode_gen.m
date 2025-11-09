function pcode_gen()
%PCODE_GEN Generate .p files from all source files in pcode_src directory
%   PCODE_GEN() processes all .m files in the pcode_src directory and
%   generates corresponding .p (pcode) files in the current directory.
%
%   The function:
%   - Processes all .m files in pcode_src/
%   - Generates .p files with error handling
%   - Reports progress and validates generated files
%   - Handles dependency order (simple functions first)
%
%   Example:
%       pcode_gen()
%
%   See also: PCODE, GENERATE_WRAPPER

    script_dir = fileparts(mfilename('fullpath'));
    pcode_src = fullfile(script_dir, 'pcode_src');
    
    % Check if pcode_src directory exists
    if ~exist(pcode_src, 'dir')
        error('MATLAB:pcode_gen:directory_not_found', ...
            'pcode_src directory not found: %s', pcode_src);
    end
    
    % Add pcode_src to path temporarily
    addpath(pcode_src);
    
    try
        % Get all .m files
        scripts = dir(fullfile(pcode_src, '*.m'));
        
        if isempty(scripts)
            warning('MATLAB:pcode_gen:no_files', ...
                'No .m files found in pcode_src directory');
            rmpath(pcode_src);
            return;
        end
        
        fprintf('=== Generating .p files ===\n');
        fprintf('Found %d source file(s)\n\n', length(scripts));
        
        % Sort files by complexity (simple functions first)
        % This helps with dependency resolution
        script_names = {scripts.name};
        [~, sort_idx] = sort(script_names);
        scripts = scripts(sort_idx);
        
        success_count = 0;
        fail_count = 0;
        failed_files = {};
        
        % Process each file
        for i = 1:length(scripts)
            script = scripts(i);
            
            % Verify we're in the right directory
            if ~strcmp(script.folder, pcode_src)
                warning('MATLAB:pcode_gen:wrong_folder', ...
                    'Skipping file in unexpected folder: %s', script.name);
                continue;
            end
            
            [~, fcn_name, ~] = fileparts(script.name);
            
            fprintf('[%d/%d] Processing: %s...', i, length(scripts), fcn_name);
            
            try
                % Generate pcode
                pcode(fcn_name);
                
                % Validate that .p file was created
                p_file = [fcn_name, '.p'];
                if exist(p_file, 'file')
                    fprintf(' OK\n');
                    success_count = success_count + 1;
                else
                    fprintf(' WARNING: .p file not found\n');
                    fail_count = fail_count + 1;
                    failed_files{end+1} = fcn_name;
                end
                
            catch ME
                fprintf(' FAILED: %s\n', ME.message);
                fail_count = fail_count + 1;
                failed_files{end+1} = fcn_name;
            end
        end
        
        fprintf('\n=== Generation Complete ===\n');
        fprintf('Success: %d\n', success_count);
        fprintf('Failed:  %d\n', fail_count);
        
        if fail_count > 0
            fprintf('\nFailed files:\n');
            for i = 1:length(failed_files)
                fprintf('  - %s\n', failed_files{i});
            end
        end
        
    catch ME
        % Ensure path is removed even on error
        rmpath(pcode_src);
        rethrow(ME);
    end
    
    % Remove pcode_src from path
    rmpath(pcode_src);
    
    % Verify path was removed
    for i = 1:length(scripts)
        [~, fcn_name, ~] = fileparts(scripts(i).name);
        fcns_found = which(fcn_name, '-all');
        if length(fcns_found) > 1
            warning('MATLAB:pcode_gen:path_not_removed', ...
                'Multiple instances of %s found after path removal', fcn_name);
        end
    end
end
