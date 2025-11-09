function generate_wrappers_batch(p_files_or_dir, output_dir)
%GENERATE_WRAPPERS_BATCH Generate wrapper functions for multiple .p files
%   GENERATE_WRAPPERS_BATCH() generates wrappers for all .p files in the
%   current directory.
%
%   GENERATE_WRAPPERS_BATCH(P_FILES_OR_DIR) processes .p files in the
%   specified directory or list of files.
%
%   GENERATE_WRAPPERS_BATCH(P_FILES_OR_DIR, OUTPUT_DIR) specifies the
%   output directory for wrapper files.
%
%   Inputs:
%       P_FILES_OR_DIR - Directory path, cell array of file paths, or empty
%                        (defaults to current directory)
%       OUTPUT_DIR - Output directory (optional, defaults to current directory)
%
%   Example:
%       generate_wrappers_batch()
%       generate_wrappers_batch('./pcode_files/')
%       generate_wrappers_batch({'file1.p', 'file2.p'}, './wrappers/')
%
%   See also: GENERATE_WRAPPER, PCODE_GEN

    % Default output directory
    if nargin < 2
        output_dir = pwd;
    end
    
    % Determine input files
    if nargin < 1 || isempty(p_files_or_dir)
        % Process all .p files in current directory
        p_files = dir('*.p');
        p_file_paths = {p_files.name};
    elseif ischar(p_files_or_dir) || isstring(p_files_or_dir)
        % Directory path
        if exist(p_files_or_dir, 'dir')
            p_files = dir(fullfile(p_files_or_dir, '*.p'));
            p_file_paths = cellfun(@(x) fullfile(p_files_or_dir, x), ...
                {p_files.name}, 'UniformOutput', false);
        else
            error('MATLAB:generate_wrappers_batch:invalid_input', ...
                'Invalid input: %s', p_files_or_dir);
        end
    elseif iscell(p_files_or_dir)
        % Cell array of file paths
        p_file_paths = p_files_or_dir;
    else
        error('MATLAB:generate_wrappers_batch:invalid_input', ...
            'Invalid input type');
    end
    
    if isempty(p_file_paths)
        warning('MATLAB:generate_wrappers_batch:no_files', ...
            'No .p files found');
        return;
    end
    
    fprintf('=== Generating Wrappers ===\n');
    fprintf('Found %d .p file(s)\n\n', length(p_file_paths));
    
    success_count = 0;
    fail_count = 0;
    failed_files = {};
    
    % Process each file
    for i = 1:length(p_file_paths)
        p_file = p_file_paths{i};
        fprintf('[%d/%d] Processing: %s...', i, length(p_file_paths), p_file);
        
        try
            generate_wrapper(p_file, output_dir);
            success_count = success_count + 1;
            fprintf(' OK\n');
        catch ME
            fprintf(' FAILED: %s\n', ME.message);
            fail_count = fail_count + 1;
            failed_files{end+1} = p_file;
        end
    end
    
    fprintf('\n=== Batch Generation Complete ===\n');
    fprintf('Success: %d\n', success_count);
    fprintf('Failed:  %d\n', fail_count);
    
    if fail_count > 0
        fprintf('\nFailed files:\n');
        for i = 1:length(failed_files)
            fprintf('  - %s\n', failed_files{i});
        end
    end
end

