# MATLAB .p File Reverse Engineering

A comprehensive toolkit for reverse engineering MATLAB's protected `.p` (pcode) files. This project provides tools, templates, and examples for working with obfuscated MATLAB code in educational and DevOps contexts.

## What are .p files?

MATLAB `.p` files are "pcode" files - precompiled, obfuscated versions of `.m` files that hide the source code while maintaining functionality. They're commonly used to protect intellectual property in commercial MATLAB toolboxes.

## Why Reverse Engineer .p Files?

- **Learning**: Understanding how MATLAB functions work internally
- **DevOps**: Automating workflows with proprietary MATLAB tools
- **Debugging**: Troubleshooting issues in protected code
- **Integration**: Building wrappers for legacy protected functions

## Quick Start

### 1. Basic Workflow

```bash
# Clone the repository
git clone <this-repo>
cd matlab_ProtectedReverseEngineering

# Generate example .p files from source
matlab -batch "pcode_gen()"

# Generate wrappers for all .p files
matlab -batch "generate_wrappers_batch()"

# Test all functions
matlab -batch "test_all_functions()"

# Or use the reverse engineering template
jupyter notebook ReverseEngineerThing.ipynb
```

### 2. Automated Analysis

```matlab
% Analyze a protected function
report = generate_analysis_report('secret_adder2');

% Save analysis results
save_analysis_json(report, 'analysis_secret_adder.json');

% Test wrapper correctness
results = test_wrapper_correctness('secret_adder');

% Run comprehensive test suite
results = test_all_examples();
```

### 3. Understanding the Process

The reverse engineering process involves creating wrapper functions that can call the protected code:

```matlab
% Original protected function: myfunction.p
% Step 1: Rename to myfunction2.p
% Step 2: Create wrapper myfunction.m

function varargout = myfunction(varargin)
    varargout = {};
    wrapped_fcn = sprintf('%s2', mfilename);
    if nargout(wrapped_fcn) == 0
        feval(wrapped_fcn, varargin{:});
    else
        out = feval(wrapped_fcn, varargin{:});
        if ~isempty(out)
            varargout = out{:};
        end
    end
end
```

## New Features

### Enhanced Tooling
- **Automated Wrapper Generation**: `generate_wrapper()` and `generate_wrappers_batch()`
- **Robust Error Handling**: Comprehensive error handling throughout all tools
- **Batch Processing**: Process multiple files at once
- **Dependency Resolution**: Automatic handling of nested function dependencies

### Analysis Framework
- **Function Signature Prediction**: `analyze_function_signature()`
- **Input Type Analysis**: `analyze_input_types()`
- **Output Structure Analysis**: `analyze_output_structure()`
- **Behavior Prediction**: `predict_behavior()`
- **Dependency Analysis**: `analyze_dependencies()`
- **Comprehensive Reports**: `generate_analysis_report()`

### Structured I/O
- **JSON Support**: Save/load analysis results in JSON format
- **Text Fallback**: Human-readable text format when JSON unavailable
- **Structured Data**: Consistent data structures across all analysis tools

### Comprehensive Examples
- **Simple Examples**: Basic arithmetic (5 functions)
- **Intermediate Examples**: String/array operations, conditionals (4 functions)
- **Intermediate Nested**: Functions calling other protected functions (4 functions)
- **Advanced Examples**: License checks, stateful, recursive (5 functions)
- **Advanced Nested**: Complex workflows with multiple dependencies (4 functions)

See [EXAMPLES.md](EXAMPLES.md) for detailed documentation of all examples.

## Detailed Examples

### Example 1: Simple Function Wrapper

Given a protected function `calculator.p` that performs basic math operations:

```matlab
% After renaming calculator.p to calculator2.p
% Create calculator.m wrapper:

function varargout = calculator(varargin)
    varargout = {};
    wrapped_fcn = sprintf('%s2', mfilename);
    
    % Add debugging capability
    if nargin > 0 && strcmp(varargin{1}, 'debug')
        fprintf('Calling protected function: %s\n', wrapped_fcn);
        fprintf('Input arguments: %d\n', nargin-1);
    end
    
    if nargout(wrapped_fcn) == 0
        feval(wrapped_fcn, varargin{:});
    else
        out = feval(wrapped_fcn, varargin{:});
        if ~isempty(out)
            varargout = out{:};
        end
    end
end
```

### Example 2: Advanced Wrapper with Error Handling

For more robust reverse engineering:

```matlab
function varargout = robust_wrapper(varargin)
    varargout = {};
    wrapped_fcn = sprintf('%s2', mfilename);
    
    try
        % Check if protected function exists
        if exist(wrapped_fcn, 'file') ~= 2
            error('Protected function %s not found', wrapped_fcn);
        end
        
        % Log function calls for debugging
        fprintf('[DEBUG] Calling %s with %d inputs\n', wrapped_fcn, nargin);
        
        if nargout(wrapped_fcn) == 0
            feval(wrapped_fcn, varargin{:});
        else
            out = feval(wrapped_fcn, varargin{:});
            if ~isempty(out)
                varargout = out{:};
            end
        end
        
    catch ME
        fprintf('Error in wrapper: %s\n', ME.message);
        rethrow(ME);
    end
end
```

### Example 3: Batch Processing Multiple .p Files

```matlab
function batch_reverse_engineer()
    % Find all .p files in current directory
    p_files = dir('*.p');
    
    for i = 1:length(p_files)
        [~, fname, ~] = fileparts(p_files(i).name);
        
        % Rename .p to .p2
        movefile(p_files(i).name, [fname '2.p']);
        
        % Generate wrapper
        generate_wrapper(fname);
        
        fprintf('Processed: %s\n', fname);
    end
end

function generate_wrapper(fcn_name)
    wrapper_code = sprintf(['function varargout = %s(varargin)\n' ...
        'varargout = {};\n' ...
        'wrapped_fcn = sprintf(''%%s2'', mfilename);\n' ...
        'if nargout(wrapped_fcn) == 0\n' ...
        '    feval(wrapped_fcn, varargin{:});\n' ...
        'else\n' ...
        '    out = feval(wrapped_fcn, varargin{:});\n' ...
        '    if ~isempty(out)\n' ...
        '        varargout = out{:};\n' ...
        '    end\n' ...
        'end\n'], fcn_name);
    
    fid = fopen([fcn_name '.m'], 'w');
    fprintf(fid, '%s', wrapper_code);
    fclose(fid);
end
```

## Project Structure

```
matlab_ProtectedReverseEngineering/
├── README.md                    # This file
├── LICENSE                      # WTFPL License
├── EXAMPLES.md                  # Comprehensive examples guide
├── SOURCE_ANALYSIS.md          # Source code analysis documentation
├── pcode_gen.m                 # Enhanced script to generate .p files from source
├── generate_wrapper.m          # Automated wrapper generation
├── generate_wrappers_batch.m   # Batch wrapper generation
├── pcode_src/                  # Source MATLAB functions
│   ├── Simple examples:
│   │   ├── secret_adder.m
│   │   ├── secret_subtractor.m
│   │   ├── secret_multiplier.m
│   │   ├── secret_divider.m
│   │   └── secret_power.m
│   ├── Intermediate examples:
│   │   ├── secret_string_concat.m
│   │   ├── secret_array_sum.m
│   │   ├── secret_conditional.m
│   │   └── secret_loop_sum.m
│   ├── Intermediate nested examples:
│   │   ├── secret_calculator.m
│   │   ├── secret_pipeline.m
│   │   ├── secret_validator_chain.m
│   │   └── secret_math_chain.m
│   ├── Advanced examples:
│   │   ├── secret_license_checker.m
│   │   ├── secret_stateful_counter.m
│   │   ├── secret_recursive_factorial.m
│   │   ├── secret_matrix_operations.m
│   │   └── secret_file_validator.m
│   └── Advanced nested examples:
│       ├── secret_orchestrator.m
│       ├── secret_workflow_engine.m
│       ├── secret_license_validator_chain.m
│       └── secret_processing_pipeline.m
├── Analysis Tools:
│   ├── analyze_function_signature.m
│   ├── analyze_input_types.m
│   ├── analyze_output_structure.m
│   ├── predict_behavior.m
│   ├── analyze_dependencies.m
│   ├── generate_analysis_report.m
│   ├── analysis_framework.m
│   ├── save_analysis_json.m
│   ├── load_analysis_json.m
│   ├── save_analysis_text.m
│   └── load_analysis_text.m
├── Test Suites:
│   ├── test_all_functions.m
│   ├── test_wrapper_correctness.m
│   ├── batch_test.m
│   ├── test_dependency_chain.m
│   ├── test_simple_examples.m
│   ├── test_intermediate_examples.m
│   ├── test_intermediate_nested.m
│   ├── test_advanced_examples.m
│   ├── test_advanced_nested.m
│   └── test_all_examples.m
└── Jupyter Notebooks:
    ├── ForwardEngineeringBits.ipynb
    ├── ReverseEngineerThing.ipynb
    ├── VararginPredictionTechniques.ipynb
    └── TechnicalAnalysis.ipynb
```

## Advanced Techniques

### 1. Object-Oriented Programming (OOP) Handling

For OOP classes, the approach differs:

```matlab
% For a class method: MyClass.myMethod.p
% Rename to: MyClass.myMethod2.p
% Create wrapper in MyClass.m:

classdef MyClass < handle
    methods
        function varargout = myMethod(obj, varargin)
            varargout = {};
            wrapped_fcn = sprintf('%s2', mfilename);
            
            % Handle object methods differently
            if nargout(wrapped_fcn) == 0
                feval(wrapped_fcn, obj, varargin{:});
            else
                out = feval(wrapped_fcn, obj, varargin{:});
                if ~isempty(out)
                    varargout = out{:};
                end
            end
        end
    end
end
```

### 2. Function Signature Detection

```matlab
function detect_function_signature(p_file)
    % Rename .p to .p2
    [~, fname, ~] = fileparts(p_file);
    movefile(p_file, [fname '2.p']);
    
    % Try different input/output combinations
    test_cases = {
        {}, 0;           % No inputs, no outputs
        {1}, 0;          % One input, no outputs
        {1, 2}, 0;       % Two inputs, no outputs
        {}, 1;           % No inputs, one output
        {1}, 1;          % One input, one output
        {1, 2}, 1;       % Two inputs, one output
        {1, 2}, 2;       % Two inputs, two outputs
    };
    
    for i = 1:size(test_cases, 1)
        try
            if test_cases{i, 2} == 0
                feval([fname '2'], test_cases{i, 1}{:});
            else
                out = feval([fname '2'], test_cases{i, 1}{:});
            end
            fprintf('Valid signature: %d inputs, %d outputs\n', ...
                length(test_cases{i, 1}), test_cases{i, 2});
        catch
            % Invalid signature, continue testing
        end
    end
end
```

## Troubleshooting

### Common Issues

1. **Function not found**: Ensure the renamed `.p` file (with `2` suffix) exists
2. **Wrong number of arguments**: Use `nargin`/`nargout` to detect function signatures
3. **Class methods**: Handle object-oriented code differently (see OOP section)
4. **Path issues**: Ensure MATLAB can find both the wrapper and protected files

### Debugging Tips

```matlab
% Add debugging to your wrapper
function varargout = debug_wrapper(varargin)
    varargout = {};
    wrapped_fcn = sprintf('%s2', mfilename);
    
    fprintf('=== DEBUG INFO ===\n');
    fprintf('Wrapper function: %s\n', mfilename);
    fprintf('Protected function: %s\n', wrapped_fcn);
    fprintf('Number of inputs: %d\n', nargin);
    fprintf('Number of expected outputs: %d\n', nargout(wrapped_fcn));
    fprintf('Input types: ');
    for i = 1:nargin
        fprintf('%s ', class(varargin{i}));
    end
    fprintf('\n==================\n');
    
    % Rest of wrapper code...
end
```

## Real-World Success Stories

- **NXP Model-Based Design Toolbox**: Successfully reverse engineered licensing components for DevOps automation
- **Legacy Tool Integration**: Wrapped old protected functions for modern CI/CD pipelines
- **Educational Projects**: Used in university courses to teach MATLAB internals

## Contributing

1. Fork the repository
2. Create a feature branch
3. Add your examples and improvements
4. Submit a pull request

## Testing

The project includes comprehensive test suites:

```matlab
% Test all examples by difficulty
test_simple_examples()
test_intermediate_examples()
test_intermediate_nested()
test_advanced_examples()
test_advanced_nested()

% Run all tests
test_all_examples()

% Test wrapper correctness
test_wrapper_correctness('secret_adder')

% Test dependency chains
test_dependency_chain('secret_answerer')

% Batch test all functions
batch_test()
```

## Documentation

All functions include comprehensive help documentation. Use `help function_name` in MATLAB to view documentation:

```matlab
help pcode_gen
help generate_wrapper
help analyze_function_signature
help generate_analysis_report
```

## Caveats

- **OOP Classes**: Require different handling than regular functions
- **Global Variables**: May need special consideration in wrappers
- **Persistent Variables**: Can cause unexpected behavior
- **Performance**: Wrappers add slight overhead
- **Dependencies**: Nested functions require all dependencies to be available

## Legal

If you read the fine print of where ever you got the .p file, you probably shouldn't do this.

![](.notacop.jpg)