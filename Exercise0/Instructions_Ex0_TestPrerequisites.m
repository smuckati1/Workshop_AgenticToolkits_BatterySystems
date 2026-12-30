%[text] # Agentic AI Workflow Prerequisite Check
%[text] This hands-on exercise verifies that MATLAB, Simulink, MCP tools, and required agent skills are ready before starting the workshop exercises. Check installed products, confirm your AI agent can see the MCP tools and required skills, and run one small MATLAB task and one small Simulink task.
%[text:tableOfContents]{"heading":"Workshop Contents"}
%%
%[text] ## Prerequisites
%[text] **MATLAB**
%[text] - R2023a or later
%[text] - Required toolboxes: Simulink, Stateflow, Simscape, Simscape Battery
%[text] - Optional toolboxes: Simulink Check, MATLAB Coder, Simulink Coder, Embedded Coder \
%[text] **MCP & Agentic Toolkits**
%[text] Install these together with the [Agentic Toolkit Installer](https://github.com/matlab/agentic-toolkit-installer).
%[text] - MATLAB MCP Server
%[text] - MATLAB Agentic Toolkit
%[text] - Simulink Agentic Toolkit \
%[text] The table lists the skills used in this workshop and the skill group each one belongs to.
%[text:table]{"columnWidths":[86,239,595]}
%[text] | Toolkit | Skill group | Skills used |
%[text] | --- | --- | --- |
%[text] | MATLAB | `matlab-app-building` | `matlab-build-app`, `matlab-build-chart` |
%[text] | MATLAB | `matlab-data-import-and-analysis` | `matlab-analyze-data`, `matlab-import-export-data` |
%[text] | Simulink | `model-based-design-core` | `simulink-build-model`, `simulink-simulate-model` |
%[text] | Simulink | `simulink-simulation` | `simulink-author-input-signals` |
%[text] | Simulink | `verification-validation-and-test` | `model-advisor-check-model-compliance` (optional) |
%[text:table]
%[text] **Agent**
%[text] - Agents supported by the installer: Claude Code, GitHub Copilot (CLI or VS Code), OpenAI Codex, and OpenCode
%[text] - Other MCP-compatible agents (Cursor, Devin, etc.): follow the [manual installation instructions](https://github.com/smuckati1/matlab_agenticToolkits_manualInstall) \
%%
%[text] ## Setup Tests
%[text] Make `WorkingFolder_Ex0` your working folder. This is where the agent will be working. 
% Identify the folder where this instructions file is located
InstructionsFile = matlab.desktop.editor.getActiveFilename;
scriptDir = fileparts(InstructionsFile);
disp(['Instructions are in: ' scriptDir])

% Move into the working directory
workingDirectory = fullfile(scriptDir, 'WorkingFolder_Ex0');
cd(workingDirectory)
disp(['Working directory for this exercise: ' workingDirectory])
%%
%[text] ### Step 1: Check required toolboxes are installed
%[text] First, confirm that MATLAB can see the MathWorks products used across the workshop. The required products support the core exercises. The optional products are needed for model checks and code generation tasks.
requiredProducts = [
    "MATLAB"
    "Simulink"
    "Stateflow"
    "Simscape"
    "Simscape Battery"
    ];

optionalProducts = [
    "Simulink Check"
    "MATLAB Coder"
    "Simulink Coder"
    "Embedded Coder"
    ];


% Check the list of products for the exercise against the list setup on
% this machine, compared using the command "ver"

installedProducts = string({ver().Name}).';
requiredStatus = table(requiredProducts, ismember(requiredProducts, installedProducts), ...
    'VariableNames', ["Product", "Installed"]);
optionalStatus = table(optionalProducts, ismember(optionalProducts, installedProducts), ...
    'VariableNames', ["Product", "Installed"]);
%[text] 
disp(requiredStatus)
disp(optionalStatus)
% Print an error message or indicate all products are available.
missingRequired = requiredStatus.Product(~requiredStatus.Installed);
if ~isempty(missingRequired)
    error('Missing required products: %s. \nPlease ensure you have all the required products and licenses before proceeding.', strjoin(missingRequired));
else
    fprintf('All required products are installed.\n')
end
%%
%[text] ### Step 2: Set Up MATLAB to Connect to an Agent
%[text] Run these two commands in each MATLAB session.
%[text] First, run a quick health check of the toolkit installation. Confirm that the output shows `Result: PASS` before you continue.
satk_doctor;
%[text] Then share this MATLAB session so that your agent can connect to it.
shareMATLABSession;
%[text] **▶ Action: Launch your agent** with the same working directory as MATLAB.
disp(pwd)
%%
%[text] ### Step 3: Open your AI agent and check all MCP tools are available
%[text] Now confirm your agent can see the MCP server and tools needed for this workshop.
%[text] **Action:**
%[text] 1. Open your agent in `WorkingFolder_Ex0`, not in the main repository folder.
%[text] 2. Check your configured MCP server list. It should include the MATLAB MCP server.
%[text]     - See your agent's documentation for how to do this. For example, in Claude Code, run `/mcp`.
%[text] 3. Confirm the MATLAB MCP server is connected.
%[text] 4. Confirm 14 or more MCP tools are listed, including the tools in this table. \
%[text:table]
%[text] | MATLAB MCP tools | Simulink MCP tools |
%[text] | --- | --- |
%[text] | `detect_matlab_toolboxes` | `model_overview` |
%[text] | `check_matlab_code` | `model_read` |
%[text] | `evaluate_matlab_code` | `model_read_diagnostics` |
%[text] | `run_matlab_file` | `model_query_params` |
%[text] | `run_matlab_test_file` | `model_resolve_params` |
%[text] |   | `model_scan` |
%[text] |   | `model_edit` |
%[text] |   | `model_test` |
%[text] |   | `model_check` |
%[text:table]
%%
%[text] ### Step 4: Check all prerequisite skills are installed 
%[text] Confirm that your agent can access the MATLAB and Simulink skills used in the later exercises.
%[text] 
%[text] **Prompt:**
%[text] ```
%[text] Check if I have access to the following skills. Give me a summary table of which skills are available or missing.
%[text] 
%[text] MATLAB Agentic Toolkit Skills:
%[text] matlab-import-export-data
%[text] matlab-analyze-data
%[text] matlab-build-chart
%[text] matlab-build-app
%[text] 
%[text] Simulink Agentic Toolkit Skills:
%[text] simulink-simulate-model
%[text] simulink-build-model
%[text] simulink-author-input-signals
%[text] model-advisor-check-model-compliance (Optional, used in exercise 2)
%[text] ```
%[text] 
%[text] **▶ Action: If Step 4 Fails**
%[text] If any skills are missing, they are probably not registered with your agent. All the skills listed above, except the optional ones, must be registered before you continue with the workshop.
%[text] **If the installer supports your agent:** Open a terminal in the folder where you downloaded the installer. Run `status` to see which skill groups are configured, then run `configure` to add the missing ones. Then restart your agent and repeat Step 4.
%[text] - Windows: `.\agentic-toolkit-installer.exe status`, then `.\agentic-toolkit-installer.exe configure`
%[text] - macOS or Linux: `./agentic-toolkit-installer status`, then `./agentic-toolkit-installer configure` \
%[text] **If you set up your agent manually:** The skills are most likely already on your machine. Run this section to find their location.
% Default location of the agentic toolkits on each operating system
if ispc
    toolkitsDir = fullfile(getenv('APPDATA'), 'MathWorks', 'Agentic Toolkits', 'v1', 'toolkits');
elseif ismac
    toolkitsDir = fullfile(getenv('HOME'), 'Library', 'Application Support', 'MathWorks', 'Agentic Toolkits', 'v1', 'toolkits');
else
    toolkitsDir = fullfile(getenv('HOME'), '.MathWorks', 'AgenticToolkits', 'v1', 'toolkits');
end

% Show each skills folder and whether it exists on this machine
skillsFolders = string(fullfile(toolkitsDir, ...
    {'matlab-agentic-toolkit'; 'simulink-agentic-toolkit'}, 'skills-catalog'));
for k = 1:numel(skillsFolders)
    if isfolder(skillsFolders(k))
        fprintf('Found:     %s\n', skillsFolders(k))
    else
        fprintf('Not found: %s\n', skillsFolders(k))
    end
end
%[text] Then follow the "Add Skills" step in the [manual installation instructions](https://github.com/smuckati1/matlab_agenticToolkits_manualInstall), using the skill groups listed in the Prerequisites of this exercise. Restart your agent and repeat Step 4.
%%
%[text] ### Step 5: Plot a sine wave in MATLAB to test connection
%[text] Use a small MATLAB plotting task to verify that your agent can send code to MATLAB and that MATLAB can return the result.
%[text] **Prompt:**
%[text] ```
%[text] Plot a sine wave in MATLAB from 0 to 2*pi. Use a titled figure, labeled axes, and grid lines.
%[text] ```
%[text] 
%%
%[text] ### Step 6: Create a Simulink model to test connection
%[text] Use a small Simulink task to verify that your agent can create, edit, and simulate a model through the Simulink MCP tools.
%[text] **Prompt:**
%[text] ```
%[text] Create a simple Simulink model for a lookup-based torque estimation model for an electric motor.
%[text] ```
%[text] 

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":40}
%---
