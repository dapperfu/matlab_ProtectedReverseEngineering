function results = test_all_examples()
%TEST_ALL_EXAMPLES Run all tests with difficulty reporting
%   RESULTS = TEST_ALL_EXAMPLES() runs all test suites and provides a
%   comprehensive summary organized by difficulty level.
%
%   Outputs:
%       RESULTS - Structure with results organized by difficulty
%
%   Example:
%       results = test_all_examples();
%
%   See also: TEST_SIMPLE_EXAMPLES, TEST_INTERMEDIATE_EXAMPLES,
%             TEST_ADVANCED_EXAMPLES

    fprintf('========================================\n');
    fprintf('  Comprehensive Example Test Suite\n');
    fprintf('========================================\n\n');
    
    results = struct();
    
    % Test simple examples
    fprintf('1. Testing Simple Examples...\n');
    fprintf('----------------------------------------\n');
    try
        results.simple = test_simple_examples();
    catch ME
        warning('Simple examples test failed: %s', ME.message);
        results.simple = struct('error', ME.message);
    end
    fprintf('\n');
    
    % Test intermediate examples
    fprintf('2. Testing Intermediate Examples...\n');
    fprintf('----------------------------------------\n');
    try
        results.intermediate = test_intermediate_examples();
    catch ME
        warning('Intermediate examples test failed: %s', ME.message);
        results.intermediate = struct('error', ME.message);
    end
    fprintf('\n');
    
    % Test intermediate nested
    fprintf('3. Testing Intermediate Nested Examples...\n');
    fprintf('----------------------------------------\n');
    try
        results.intermediate_nested = test_intermediate_nested();
    catch ME
        warning('Intermediate nested examples test failed: %s', ME.message);
        results.intermediate_nested = struct('error', ME.message);
    end
    fprintf('\n');
    
    % Test advanced examples
    fprintf('4. Testing Advanced Examples...\n');
    fprintf('----------------------------------------\n');
    try
        results.advanced = test_advanced_examples();
    catch ME
        warning('Advanced examples test failed: %s', ME.message);
        results.advanced = struct('error', ME.message);
    end
    fprintf('\n');
    
    % Test advanced nested
    fprintf('5. Testing Advanced Nested Examples...\n');
    fprintf('----------------------------------------\n');
    try
        results.advanced_nested = test_advanced_nested();
    catch ME
        warning('Advanced nested examples test failed: %s', ME.message);
        results.advanced_nested = struct('error', ME.message);
    end
    fprintf('\n');
    
    % Overall summary
    fprintf('========================================\n');
    fprintf('  Overall Test Summary\n');
    fprintf('========================================\n\n');
    
    difficulty_levels = {'simple', 'intermediate', 'intermediate_nested', ...
        'advanced', 'advanced_nested'};
    
    total_functions = 0;
    total_tests = 0;
    total_passed = 0;
    
    for i = 1:length(difficulty_levels)
        level = difficulty_levels{i};
        if isfield(results, level) && isstruct(results.(level)) && ...
           isfield(results.(level), 'total_tests')
            level_results = results.(level);
            if isstruct(level_results) && length(level_results) > 0
                level_total = sum([level_results.total_tests]);
                level_passed = sum([level_results.passed]);
                level_functions = length(level_results);
                
                fprintf('%s:\n', upper(strrep(level, '_', ' ')));
                fprintf('  Functions: %d\n', level_functions);
                fprintf('  Tests:     %d\n', level_total);
                fprintf('  Passed:    %d\n', level_passed);
                fprintf('  Failed:    %d\n', level_total - level_passed);
                if level_total > 0
                    fprintf('  Success:   %.1f%%\n\n', 100 * level_passed / level_total);
                else
                    fprintf('  Success:   N/A\n\n');
                end
                
                total_functions = total_functions + level_functions;
                total_tests = total_tests + level_total;
                total_passed = total_passed + level_passed;
            end
        end
    end
    
    fprintf('Overall:\n');
    fprintf('  Functions: %d\n', total_functions);
    fprintf('  Tests:     %d\n', total_tests);
    fprintf('  Passed:    %d\n', total_passed);
    fprintf('  Failed:    %d\n', total_tests - total_passed);
    if total_tests > 0
        fprintf('  Success:   %.1f%%\n', 100 * total_passed / total_tests);
    else
        fprintf('  Success:   N/A\n');
    end
end

