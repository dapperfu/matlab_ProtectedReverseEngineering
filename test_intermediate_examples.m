function results = test_intermediate_examples()
%TEST_INTERMEDIATE_EXAMPLES Test all intermediate examples
%   RESULTS = TEST_INTERMEDIATE_EXAMPLES() tests all intermediate examples
%   (string/array operations, conditionals, loops).
%
%   Outputs:
%       RESULTS - Structure array with test results
%
%   Example:
%       results = test_intermediate_examples();
%
%   See also: TEST_SIMPLE_EXAMPLES, TEST_INTERMEDIATE_NESTED

    fprintf('=== Testing Intermediate Examples ===\n\n');
    
    intermediate_functions = {
        'secret_string_concat';
        'secret_array_sum';
        'secret_conditional';
        'secret_loop_sum';
    };
    
    results = [];
    
    for i = 1:length(intermediate_functions)
        fcn_name = intermediate_functions{i};
        fprintf('[%d/%d] Testing: %s\n', i, length(intermediate_functions), fcn_name);
        
        try
            test_result = test_wrapper_correctness(fcn_name);
            test_result.function_name = fcn_name;
            test_result.difficulty = 'intermediate';
            results = [results; test_result];
        catch ME
            fprintf('  ERROR: %s\n', ME.message);
            error_result = struct();
            error_result.function_name = fcn_name;
            error_result.difficulty = 'intermediate';
            error_result.total_tests = 0;
            error_result.passed = 0;
            error_result.failed = 0;
            error_result.error = ME.message;
            results = [results; error_result];
        end
        fprintf('\n');
    end
    
    fprintf('=== Intermediate Examples Test Summary ===\n');
    total_tests = sum([results.total_tests]);
    total_passed = sum([results.passed]);
    fprintf('Functions tested: %d\n', length(intermediate_functions));
    fprintf('Total tests: %d\n', total_tests);
    fprintf('Passed: %d\n', total_passed);
    fprintf('Failed: %d\n', total_tests - total_passed);
end

