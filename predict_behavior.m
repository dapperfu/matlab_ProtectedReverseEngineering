function behavior = predict_behavior(protected_fcn, test_patterns)
%PREDICT_BEHAVIOR Predict mathematical behavior of protected function
%   BEHAVIOR = PREDICT_BEHAVIOR(PROTECTED_FCN) predicts the mathematical
%   operation using default test patterns.
%
%   BEHAVIOR = PREDICT_BEHAVIOR(PROTECTED_FCN, TEST_PATTERNS) uses custom
%   test patterns.
%
%   Inputs:
%       PROTECTED_FCN - Name of protected function
%       TEST_PATTERNS - Cell array of test input pairs (optional)
%
%   Outputs:
%       BEHAVIOR - Structure with behavior prediction:
%           - operation: Predicted operation (add, multiply, etc.)
%           - confidence: Confidence level (0-1)
%           - test_results: Detailed test results
%
%   Example:
%       behavior = predict_behavior('secret_adder2');
%
%   See also: ANALYZE_FUNCTION_SIGNATURE, ANALYZE_INPUT_TYPES

    fprintf('=== Predicting Behavior: %s ===\n', protected_fcn);
    
    % Default test patterns if not provided
    if nargin < 2 || isempty(test_patterns)
        test_patterns = {
            {1, 1};                    % Identity test
            {0, 5};                    % Zero test
            {5, 0};                    % Zero test (reverse)
            {1, 2};                    % Basic case
            {2, 3};                    % Another basic case
            {-1, 1};                   % Negative and positive
            {1, -1};                   % Positive and negative
            {0.1, 0.2};                % Small decimals
            {100, 200};                % Large numbers
        };
    end
    
    behavior = struct();
    behavior.operation = 'unknown';
    behavior.confidence = 0;
    behavior.test_results = [];
    
    fprintf('Testing %d patterns...\n\n', length(test_patterns));
    
    results = [];
    operation_scores = containers.Map();
    
    for i = 1:length(test_patterns)
        inputs = test_patterns{i};
        
        if length(inputs) ~= 2
            continue;
        end
        
        a = inputs{1};
        b = inputs{2};
        
        fprintf('Test %d: [%.2f, %.2f]...', i, a, b);
        
        try
            out = feval(protected_fcn, inputs{:});
            
            if iscell(out) && length(out) >= 1
                result = out{1};
            else
                result = out;
            end
            
            results(i, :) = [a, b, result];
            
            fprintf(' -> %.2f', result);
            
            % Test against known operations
            predictions = {};
            
            if abs(result - (a + b)) < 1e-10
                predictions{end+1} = 'addition';
                update_score(operation_scores, 'addition');
            end
            if abs(result - (a * b)) < 1e-10
                predictions{end+1} = 'multiplication';
                update_score(operation_scores, 'multiplication');
            end
            if abs(result - (a - b)) < 1e-10
                predictions{end+1} = 'subtraction';
                update_score(operation_scores, 'subtraction');
            end
            if b ~= 0 && abs(result - (a / b)) < 1e-10
                predictions{end+1} = 'division';
                update_score(operation_scores, 'division');
            end
            if abs(result - (a ^ b)) < 1e-10
                predictions{end+1} = 'power';
                update_score(operation_scores, 'power');
            end
            
            if ~isempty(predictions)
                fprintf(' | %s', strjoin(predictions, ', '));
            else
                fprintf(' | Unknown operation');
            end
            
            fprintf('\n');
            
            test_result = struct();
            test_result.test_num = i;
            test_result.inputs = inputs;
            test_result.output = result;
            test_result.predictions = predictions;
            behavior.test_results = [behavior.test_results; test_result];
            
        catch ME
            fprintf(' FAILED: %s\n', ME.message);
            
            test_result = struct();
            test_result.test_num = i;
            test_result.inputs = inputs;
            test_result.output = [];
            test_result.predictions = {};
            test_result.error = ME.message;
            behavior.test_results = [behavior.test_results; test_result];
        end
    end
    
    % Determine most likely operation
    if ~isempty(operation_scores)
        scores = cell2mat(operation_scores.values());
        keys = operation_scores.keys();
        [max_score, max_idx] = max(scores);
        behavior.operation = keys{max_idx};
        behavior.confidence = max_score / length(test_patterns);
    end
    
    % Statistical analysis
    if size(results, 1) > 1
        fprintf('\nStatistical Analysis:\n');
        fprintf('Mean of results: %.2f\n', mean(results(:, 3)));
        fprintf('Std of results: %.2f\n', std(results(:, 3)));
        fprintf('Min result: %.2f\n', min(results(:, 3)));
        fprintf('Max result: %.2f\n', max(results(:, 3)));
    end
    
    fprintf('\n=== Behavior Prediction Complete ===\n');
    fprintf('Predicted Operation: %s\n', behavior.operation);
    fprintf('Confidence: %.1f%%\n', behavior.confidence * 100);
end

function update_score(scores_map, operation)
    if scores_map.isKey(operation)
        scores_map(operation) = scores_map(operation) + 1;
    else
        scores_map(operation) = 1;
    end
end

