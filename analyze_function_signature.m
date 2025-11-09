function signature = analyze_function_signature(protected_fcn)
%ANALYZE_FUNCTION_SIGNATURE Predict function signature for protected function
%   SIGNATURE = ANALYZE_FUNCTION_SIGNATURE(PROTECTED_FCN) systematically
%   tests different input/output combinations to determine the function
%   signature.
%
%   Inputs:
%       PROTECTED_FCN - Name of protected function (without .p extension)
%
%   Outputs:
%       SIGNATURE - Structure with signature information:
%           - inputs: Number of required inputs
%           - outputs: Number of outputs
%           - test_results: Detailed test results
%
%   Example:
%       sig = analyze_function_signature('secret_adder2');
%
%   See also: ANALYZE_INPUT_TYPES, ANALYZE_OUTPUT_STRUCTURE

    % Check if protected function exists
    p_file = [protected_fcn, '.p'];
    if ~exist(p_file, 'file')
        error('MATLAB:analyze_function_signature:file_not_found', ...
            'Protected function not found: %s', p_file);
    end
    
    fprintf('=== Analyzing Function Signature: %s ===\n', protected_fcn);
    
    % Test different input/output combinations
    test_cases = {
        {}, 0;           % No inputs, no outputs
        {1}, 0;          % One input, no outputs
        {1, 2}, 0;       % Two inputs, no outputs
        {1, 2, 3}, 0;    % Three inputs, no outputs
        {}, 1;           % No inputs, one output
        {1}, 1;          % One input, one output
        {1, 2}, 1;       % Two inputs, one output
        {1, 2}, 2;       % Two inputs, two outputs
        {1, 2, 3}, 1;    % Three inputs, one output
    };
    
    signature = struct();
    signature.inputs = [];
    signature.outputs = [];
    signature.test_results = [];
    
    fprintf('Testing %d signature combinations...\n\n', size(test_cases, 1));
    
    for i = 1:size(test_cases, 1)
        inputs = test_cases{i, 1};
        expected_outputs = test_cases{i, 2};
        
        fprintf('Test %d: [%d inputs] -> [%d outputs]...', ...
            i, length(inputs), expected_outputs);
        
        try
            if expected_outputs == 0
                feval(protected_fcn, inputs{:});
                result_str = 'SUCCESS (no output)';
                success = true;
                actual_outputs = 0;
            else
                out = feval(protected_fcn, inputs{:});
                if iscell(out)
                    actual_outputs = length(out);
                else
                    actual_outputs = 1;
                end
                result_str = sprintf('SUCCESS (%d outputs)', actual_outputs);
                success = true;
            end
            
            fprintf(' %s\n', result_str);
            
            % Record successful test
            test_result = struct();
            test_result.test_num = i;
            test_result.inputs = length(inputs);
            test_result.expected_outputs = expected_outputs;
            test_result.actual_outputs = actual_outputs;
            test_result.success = success;
            test_result.error = '';
            signature.test_results = [signature.test_results; test_result];
            
            % Update signature if this is a successful test
            if success
                if isempty(signature.inputs) || signature.inputs == length(inputs)
                    signature.inputs = length(inputs);
                end
                if isempty(signature.outputs) || signature.outputs == actual_outputs
                    signature.outputs = actual_outputs;
                end
            end
            
        catch ME
            fprintf(' FAILED: %s\n', ME.message);
            success = false;
            
            test_result = struct();
            test_result.test_num = i;
            test_result.inputs = length(inputs);
            test_result.expected_outputs = expected_outputs;
            test_result.actual_outputs = [];
            test_result.success = success;
            test_result.error = ME.message;
            signature.test_results = [signature.test_results; test_result];
        end
    end
    
    fprintf('\n=== Signature Analysis Complete ===\n');
    fprintf('Predicted Signature: %d inputs, %d outputs\n', ...
        signature.inputs, signature.outputs);
end

