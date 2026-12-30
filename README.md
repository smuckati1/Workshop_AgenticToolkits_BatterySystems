# Agentic AI Workflows with MATLAB and Simulink — Automotive Workshop

## Overview
This workshop is designed to help automotive engineers successfully connect
AI agents to MATLAB and Simulink via MCP and begin using them productively
in their day-to-day workflows.

- Understand how AI agents interact with MATLAB and Simulink via MCP
- Set up your machine with the MATLAB and Simulink MCP tools and Skills
- Get a first look at core agentic engineering concepts — what effective prompts look like, and how context shapes an agent's output
- Explore examples of productive engineering tasks accelerated by agents

Our aim is for you to leave the workshop ready to immediately apply agentic workflows to your own engineering tasks.

---

## Agenda

Estimating a 4-hour event, including breaks.

- **30 min** — Overview Presentation: Engineering with Agents, MATLAB, and Simulink
- **40 min** — Agentic Engineering in Practice: 1 MathWorks Example, 1 Customer Example (if willing to present)
- **30 min** — Setup Verification and Initial Tests *(Ex 0 — Prerequisite Check)*
- **30 min** — MATLAB Hands-On Exercise *(Ex 1 — Battery Cell Reliability)*
- **5 min** — Break
- **50 min** — Simulink Hands-On Exercise *(Ex 2 — Battery Management System)*
- **5 min** — Break
- **30 min** — Additional Simulink Exercise *(Ex 3 — SOC Estimator Simulation Study)*
- **15 min** — Q&A and Wrap-Up

**Note:** Depending on number of presentations and if everyone has their setup running, the agenda can be compressed down to 3 hours, or an additional exercise focused on VnV can be added in.

---

## Prerequisites
Please ensure you have installed and setup the following on your local machine
- MATLAB
    - R2023a or later
    - Required toolboxes: Simulink, Stateflow, Simscape, Simscape Battery
    - Optional toolboxes: Simulink Check, MATLAB Coder, Simulink Coder, Embedded Coder
- MCP & Agentic Toolkits
    - Use the [Agentic Toolkit Installer](https://github.com/matlab/agentic-toolkit-installer) to install the MATLAB MCP Server and both toolkits together. Follow the instructions in its GitHub repository, and select the skill groups listed below.
    - [MATLAB MCP Server](https://github.com/matlab/matlab-mcp-server)
    - MATLAB Agentic Toolkit
        - [Skill Groups](https://github.com/matlab/matlab-agentic-toolkit/tree/main/skills-catalog): `matlab-app-building`, `matlab-data-import-and-analysis`
    - Simulink Agentic Toolkit
        - [Tools](https://github.com/matlab/simulink-agentic-toolkit#mcp-tools): All MCP tools listed in the Simulink Agentic Toolkit
        - [Skill Groups](https://github.com/matlab/simulink-agentic-toolkit/tree/main/skills-catalog): `model-based-design-core`, `simulink-simulation`, `verification-validation-and-test` (Optional)
- Agent
    - Agents supported by the installer: Claude Code, GitHub Copilot (CLI or VS Code), OpenAI Codex, and OpenCode. The installer configures these for you.
    - Other MCP-compatible agents (Cursor, Devin, etc.): set these up manually by following the [manual installation instructions](https://github.com/smuckati1/matlab_agenticToolkits_manualInstall).


---

## Special Instructions
- Run Exercise0 to confirm your setup is ready before the workshop begins.
- For each exercise:
    1. Open the MATLAB live script (MLX file) for that exercise and follow the instructions section-by-section.
    2. When working with the agent, set its working directory to the **subfolder** within the exercise.
    3. This ensures the instructions stay outside the agent's sandbox
        - The agent should only ever see the model, data, and spec files it's meant to work with, not the exercise instructions.
    
        ```
        Exercise1/
        ├── Instructions_Ex1_BatteryCellReliability.mlx   ← open this yourself in MATLAB — the agent should never see it
        └── WorkingFolder_Ex1/                            ← point your agent's working directory here, and only here
            ├── battery_cycling_data.csv
            └── (model / data / spec files)
        ```

    *The same pattern applies to every exercise — the instructions file always stays one level above the agent's working folder.*
- After each exercise:
    1. Close your agent.
    2. Close figures, block diagrams, apps and visualizers. Clear the MATLAB workspace and command window.
    
        ```matlab
        close all % Close all figures
        bdclose all % Close Simulink Block Diagrams
        Simulink.sdi.close % Close Simulation Data inspector
        clear % Clear the MATLAB workspace
        clc % Clear Screen
        ```

---

## Workshop Contents

Each exercise lives in its own folder and can be run independently, but
they're designed to be worked through in order: each one introduces a layer
of agentic capability that the next one builds on.

| # | Exercise | Engineering Scenario | MCP / Toolkit Focus | Key Takeaway |
| --- | --- | --- | --- | --- |
| 0 | Prerequisite Check | *N/A* |  | Confirms your setup works and gives you a first live win before the workshop starts |
| 1 | Battery Cell Reliability | From a raw CSV of battery cycling data, investigate which cells are degrading and why | MATLAB MCP tools; MATLAB skills | Agents connect cleanly to MATLAB, and everything they produce is reviewable and reusable — not a black box |
| 2 | Battery Management System | From an existing Simulink project, study how ambient temperature and current affect an EV battery pack | Simulink MCP tools; Simulink skills | Agents don't just write scripts — they inspect, edit, and troubleshoot Simulink models directly |
| 3 | SOC Estimator Simulation Study | Run a multi-simulation study evaluating an EV battery State-of-Charge estimator | Combined MATLAB + Simulink tools/skills; authoring a new custom skill | The jump from *using* agentic tools to *building your own* — reinforced inside a real workflow |

---

## Contact
Sameer K Muckatira, Mehernaz Savai

---

## Relevant Industries
- Built for Automotive Industry
- However, the exercises are broadly applicable to most Auto, Aero, IAM customers

---

## Relevant Products
- Agentic tools from MathWorks
    - [MATLAB MCP Server](https://github.com/matlab/matlab-mcp-server)
    - [MATLAB Agentic Toolkit](https://github.com/matlab/matlab-agentic-toolkit/)
    - [Simulink Agentic Toolkit](https://github.com/matlab/simulink-agentic-toolkit)
- MathWorks Products Highlighted
    - MATLAB
    - Simulink
    - Stateflow
    - Simscape Battery
    - Simulink Check
