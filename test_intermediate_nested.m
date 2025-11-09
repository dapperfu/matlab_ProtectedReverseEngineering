function results = test_intermediate_nested()
%TEST_INTERMEDIATE_NESTED Test nested/chained intermediate examples
%   RESULTS = TEST_INTERMEDIATE_NESTED() tests intermediate examples that
%   call other protected functions.
%
%   Outputs:
%       RESULTS - Structure array with test results
%
%   Example:
%       results = test_intermediate_nested();
%
%   See also: TEST_INTERMEDIATE_EXAMPLES, TEST_DEPENDENCY_CHAIN

    fprintf('=== Testing Intermediate Nested Examples ===\n\n');
    
    nested_functions = {
        'secret_calculator';
        'secret_pipeline';
        'secret_validator_chain';
        'secret_math_chain';
    };
    
    results = [];
    
    for i = 1:length(nested_functions)
        fcn_name = nested_functions{i};
        fprintf('[%d/%d] Testing: %s\n', i, length(nested_functions), fcn_name);
        
        try
            % Test dependency chain first
            dep_result = test_dependency_chain(fcn_name);
            
            % Then test function correctness
            test_result = test_wrapper_correctness(fcn_name);
            test_result.function_name = fcn_name;
            test_result.difficulty = 'intermediate_nested';
            test_result.dependency_test = dep_result;
            results = [results; test_result];
        catch ME
            fprintf('  ERROR: %s\n', ME.message);
            error_result = struct();
            error_result.function_name = fcn_name;
            error_result.difficulty = 'intermediate_nested';
            error_result.total_tests = 0;
            error_result.passed = 0;
            error_result.failed = 0;
            error_result.error = ME.message;
            results = [results; error_result];
        end
        fprintf('\n');
    end
    
    fprintf('=== Intermediate Nested Examples Test Summary ===\n');
    total_tests = sum([results.total_tests]);
    total_passed = sum([results.passed]);
    fprintf('Functions tested: %d\n', length(nested_functions));
    fprintf('Total tests: %d\n', total_tests);
    fprintf('Passed: %d\n', total_passed);
    fprintf('Failed: %d\n', total_tests - total_passed);
end

