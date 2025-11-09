function input_analysis = analyze_input_types(protected_fcn, signature)
%ANALYZE_INPUT_TYPES Analyze input type compatibility for protected function
%   INPUT_ANALYSIS = ANALYZE_INPUT_TYPES(PROTECTED_FCN) tests various input
%   types to determine what the function accepts.
%
%   INPUT_ANALYSIS = ANALYZE_INPUT_TYPES(PROTECTED_FCN, SIGNATURE) uses
%   known signature information to optimize testing.
%
%   Inputs:
%       PROTECTED_FCN - Name of protected function
%       SIGNATURE - Structure with signature info (optional)
%
%   Outputs:
%       INPUT_ANALYSIS - Structure with input type analysis:
%           - compatible_types: Cell array of compatible type combinations
%           - incompatible_types: Cell array of incompatible types
%           - test_results: Detailed test results
%
%   Example:
%       analysis = analyze_input_types('secret_adder2');
%
%   See also: ANALYZE_FUNCTION_SIGNATURE, ANALYZE_OUTPUT_STRUCTURE

    % Get signature if not provided
    if nargin < 2
        signature = analyze_function_signature(protected_fcn);
    end
    
    fprintf('=== Analyzing Input Types: %s ===\n', protected_fcn);
    
    % Generate test inputs based on signature
    num_inputs = signature.inputs;
    
    % Test different input type combinations
    test_inputs = {
        num2cell(ones(1, num_inputs));                    % All scalars
        {[1, 2], [3, 4]};                                % Vectors (if 2 inputs)
        {magic(3), magic(3)};                            % Matrices (if 2 inputs)
        {'hello', 'world'};                               % Strings (if 2 inputs)
        {struct('a', 1), struct('b', 2)};                % Structs (if 2 inputs)
        {1, [2, 3]};                                      % Mixed types (if 2 inputs)
        {[], []};                                         % Empty arrays (if 2 inputs)
        {inf, -inf};                                      % Special values (if 2 inputs)
        {NaN, NaN};                                       % NaN values (if 2 inputs)
    };
    
    input_analysis = struct();
    input_analysis.compatible_types = {};
    input_analysis.incompatible_types = {};
    input_analysis.test_results = [];
    
    fprintf('Testing %d input type combinations...\n\n', length(test_inputs));
    
    for i = 1:length(test_inputs)
        inputs = test_inputs{i};
        
        % Skip if wrong number of inputs
        if length(inputs) ~= num_inputs
            continue;
        end
        
        % Analyze input types
        input_types = cellfun(@class, inputs, 'UniformOutput', false);
        type_str = strjoin(input_types, ', ');
        
        fprintf('Test %d: [%s]...', i, type_str);
        
        try
            out = feval(protected_fcn, inputs{:});
            
            % Analyze output
            if iscell(out)
                output_info = sprintf('Cell array with %d elements', length(out));
            else
                output_info = sprintf('%s [%s]', class(out), mat2str(size(out)));
            end
            
            fprintf(' OK -> %s\n', output_info);
            
            % Record as compatible
            input_analysis.compatible_types{end+1} = type_str;
            
            test_result = struct();
            test_result.test_num = i;
            test_result.input_types = input_types;
            test_result.compatible = true;
            test_result.output_info = output_info;
            test_result.error = '';
            input_analysis.test_results = [input_analysis.test_results; test_result];
            
        catch ME
            fprintf(' FAILED: %s\n', ME.message);
            
            % Record as incompatible
            input_analysis.incompatible_types{end+1} = type_str;
            
            test_result = struct();
            test_result.test_num = i;
            test_result.input_types = input_types;
            test_result.compatible = false;
            test_result.output_info = '';
            test_result.error = ME.message;
            input_analysis.test_results = [input_analysis.test_results; test_result];
        end
    end
    
    fprintf('\n=== Input Type Analysis Complete ===\n');
    fprintf('Compatible types: %d\n', length(input_analysis.compatible_types));
    fprintf('Incompatible types: %d\n', length(input_analysis.incompatible_types));
end

