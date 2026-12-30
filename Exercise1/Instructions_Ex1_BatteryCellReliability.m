%[text] # Agentic AI Workflows with MATLAB for Engineering Analysis
%[text] This hands-on exercise shows how an agent can connect with MATLAB to support an end-to-end engineering analysis workflow. Start with a raw dataset, use natural-language prompts to guide MATLAB-based inspection, visualization, and modeling, and finish by building an interactive dashboard.
%[text:tableOfContents]{"heading":"Workshop Contents"}
%[text] ## Problem Statement 
%[text] You are provided with a dataset of battery cells undergoing cycling tests. One cell in the pack is degrading faster than the others, but it isn't obvious from the raw data alone. You need to identify which cell is the problem, understand what's likely driving the degradation, and estimate how much useful life the cell has left. Then build a dashboard that makes it easy to review cell data.
%[text:table]
%[text] | Step | Topic | Outcome |
%[text] | --- | --- | --- |
%[text] | 1 | Inspect the dataset | Determine what kind of battery test the CSV appears to represent. |
%[text] | 2 | Identify the failing battery cell | Rank all cells from healthiest to most concerning using capacity and SOH evidence. |
%[text] | 3 | Understand why the cell is failing | Infer likely degradation mechanisms using calculations and visualizations. |
%[text] | 4 | Build a dashboard | Create an interactive MATLAB Battery Reliability Dashboard for design review. |
%[text:table]
%%
%[text] ## Prerequisites
%[text] **MATLAB**
%[text] - R2023a or later \
%[text] **MCP & Agentic Toolkits**
%[text] Install these together with the [Agentic Toolkit Installer](https://github.com/matlab/agentic-toolkit-installer).
%[text] - MATLAB MCP Server
%[text] - MATLAB Agentic Toolkit
%[text] - Simulink Agentic Toolkit \
%[text] The table lists the skills used in this exercise and the skill group each one belongs to.
%[text:table]
%[text] | Toolkit | Skill group | Skills used |
%[text] | --- | --- | --- |
%[text] | MATLAB | `matlab-app-building` | `matlab-build-app`, `matlab-build-chart` |
%[text] | MATLAB | `matlab-data-import-and-analysis` | `matlab-analyze-data`, `matlab-import-export-data` |
%[text:table]
%[text] **Agent**
%[text] - Agents supported by the installer: Claude Code, GitHub Copilot (CLI or VS Code), OpenAI Codex, and OpenCode
%[text] - Other MCP-compatible agents (Cursor, Devin, etc.): follow the [manual installation instructions](https://github.com/smuckati1/matlab_agenticToolkits_manualInstall) \
%[text] ## Setup
%[text] Make `WorkingFolder_Ex1` your working folder. This is where the agent will be working. Confirm the required exercise files are in there. 
% Identify the folder where this instructions file is located
InstructionsFile = matlab.desktop.editor.getActiveFilename;
scriptDir = fileparts(InstructionsFile);
disp(['Instructions are in: ' scriptDir])

% Move into the working directory
workingDirectory = fullfile(scriptDir, 'WorkingFolder_Ex1');
cd(workingDirectory)
disp(['Working directory for this exercise: ' workingDirectory])

% Confirm you are in the right directory
datasetFile = "battery_cycling_data.csv";

if ~isfile(datasetFile)
    error('CSV Dataset not found.');
else 
    fprintf('Dataset found');
end
%%
%[text] First, run a quick health check of the toolkit installation. Confirm that the output shows `Result: PASS` before you continue.
satk_doctor;
%[text] Then share this MATLAB session so that your agent can connect to it.
shareMATLABSession;
%[text] **▶ Action: Launch your agent** with the same working directory as MATLAB.
disp(pwd)
%%
%[text] ## Exercises
%[text] ### Step 1: Inspect the Dataset
%[text] Let's start by understanding the structure of the dataset and the apparent test protocol. The expected output is a concise explanation of the battery test type, supported by column names, current and voltage behavior, step structure, cycle labels, and test duration.
%[text] 
%[text] **Prompt:**
%[text] ```
%[text] You are a battery reliability agent. You will be asked to perform different kinds of analysis. 
%[text] Make sure to save any analysis you do in a MATLAB script. 
%[text] First, analyze battery_cycling_data.csv in MATLAB and tell me what kind of battery test this appears to be.
%[text] ```
%[text] 
%%
%[text] ### Step 2: Identify the Failing Cell
%[text] Next, we would like to determine which cell is degrading fastest and rank all cells. The expected output should include visualizations such as capacity fade trends, SOH or retention plots, RPT capacity trends, and temperature trends.
%[text] 
%[text] **Prompt:**
%[text] ```
%[text] Determine which cell is degrading the fastest. 
%[text] Create the appropriate visualizations in MATLAB and explain what evidence supports your conclusion. 
%[text] Rank all cells from healthiest to most concerning.
%[text] ```
%[text] 
%%
%[text] ### Step 3: Understand the Reason for Failure
%[text] To really understand the data, we need to move beyond identifying the failing cell and explain why it is degrading. The expected output should connect quantitative evidence to plausible degradation mechanisms.
%[text] 
%[text] **Prompt:**
%[text] ```
%[text] What is the most likely reason for this cell to degrade faster than others. 
%[text] Support your answer with quantitative evidence, calculations, and MATLAB visualizations.
%[text] ```
%[text] 
%%
%[text] ### Step 4: Build a Dashboard
%[text] Finally, let's create an interactive MATLAB dashboard that presents the analysis in a form suitable for a battery design review.
%[text] Skills are reusable instruction sets that guide the agent to follow domain-specific best practices instead of improvising every workflow from scratch. They help the agent choose the right patterns, tools, and validation steps for tasks like MATLAB analysis, live script creation, or app building. 
%[text] The following prompts should trigger the MATLAB app-building skill (if installed). This skill keeps the implementation aligned with MATLAB UI conventions, such as using uifigure, uigridlayout, and class-based app code instead of ad hoc plotting scripts. 
%[text] **Note on time:** Allow extra time for this step, because the agent may ask you a few design questions and ask you to approve a plan before it builds the app.
%[text] 
%[text] **Prompt:**
%[text] ```
%[text] Create an interactive MATLAB Battery Reliability App. 
%[text] The app should load battery_cycling_data.csv and let me select a cell, inspect voltage/current/temperature traces, view SOH and capacity fade trends, 
%[text] compare CV hold duration growth, estimate RUL to 80% SOH, and show an engineering summary that identifies the most concerning cell with supporting evidence. 
%[text] The dashboard should look like something an engineering team would use during a battery design review.
%[text] ```
%[text] 
%%
%[text] ## Further Exploration 
%[text] This exercise showed how far natural-language prompts and a couple of built-in skills can complete a real data-analysis and build a dashboard. The same pattern extends well beyond this one dataset. A few ways to keep building on it:
%[text:table]
%[text] | Area | Example |
%[text] | --- | --- |
%[text] | Reusable prompt libraries  | Save prompts for dataset inspection, degradation ranking, RUL prediction, and dashboard  |
%[text] | Custom agent skills | Encode battery-specific methods such as SOH calculation, RPT analysis, artifact checks |
%[text] | Automated documentation  | Generate MATLAB scripts, live scripts, summaries, and design-review materials from the analysis |
%[text:table]
%[text] 

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":40}
%---
