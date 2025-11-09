function results = test_advanced_examples()
%TEST_ADVANCED_EXAMPLES Test all advanced examples
%   RESULTS = TEST_ADVANCED_EXAMPLES() tests advanced examples (license
%   checks, stateful, recursive, complex logic).
%
%   Outputs:
%       RESULTS - Structure array with test results
%
%   Example:
%       results = test_advanced_examples();
%
%   See also: TEST_ADVANCED_NESTED, TEST_SIMPLE_EXAMPLES

    fprintf('=== Testing Advanced Examples ===\n\n');
    
    advanced_functions = {
        'secret_license_checker';
        'secret_stateful_counter';
        'secret_recursive_factorial';
        'secret_matrix_operations';
        'secret_file_validator';
    };
    
    results = [];
    
    for i = 1:length(advanced_functions)
        fcn_name = advanced_functions{i};
        fprintf('[%d/%d] Testing: %s\n', i, length(advanced_functions), fcn_name);
        
        try
            test_result = test_wrapper_correctness(fcn_name);
            test_result.function_name = fcn_name;
            test_result.difficulty = 'advanced';
            results = [results; test_result];
        catch ME
            fprintf('  ERROR: %s\n', ME.message);
            error_result = struct();
            error_result.function_name = fcn_name;
            error_result.difficulty = 'advanced';
            error_result.total_tests = 0;
            error_result.passed = 0;
            error_result.failed = 0;
            error_result.error = ME.message;
            results = [results; error_result];
        end
        fprintf('\n');
    end
    
    fprintf('=== Advanced Examples Test Summary ===\n');
    total_tests = sum([results.total_tests]);
    total_passed = sum([results.passed]);
    fprintf('Functions tested: %d\n', length(advanced_functions));
    fprintf('Total tests: %d\n', total_tests);
    fprintf('Passed: %d\n', total_passed);
    fprintf('Failed: %d\n', total_tests - total_passed);
end

