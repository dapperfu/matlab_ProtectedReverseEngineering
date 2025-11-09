function results = test_simple_examples()
%TEST_SIMPLE_EXAMPLES Test all simple examples
%   RESULTS = TEST_SIMPLE_EXAMPLES() tests all simple examples (basic
%   arithmetic operations with no dependencies).
%
%   Outputs:
%       RESULTS - Structure array with test results for each function
%
%   Example:
%       results = test_simple_examples();
%
%   See also: TEST_INTERMEDIATE_EXAMPLES, TEST_ADVANCED_EXAMPLES

    fprintf('=== Testing Simple Examples ===\n\n');
    
    simple_functions = {
        'secret_adder';
        'secret_subtractor';
        'secret_multiplier';
        'secret_divider';
        'secret_power';
    };
    
    results = [];
    
    for i = 1:length(simple_functions)
        fcn_name = simple_functions{i};
        fprintf('[%d/%d] Testing: %s\n', i, length(simple_functions), fcn_name);
        
        try
            test_result = test_wrapper_correctness(fcn_name);
            test_result.function_name = fcn_name;
            test_result.difficulty = 'simple';
            results = [results; test_result];
        catch ME
            fprintf('  ERROR: %s\n', ME.message);
            error_result = struct();
            error_result.function_name = fcn_name;
            error_result.difficulty = 'simple';
            error_result.total_tests = 0;
            error_result.passed = 0;
            error_result.failed = 0;
            error_result.error = ME.message;
            results = [results; error_result];
        end
        fprintf('\n');
    end
    
    fprintf('=== Simple Examples Test Summary ===\n');
    total_tests = sum([results.total_tests]);
    total_passed = sum([results.passed]);
    fprintf('Functions tested: %d\n', length(simple_functions));
    fprintf('Total tests: %d\n', total_tests);
    fprintf('Passed: %d\n', total_passed);
    fprintf('Failed: %d\n', total_tests - total_passed);
end

