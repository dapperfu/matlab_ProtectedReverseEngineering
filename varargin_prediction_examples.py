#!/usr/bin/env python3
"""
Generate Jupyter notebook for varargin/varargout prediction examples
"""

import nbformat as nbf

def create_prediction_notebook():
    """Create a comprehensive Jupyter notebook demonstrating varargin/varargout prediction techniques"""
    
    # Create new notebook
    nb = nbf.v4.new_notebook()
    
    # Add title cell
    title_cell = nbf.v4.new_markdown_cell("""# MATLAB varargin/varargout Prediction Techniques

This notebook demonstrates advanced techniques for predicting function behavior when reverse engineering protected MATLAB `.p` files using `varargin` and `varargout` analysis.

## What You'll Learn

1. **Function Signature Prediction** - Determining input/output counts
2. **Input Type Prediction** - Analyzing input compatibility
3. **Output Structure Prediction** - Predicting return value structure
4. **Function Behavior Prediction** - Inferring mathematical operations
5. **Advanced Wrapper Generation** - Creating intelligent wrappers

## Prerequisites

- MATLAB with the example functions available
- Basic understanding of MATLAB's `varargin`/`varargout` system
- Familiarity with reverse engineering concepts
""")
    nb.cells.append(title_cell)
    
    # Add setup cell
    setup_cell = nbf.v4.new_code_cell("""# Setup and imports
import subprocess
import os
import glob
import time

# Check if we're in the right directory
if not os.path.exists('pcode_src'):
    print("Please run this notebook from the matlab_ProtectedReverseEngineering directory")
    print("Current directory:", os.getcwd())
else:
    print("✓ Found pcode_src directory")
    print("✓ Ready to demonstrate prediction techniques")
""")
    nb.cells.append(setup_cell)
    
    # Add section 1: Basic Signature Prediction
    section1_cell = nbf.v4.new_markdown_cell("""## 1. Basic Function Signature Prediction

The first step in reverse engineering is determining how many inputs and outputs a function expects. This is crucial for creating proper wrappers.

### Key Techniques:
- Test different `nargin`/`nargout` combinations
- Use `try/catch` blocks to handle errors gracefully
- Analyze error messages for clues about expected signatures
""")
    nb.cells.append(section1_cell)
    
    # Add signature prediction code
    sig_pred_cell = nbf.v4.new_code_cell("""# Generate MATLAB code for signature prediction
signature_code = '''
function predict_function_signature(protected_fcn)
    % Predict function signature by testing different input/output combinations
    
    test_cases = {
        {}, 0;           % No inputs, no outputs
        {1}, 0;          % One input, no outputs
        {1, 2}, 0;       % Two inputs, no outputs
        {}, 1;           % No inputs, one output
        {1}, 1;          % One input, one output
        {1, 2}, 1;       % Two inputs, one output
        {1, 2}, 2;       % Two inputs, two outputs
        {1, 2, 3}, 1;    % Three inputs, one output
    };
    
    fprintf('Testing function signature for: %s\\n', protected_fcn);
    fprintf('Format: [inputs] -> [outputs] | Result\\n');
    fprintf('----------------------------------------\\n');
    
    for i = 1:size(test_cases, 1)
        inputs = test_cases{i, 1};
        expected_outputs = test_cases{i, 2};
        
        try
            if expected_outputs == 0
                feval(protected_fcn, inputs{:});
                result = 'SUCCESS (no output)';
            else
                out = feval(protected_fcn, inputs{:});
                if iscell(out)
                    actual_outputs = length(out);
                else
                    actual_outputs = 1;
                end
                result = sprintf('SUCCESS (%d outputs)', actual_outputs);
            end
            
            input_str = sprintf('[%s]', strjoin(cellfun(@num2str, inputs, 'UniformOutput', false), ', '));
            if isempty(input_str)
                input_str = '[]';
            end
            
            fprintf('%s -> [%d] | %s\\n', input_str, expected_outputs, result);
            
        catch ME
            fprintf('[%s] -> [%d] | FAILED: %s\\n', ...
                strjoin(cellfun(@num2str, inputs, 'UniformOutput', false), ', '), ...
                expected_outputs, ME.message);
        end
    end
end
'''

print("Generated signature prediction function:")
print(signature_code)
""")
    nb.cells.append(sig_pred_cell)
    
    # Add section 2: Input Type Prediction
    section2_cell = nbf.v4.new_markdown_cell("""## 2. Input Type Prediction

Once you know the basic signature, the next step is understanding what types of inputs the function accepts.

### Key Techniques:
- Test different data types (numeric, string, struct, etc.)
- Analyze error messages for type-specific clues
- Look for patterns in accepted vs rejected inputs
""")
    nb.cells.append(section2_cell)
    
    # Add input type prediction code
    type_pred_cell = nbf.v4.new_code_cell("""# Generate MATLAB code for input type prediction
type_prediction_code = '''
function predict_input_types(protected_fcn)
    % Predict acceptable input types by testing various data types
    
    test_inputs = {
        {1, 2},                    % Two scalars
        {[1, 2], [3, 4]},          % Two vectors
        {magic(3), magic(3)},      % Two matrices
        {'hello', 'world'},        % Two strings
        {struct('a', 1), struct('b', 2)}, % Two structs
        {1, [2, 3]},               % Mixed types
        {[], []},                  % Empty arrays
        {inf, -inf},               % Special values
        {NaN, NaN},                % NaN values
    };
    
    fprintf('Testing input type compatibility:\\n');
    fprintf('Input Types -> Result\\n');
    fprintf('--------------------\\n');
    
    for i = 1:length(test_inputs)
        inputs = test_inputs{i};
        
        try
            out = feval(protected_fcn, inputs{:});
            
            % Analyze input types
            input_types = cellfun(@class, inputs, 'UniformOutput', false);
            type_str = strjoin(input_types, ', ');
            
            % Analyze output
            if iscell(out)
                output_info = sprintf('Cell array with %d elements', length(out));
            else
                output_info = sprintf('%s [%s]', class(out), mat2str(size(out)));
            end
            
            fprintf('[%s] -> %s\\n', type_str, output_info);
            
        catch ME
            input_types = cellfun(@class, inputs, 'UniformOutput', false);
            type_str = strjoin(input_types, ', ');
            fprintf('[%s] -> ERROR: %s\\n', type_str, ME.message);
        end
    end
end
'''

print("Generated input type prediction function:")
print(type_prediction_code)
""")
    nb.cells.append(type_pred_cell)
    
    # Add section 3: Behavior Prediction
    section3_cell = nbf.v4.new_markdown_cell("""## 3. Function Behavior Prediction

The most interesting part: figuring out what the function actually does by analyzing input-output relationships.

### Key Techniques:
- Test mathematical patterns (identity, zero, negative, etc.)
- Look for linear vs non-linear relationships
- Analyze error patterns and edge cases
- Use statistical analysis on results
""")
    nb.cells.append(section3_cell)
    
    # Add behavior prediction code
    behavior_pred_cell = nbf.v4.new_code_cell("""# Generate MATLAB code for behavior prediction
behavior_prediction_code = '''
function predict_function_behavior(protected_fcn)
    % Predict function behavior by analyzing input-output patterns
    
    test_patterns = {
        {1, 1},                    % Identity test
        {0, 5},                    % Zero test
        {5, 0},                    % Zero test (reverse)
        {1, 2},                    % Basic case
        {2, 3},                    % Another basic case
        {-1, 1},                   % Negative and positive
        {1, -1},                   % Positive and negative
        {0.1, 0.2},                % Small decimals
        {100, 200},                % Large numbers
    };
    
    fprintf('Predicting mathematical behavior:\\n');
    fprintf('Input -> Output | Predicted Operation\\n');
    fprintf('-------------------------------------\\n');
    
    results = [];
    for i = 1:length(test_patterns)
        inputs = test_patterns{i};
        
        try
            out = feval(protected_fcn, inputs{:});
            
            if iscell(out) && length(out) >= 1
                result = out{1};
            else
                result = out;
            end
            
            results(i, :) = [inputs{1}, inputs{2}, result];
            
            input_str = sprintf('[%.2f, %.2f]', inputs{1}, inputs{2});
            output_str = sprintf('%.2f', result);
            
            % Predict operation based on pattern
            if abs(result - (inputs{1} + inputs{2})) < 1e-10
                prediction = 'Addition (a + b)';
            elseif abs(result - (inputs{1} * inputs{2})) < 1e-10
                prediction = 'Multiplication (a * b)';
            elseif abs(result - (inputs{1} - inputs{2})) < 1e-10
                prediction = 'Subtraction (a - b)';
            elseif abs(result - (inputs{1} / inputs{2})) < 1e-10
                prediction = 'Division (a / b)';
            else
                prediction = 'Unknown operation';
            end
            
            fprintf('%s -> %s | %s\\n', input_str, output_str, prediction);
            
        catch ME
            input_str = sprintf('[%.2f, %.2f]', inputs{1}, inputs{2});
            fprintf('%s -> ERROR: %s\\n', input_str, ME.message);
        end
    end
    
    % Statistical analysis
    if size(results, 1) > 1
        fprintf('\\nStatistical Analysis:\\n');
        fprintf('Mean of results: %.2f\\n', mean(results(:, 3)));
        fprintf('Std of results: %.2f\\n', std(results(:, 3)));
        fprintf('Min result: %.2f\\n', min(results(:, 3)));
        fprintf('Max result: %.2f\\n', max(results(:, 3)));
    end
end
'''

print("Generated behavior prediction function:")
print(behavior_prediction_code)
""")
    nb.cells.append(behavior_pred_cell)
    
    # Add section 4: Advanced Wrapper Generation
    section4_cell = nbf.v4.new_markdown_cell("""## 4. Advanced Wrapper Generation

Combine all prediction techniques into an intelligent wrapper that can adapt to different function behaviors.

### Features:
- Automatic signature detection
- Input type validation
- Output structure prediction
- Error handling and recovery
- Performance monitoring
""")
    nb.cells.append(section4_cell)
    
    # Add advanced wrapper code
    advanced_wrapper_cell = nbf.v4.new_code_cell("""# Generate advanced wrapper with prediction capabilities
advanced_wrapper_code = '''
function varargout = intelligent_wrapper(varargin)
    % Advanced wrapper with prediction capabilities
    % Generated automatically for reverse engineering
    
    varargout = {};
    wrapped_fcn = sprintf('%%s2', mfilename);
    
    % Prediction and analysis variables
    start_time = tic;
    input_analysis = struct();
    output_analysis = struct();
    
    try
        % Input analysis and prediction
        input_analysis.num_inputs = nargin;
        input_analysis.input_types = cellfun(@class, varargin, 'UniformOutput', false);
        input_analysis.input_sizes = cellfun(@size, varargin, 'UniformOutput', false);
        
        % Predict expected behavior based on inputs
        if all(cellfun(@isnumeric, varargin)) && all(cellfun(@isscalar, varargin))
            predicted_operation = 'scalar_numeric';
        elseif all(cellfun(@isnumeric, varargin))
            predicted_operation = 'array_numeric';
        else
            predicted_operation = 'mixed_type';
        end
        
        % Log prediction info
        fprintf('[PREDICT] Function: %s, Inputs: %d, Type: %s\\n', ...
            wrapped_fcn, nargin, predicted_operation);
        
        % Call protected function
        if nargout(wrapped_fcn) == 0
            feval(wrapped_fcn, varargin{:});
        else
            out = feval(wrapped_fcn, varargin{:});
            if ~isempty(out)
                varargout = out{:};
                
                % Output analysis
                output_analysis.num_outputs = length(varargout);
                output_analysis.output_types = cellfun(@class, varargout, 'UniformOutput', false);
                output_analysis.output_sizes = cellfun(@size, varargout, 'UniformOutput', false);
                
                % Log output analysis
                fprintf('[RESULT] Outputs: %d, Types: [%s]\\n', ...
                    output_analysis.num_outputs, strjoin(output_analysis.output_types, ', '));
            end
        end
        
        % Performance monitoring
        elapsed_time = toc(start_time);
        fprintf('[PERF] Execution time: %.4f seconds\\n', elapsed_time);
        
    catch ME
        % Enhanced error handling with prediction context
        fprintf('[ERROR] Function: %s, Inputs: %d, Error: %s\\n', ...
            wrapped_fcn, nargin, ME.message);
        
        % Attempt recovery based on prediction
        if strcmp(predicted_operation, 'scalar_numeric') && nargin == 2
            fprintf('[RECOVERY] Attempting fallback for scalar numeric operation\\n');
            try
                % Try basic arithmetic operations
                varargout = {varargin{1} + varargin{2}};
                fprintf('[RECOVERY] Fallback successful (addition)\\n');
            catch
                rethrow(ME);
            end
        else
            rethrow(ME);
        end
    end
end
'''

print("Generated advanced wrapper function:")
print(advanced_wrapper_code)
""")
    nb.cells.append(advanced_wrapper_cell)
    
    # Add practical example section
    practical_cell = nbf.v4.new_markdown_cell("""## 5. Practical Example: Reverse Engineering a Mystery Function

Let's put it all together with a real example. We'll use the existing `secret_adder` function as our "mystery" function.
""")
    nb.cells.append(practical_cell)
    
    # Add practical example code
    practical_example_cell = nbf.v4.new_code_cell("""# Run the prediction examples
print("Running MATLAB prediction examples...")

# First, let's make sure we have the source functions
source_files = glob.glob("pcode_src/*.m")
print(f"Found {len(source_files)} source files:")
for f in source_files:
    print(f"  - {f}")

# Generate .p files from source
print("\\nGenerating .p files from source...")
try:
    result = subprocess.run(['matlab', '-batch', 'run("pcode_gen.m")'], 
                          capture_output=True, text=True, timeout=30)
    if result.returncode == 0:
        print("✓ Successfully generated .p files")
    else:
        print(f"✗ Error generating .p files: {result.stderr}")
except subprocess.TimeoutExpired:
    print("✗ MATLAB command timed out")
except FileNotFoundError:
    print("✗ MATLAB not found in PATH")

# Check for generated .p files
p_files = glob.glob("*.p")
print(f"\\nFound {len(p_files)} .p files:")
for f in p_files:
    print(f"  - {f}")

# Now run the prediction examples
if p_files:
    print("\\nRunning prediction examples...")
    try:
        result = subprocess.run(['matlab', '-batch', 'varargin_prediction_examples()'], 
                              capture_output=True, text=True, timeout=60)
        if result.returncode == 0:
            print("✓ Prediction examples completed successfully")
            print("\\nOutput:")
            print(result.stdout)
        else:
            print(f"✗ Error running examples: {result.stderr}")
    except subprocess.TimeoutExpired:
        print("✗ MATLAB command timed out")
    except FileNotFoundError:
        print("✗ MATLAB not found in PATH")
else:
    print("\\nNo .p files found. Please run pcode_gen.m first.")
""")
    nb.cells.append(practical_example_cell)
    
    # Add conclusion
    conclusion_cell = nbf.v4.new_markdown_cell("""## Conclusion

These prediction techniques provide a systematic approach to reverse engineering protected MATLAB functions:

1. **Start with signature prediction** - Determine basic input/output requirements
2. **Analyze input types** - Understand what data types are accepted
3. **Predict behavior** - Use mathematical patterns to infer functionality
4. **Build intelligent wrappers** - Combine all techniques for robust reverse engineering

### Key Benefits:
- **Systematic approach** - Reduces guesswork and trial-and-error
- **Error resilience** - Handles edge cases and unexpected inputs
- **Performance monitoring** - Tracks execution time and behavior
- **Recovery mechanisms** - Attempts fallback operations when possible

### Next Steps:
- Apply these techniques to your own protected functions
- Extend the prediction algorithms for more complex scenarios
- Integrate with automated reverse engineering pipelines
""")
    nb.cells.append(conclusion_cell)
    
    return nb

def main():
    """Generate the notebook and save it"""
    print("Generating varargin prediction notebook...")
    
    # Create the notebook
    nb = create_prediction_notebook()
    
    # Save the notebook
    output_file = "VararginPredictionTechniques.ipynb"
    with open(output_file, 'w') as f:
        nbf.write(nb, f)
    
    print(f"✓ Notebook generated: {output_file}")
    print("You can now open this notebook in Jupyter to explore the examples.")

if __name__ == "__main__":
    main()
