function analysis_result = load_analysis_json(filename)
%LOAD_ANALYSIS_JSON Load analysis results from JSON file
%   ANALYSIS_RESULT = LOAD_ANALYSIS_JSON(FILENAME) loads analysis results
%   from a JSON file and returns a structure.
%
%   Inputs:
%       FILENAME - Path to JSON file containing analysis results
%
%   Outputs:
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
%
%   Example:
%       result = load_analysis_json('analysis_secret_adder.json');
%
%   See also: SAVE_ANALYSIS_JSON, LOAD_ANALYSIS_TEXT

    % Check if jsondecode is available (R2016b+)
    if ~exist('jsondecode', 'builtin') && ~exist('jsondecode', 'file')
        error('MATLAB:jsondecode:notavailable', ...
            'jsondecode not available. This requires MATLAB R2016b or later.');
    end

    % Check if file exists
    if ~exist(filename, 'file')
        error('MATLAB:load_analysis_json:file_not_found', ...
            'File not found: %s', filename);
    end

    try
        % Read JSON file
        fid = fopen(filename, 'r');
        if fid == -1
            error('MATLAB:load_analysis_json:cannot_open', ...
                'Cannot open file for reading: %s', filename);
        end
        
        json_str = fread(fid, '*char')';
        fclose(fid);
        
        % Decode JSON
        analysis_result = jsondecode(json_str);
        
        fprintf('Analysis results loaded from: %s\n', filename);
        
    catch ME
        if exist('fid', 'var') && fid ~= -1
            fclose(fid);
        end
        error('MATLAB:load_analysis_json:load_failed', ...
            'Failed to load analysis results: %s', ME.message);
    end
end

