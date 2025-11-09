function save_analysis_json(analysis_result, filename)
%SAVE_ANALYSIS_JSON Save analysis results to JSON file
%   SAVE_ANALYSIS_JSON(ANALYSIS_RESULT, FILENAME) saves the analysis result
%   structure to a JSON file.
%
%   Inputs:
%       ANALYSIS_RESULT - Structure containing analysis results with fields:
%           - function_name: Name of the analyzed function
%           - signature: Structure with 'inputs' and 'outputs' fields
%           - input_types: Cell array of input type strings
%           - output_structure: Structure describing output
%           - behavior_prediction: String describing predicted behavior
%           - test_results: Structure with test results
%           - dependencies: Cell array of function names this depends on
%           - dependency_graph: Structure describing call chain
%           - timestamp: Timestamp string
%       FILENAME - Path to output JSON file (optional, defaults to 
%                  'analysis_<function_name>_<timestamp>.json')
%
%   Example:
%       result = struct('function_name', 'secret_adder', ...);
%       save_analysis_json(result, 'my_analysis.json');
%
%   See also: LOAD_ANALYSIS_JSON, SAVE_ANALYSIS_TEXT

    % Check if jsonencode is available (R2016b+)
    if ~exist('jsonencode', 'builtin') && ~exist('jsonencode', 'file')
        warning('MATLAB:jsonencode:notavailable', ...
            'jsonencode not available. Use save_analysis_text instead.');
        if nargin < 2
            filename = sprintf('analysis_%s_%s.txt', ...
                analysis_result.function_name, ...
                datestr(now, 'yyyymmdd_HHMMSS'));
        end
        save_analysis_text(analysis_result, filename);
        return;
    end

    % Default filename if not provided
    if nargin < 2 || isempty(filename)
        timestamp_str = datestr(now, 'yyyymmdd_HHMMSS');
        filename = sprintf('analysis_%s_%s.json', ...
            analysis_result.function_name, timestamp_str);
    end

    % Ensure filename has .json extension
    [filepath, name, ext] = fileparts(filename);
    if isempty(ext) || ~strcmpi(ext, '.json')
        filename = fullfile(filepath, [name, '.json']);
    end

    try
        % Convert structure to JSON
        json_str = jsonencode(analysis_result);
        
        % Write to file
        fid = fopen(filename, 'w');
        if fid == -1
            error('MATLAB:save_analysis_json:cannot_open', ...
                'Cannot open file for writing: %s', filename);
        end
        
        fprintf(fid, '%s', json_str);
        fclose(fid);
        
        fprintf('Analysis results saved to: %s\n', filename);
        
    catch ME
        if exist('fid', 'var') && fid ~= -1
            fclose(fid);
        end
        error('MATLAB:save_analysis_json:save_failed', ...
            'Failed to save analysis results: %s', ME.message);
    end
end

