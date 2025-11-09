function report = generate_analysis_report(protected_fcn, save_file)
%GENERATE_ANALYSIS_REPORT Generate comprehensive analysis report for protected function
%   REPORT = GENERATE_ANALYSIS_REPORT(PROTECTED_FCN) generates a complete
%   analysis report including signature, input types, output structure,
%   behavior prediction, and dependencies.
%
%   REPORT = GENERATE_ANALYSIS_REPORT(PROTECTED_FCN, SAVE_FILE) saves the
%   report to a file (JSON or text format).
%
%   Inputs:
%       PROTECTED_FCN - Name of protected function (without .p extension)
%       SAVE_FILE - Optional filename to save report
%
%   Outputs:
%       REPORT - Structure with complete analysis results
%
%   Example:
%       report = generate_analysis_report('secret_adder2');
%       generate_analysis_report('secret_adder2', 'analysis.json');
%
%   See also: SAVE_ANALYSIS_JSON, SAVE_ANALYSIS_TEXT

    fprintf('=== Generating Comprehensive Analysis Report ===\n');
    fprintf('Function: %s\n\n', protected_fcn);
    
    % Initialize report structure
    report = struct();
    report.function_name = protected_fcn;
    report.timestamp = datestr(now);
    
    % Step 1: Analyze function signature
    fprintf('Step 1/5: Analyzing function signature...\n');
    try
        report.signature = analyze_function_signature(protected_fcn);
        fprintf('  ✓ Signature analysis complete\n\n');
    catch ME
        warning('Signature analysis failed: %s', ME.message);
        report.signature = struct();
        report.signature.error = ME.message;
    end
    
    % Step 2: Analyze input types
    fprintf('Step 2/5: Analyzing input types...\n');
    try
        report.input_types = analyze_input_types(protected_fcn, report.signature);
        fprintf('  ✓ Input type analysis complete\n\n');
    catch ME
        warning('Input type analysis failed: %s', ME.message);
        report.input_types = struct();
        report.input_types.error = ME.message;
    end
    
    % Step 3: Analyze output structure
    fprintf('Step 3/5: Analyzing output structure...\n');
    try
        report.output_structure = analyze_output_structure(protected_fcn);
        fprintf('  ✓ Output structure analysis complete\n\n');
    catch ME
        warning('Output structure analysis failed: %s', ME.message);
        report.output_structure = struct();
        report.output_structure.error = ME.message;
    end
    
    % Step 4: Predict behavior
    fprintf('Step 4/5: Predicting behavior...\n');
    try
        report.behavior_prediction = predict_behavior(protected_fcn);
        fprintf('  ✓ Behavior prediction complete\n\n');
    catch ME
        warning('Behavior prediction failed: %s', ME.message);
        report.behavior_prediction = struct();
        report.behavior_prediction.error = ME.message;
    end
    
    % Step 5: Analyze dependencies
    fprintf('Step 5/5: Analyzing dependencies...\n');
    try
        report.dependencies = analyze_dependencies(protected_fcn);
        fprintf('  ✓ Dependency analysis complete\n\n');
    catch ME
        warning('Dependency analysis failed: %s', ME.message);
        report.dependencies = struct();
        report.dependencies.error = ME.message;
    end
    
    % Create summary
    report.summary = struct();
    if isfield(report.signature, 'inputs')
        report.summary.inputs = report.signature.inputs;
    else
        report.summary.inputs = 'unknown';
    end
    if isfield(report.signature, 'outputs')
        report.summary.outputs = report.signature.outputs;
    else
        report.summary.outputs = 'unknown';
    end
    if isfield(report.behavior_prediction, 'operation')
        report.summary.operation = report.behavior_prediction.operation;
    else
        report.summary.operation = 'unknown';
    end
    if isfield(report.dependencies, 'direct_dependencies')
        report.summary.num_dependencies = length(report.dependencies.direct_dependencies);
    else
        report.summary.num_dependencies = 0;
    end
    
    fprintf('=== Analysis Report Complete ===\n');
    fprintf('Summary:\n');
    fprintf('  Inputs:  %s\n', mat2str(report.summary.inputs));
    fprintf('  Outputs: %s\n', mat2str(report.summary.outputs));
    fprintf('  Operation: %s\n', report.summary.operation);
    fprintf('  Dependencies: %d\n', report.summary.num_dependencies);
    
    % Save report if requested
    if nargin >= 2 && ~isempty(save_file)
        [~, ~, ext] = fileparts(save_file);
        if strcmpi(ext, '.json')
            save_analysis_json(report, save_file);
        else
            save_analysis_text(report, save_file);
        end
        fprintf('\nReport saved to: %s\n', save_file);
    end
end

