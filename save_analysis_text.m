function save_analysis_text(analysis_result, filename)
%SAVE_ANALYSIS_TEXT Save analysis results to text file
%   SAVE_ANALYSIS_TEXT(ANALYSIS_RESULT, FILENAME) saves the analysis result
%   structure to a human-readable text file.
%
%   Inputs:
%       ANALYSIS_RESULT - Structure containing analysis results
%       FILENAME - Path to output text file (optional, defaults to 
%                  'analysis_<function_name>_<timestamp>.txt')
%
%   Example:
%       result = struct('function_name', 'secret_adder', ...);
%       save_analysis_text(result, 'my_analysis.txt');
%
%   See also: SAVE_ANALYSIS_JSON, LOAD_ANALYSIS_TEXT

    % Default filename if not provided
    if nargin < 2 || isempty(filename)
        timestamp_str = datestr(now, 'yyyymmdd_HHMMSS');
        filename = sprintf('analysis_%s_%s.txt', ...
            analysis_result.function_name, timestamp_str);
    end

    % Ensure filename has .txt extension
    [filepath, name, ext] = fileparts(filename);
    if isempty(ext) || ~strcmpi(ext, '.txt')
        filename = fullfile(filepath, [name, '.txt']);
    end

    try
        fid = fopen(filename, 'w');
        if fid == -1
            error('MATLAB:save_analysis_text:cannot_open', ...
                'Cannot open file for writing: %s', filename);
        end
        
        % Write header
        fprintf(fid, '========================================\n');
        fprintf(fid, 'MATLAB Function Analysis Results\n');
        fprintf(fid, '========================================\n\n');
        
        % Write function name
        if isfield(analysis_result, 'function_name')
            fprintf(fid, 'Function Name: %s\n', analysis_result.function_name);
        end
        
        % Write timestamp
        if isfield(analysis_result, 'timestamp')
            fprintf(fid, 'Timestamp: %s\n', analysis_result.timestamp);
        else
            fprintf(fid, 'Timestamp: %s\n', datestr(now));
        end
        
        fprintf(fid, '\n');
        
        % Write signature
        if isfield(analysis_result, 'signature')
            fprintf(fid, 'Function Signature:\n');
            fprintf(fid, '  Inputs:  %d\n', analysis_result.signature.inputs);
            fprintf(fid, '  Outputs: %d\n', analysis_result.signature.outputs);
            fprintf(fid, '\n');
        end
        
        % Write input types
        if isfield(analysis_result, 'input_types') && ~isempty(analysis_result.input_types)
            fprintf(fid, 'Input Types:\n');
            for i = 1:length(analysis_result.input_types)
                fprintf(fid, '  Input %d: %s\n', i, analysis_result.input_types{i});
            end
            fprintf(fid, '\n');
        end
        
        % Write output structure
        if isfield(analysis_result, 'output_structure')
            fprintf(fid, 'Output Structure:\n');
            if isstruct(analysis_result.output_structure)
                fields = fieldnames(analysis_result.output_structure);
                for i = 1:length(fields)
                    fprintf(fid, '  %s: %s\n', fields{i}, ...
                        mat2str(analysis_result.output_structure.(fields{i})));
                end
            else
                fprintf(fid, '  %s\n', mat2str(analysis_result.output_structure));
            end
            fprintf(fid, '\n');
        end
        
        % Write behavior prediction
        if isfield(analysis_result, 'behavior_prediction')
            fprintf(fid, 'Behavior Prediction:\n');
            fprintf(fid, '  %s\n', analysis_result.behavior_prediction);
            fprintf(fid, '\n');
        end
        
        % Write dependencies
        if isfield(analysis_result, 'dependencies') && ~isempty(analysis_result.dependencies)
            fprintf(fid, 'Dependencies:\n');
            for i = 1:length(analysis_result.dependencies)
                fprintf(fid, '  %s\n', analysis_result.dependencies{i});
            end
            fprintf(fid, '\n');
        end
        
        % Write test results
        if isfield(analysis_result, 'test_results')
            fprintf(fid, 'Test Results:\n');
            if isstruct(analysis_result.test_results)
                fields = fieldnames(analysis_result.test_results);
                for i = 1:length(fields)
                    value = analysis_result.test_results.(fields{i});
                    if isnumeric(value) || islogical(value)
                        fprintf(fid, '  %s: %s\n', fields{i}, mat2str(value));
                    elseif ischar(value) || isstring(value)
                        fprintf(fid, '  %s: %s\n', fields{i}, char(value));
                    else
                        fprintf(fid, '  %s: %s\n', fields{i}, class(value));
                    end
                end
            else
                fprintf(fid, '  %s\n', mat2str(analysis_result.test_results));
            end
            fprintf(fid, '\n');
        end
        
        % Write dependency graph if present
        if isfield(analysis_result, 'dependency_graph')
            fprintf(fid, 'Dependency Graph:\n');
            if isstruct(analysis_result.dependency_graph)
                % Simple representation
                fprintf(fid, '  [Dependency graph structure]\n');
            else
                fprintf(fid, '  %s\n', mat2str(analysis_result.dependency_graph));
            end
            fprintf(fid, '\n');
        end
        
        fprintf(fid, '========================================\n');
        
        fclose(fid);
        
        fprintf('Analysis results saved to: %s\n', filename);
        
    catch ME
        if exist('fid', 'var') && fid ~= -1
            fclose(fid);
        end
        error('MATLAB:save_analysis_text:save_failed', ...
            'Failed to save analysis results: %s', ME.message);
    end
end

