function output_analysis = analyze_output_structure(protected_fcn, test_inputs)
%ANALYZE_OUTPUT_STRUCTURE Analyze output structure and consistency
%   OUTPUT_ANALYSIS = ANALYZE_OUTPUT_STRUCTURE(PROTECTED_FCN) analyzes
%   the output structure using default test inputs.
%
%   OUTPUT_ANALYSIS = ANALYZE_OUTPUT_STRUCTURE(PROTECTED_FCN, TEST_INPUTS)
%   uses custom test inputs.
%
%   Inputs:
%       PROTECTED_FCN - Name of protected function
%       TEST_INPUTS - Cell array of test input sets (optional)
%
%   Outputs:
%       OUTPUT_ANALYSIS - Structure with output analysis:
%           - output_type: Type of output (scalar, vector, matrix, etc.)
%           - output_class: MATLAB class of output
%           - consistency: Whether output structure is consistent
%           - test_results: Detailed test results
%
%   Example:
%       analysis = analyze_output_structure('secret_adder2');
%
%   See also: ANALYZE_FUNCTION_SIGNATURE, ANALYZE_INPUT_TYPES

    fprintf('=== Analyzing Output Structure: %s ===\n', protected_fcn);
    
    % Default test inputs if not provided
    if nargin < 2 || isempty(test_inputs)
        test_inputs = {
            {1, 2};
            {10, 20};
            {0, 0};
            {-1, -2};
            {1.5, 2.5};
            {inf, 1};
            {NaN, 1};
        };
    end
    
    output_analysis = struct();
    output_analysis.output_type = '';
    output_analysis.output_class = '';
    output_analysis.consistency = true;
    output_analysis.test_results = [];
    
    fprintf('Testing %d input combinations...\n\n', length(test_inputs));
    
    first_output_class = '';
    first_output_size = [];
    
    for i = 1:length(test_inputs)
        inputs = test_inputs{i};
        
        fprintf('Test %d: [%s]...', i, ...
            strjoin(cellfun(@num2str, inputs, 'UniformOutput', false), ', '));
        
        try
            out = feval(protected_fcn, inputs{:});
            
            % Analyze output structure
            if iscell(out)
                output_str = sprintf('Cell{%d}', length(out));
                if length(out) > 0
                    output_str = sprintf('%s containing %s', output_str, class(out{1}));
                end
                output_class = 'cell';
                output_size = [length(out), 1];
            else
                output_class = class(out);
                output_size = size(out);
                if isscalar(out)
                    output_str = sprintf('%s scalar', output_class);
                elseif isvector(out)
                    output_str = sprintf('%s vector [%s]', output_class, mat2str(output_size));
                else
                    output_str = sprintf('%s matrix [%s]', output_class, mat2str(output_size));
                end
            end
            
            fprintf(' -> %s\n', output_str);
            
            % Check consistency
            if i == 1
                first_output_class = output_class;
                first_output_size = output_size;
            else
                if ~strcmp(output_class, first_output_class) || ...
                   ~isequal(output_size, first_output_size)
                    output_analysis.consistency = false;
                end
            end
            
            test_result = struct();
            test_result.test_num = i;
            test_result.inputs = inputs;
            test_result.output_class = output_class;
            test_result.output_size = output_size;
            test_result.output_str = output_str;
            output_analysis.test_results = [output_analysis.test_results; test_result];
            
        catch ME
            fprintf(' FAILED: %s\n', ME.message);
            
            test_result = struct();
            test_result.test_num = i;
            test_result.inputs = inputs;
            test_result.output_class = '';
            test_result.output_size = [];
            test_result.output_str = '';
            test_result.error = ME.message;
            output_analysis.test_results = [output_analysis.test_results; test_result];
        end
    end
    
    output_analysis.output_class = first_output_class;
    output_analysis.output_type = determine_output_type(first_output_size);
    
    fprintf('\n=== Output Structure Analysis Complete ===\n');
    fprintf('Output Type: %s\n', output_analysis.output_type);
    fprintf('Output Class: %s\n', output_analysis.output_class);
    fprintf('Consistency: %s\n', mat2str(output_analysis.consistency));
end

function output_type = determine_output_type(output_size)
    if isempty(output_size)
        output_type = 'empty';
    elseif isequal(output_size, [1, 1])
        output_type = 'scalar';
    elseif length(output_size) == 2 && (output_size(1) == 1 || output_size(2) == 1)
        output_type = 'vector';
    elseif length(output_size) == 2
        output_type = 'matrix';
    else
        output_type = 'multidimensional';
    end
end

