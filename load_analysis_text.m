function analysis_result = load_analysis_text(filename)
%LOAD_ANALYSIS_TEXT Load analysis results from text file
%   ANALYSIS_RESULT = LOAD_ANALYSIS_TEXT(FILENAME) loads analysis results
%   from a text file. Note: This is a basic parser and may not handle
%   all text file formats perfectly. JSON format is recommended.
%
%   Inputs:
%       FILENAME - Path to text file containing analysis results
%
%   Outputs:
%       ANALYSIS_RESULT - Structure containing analysis results
%
%   Example:
%       result = load_analysis_text('analysis_secret_adder.txt');
%
%   See also: SAVE_ANALYSIS_TEXT, LOAD_ANALYSIS_JSON

    % Check if file exists
    if ~exist(filename, 'file')
        error('MATLAB:load_analysis_text:file_not_found', ...
            'File not found: %s', filename);
    end

    try
        % Read text file
        fid = fopen(filename, 'r');
        if fid == -1
            error('MATLAB:load_analysis_text:cannot_open', ...
                'Cannot open file for reading: %s', filename);
        end
        
        % Initialize result structure
        analysis_result = struct();
        
        % Read line by line and parse
        line_num = 0;
        current_section = '';
        
        while ~feof(fid)
            line = fgetl(fid);
            line_num = line_num + 1;
            
            if ischar(line)
                line = strtrim(line);
                
                % Skip empty lines and separators
                if isempty(line) || strcmp(line(1), '=')
                    continue;
                end
                
                % Parse function name
                if startsWith(line, 'Function Name:')
                    analysis_result.function_name = strtrim(extractAfter(line, ':'));
                end
                
                % Parse timestamp
                if startsWith(line, 'Timestamp:')
                    analysis_result.timestamp = strtrim(extractAfter(line, ':'));
                end
                
                % Parse signature
                if startsWith(line, 'Function Signature:')
                    current_section = 'signature';
                    analysis_result.signature = struct('inputs', 0, 'outputs', 0);
                elseif strcmp(current_section, 'signature')
                    if startsWith(line, 'Inputs:')
                        analysis_result.signature.inputs = str2double(extractAfter(line, ':'));
                    elseif startsWith(line, 'Outputs:')
                        analysis_result.signature.outputs = str2double(extractAfter(line, ':'));
                        current_section = '';
                    end
                end
                
                % Parse behavior prediction
                if startsWith(line, 'Behavior Prediction:')
                    current_section = 'behavior';
                    analysis_result.behavior_prediction = '';
                elseif strcmp(current_section, 'behavior')
                    if ~startsWith(line, '  ') && ~isempty(line)
                        current_section = '';
                    else
                        analysis_result.behavior_prediction = strtrim(line);
                    end
                end
            end
        end
        
        fclose(fid);
        
        fprintf('Analysis results loaded from: %s\n', filename);
        warning('MATLAB:load_analysis_text:limited_parsing', ...
            'Text file parsing is limited. Use JSON format for full functionality.');
        
    catch ME
        if exist('fid', 'var') && fid ~= -1
            fclose(fid);
        end
        error('MATLAB:load_analysis_text:load_failed', ...
            'Failed to load analysis results: %s', ME.message);
    end
end

