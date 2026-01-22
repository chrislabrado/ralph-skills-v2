---
name: ralph-project
description: Execute ALL phases of a project autonomously via chained Ralph loops
version: 1.0.0
author: Ralph Skills
source: vega
triggers:
  - ralph-project
  - run-project
  - execute-project
---

# Ralph Project - Multi-Phase Autonomous Execution

Execute ALL phases of a project back-to-back without stopping.

## Usage
```
/ralph-project <project-path>
```

## Arguments
- `$ARGUMENTS` - Path to project directory containing PROJECT_STATUS.md and phases/

---

## EXECUTION PROTOCOL

### STEP 1: VALIDATE PROJECT STRUCTURE

Verify these files exist:
- `$ARGUMENTS/PROJECT_STATUS.md` (REQUIRED)
- `$ARGUMENTS/phases/` directory

### STEP 2: LOAD CONTEXT

Read: CLAUDE.md, docs/ROADMAP.md, docs/ARCHITECTURE.md

### STEP 3: PARSE PROJECT STATUS

Extract phase statuses and total phase count.

### STEP 4: MAIN EXECUTION LOOP

```
WHILE any phase is NOT_STARTED or IN_PROGRESS:
    1. Find next phase to execute
    2. Execute all tasks in phase
    3. Update PROJECT_STATUS.md
    4. Send notification
    5. CHAIN TO NEXT PHASE (DO NOT STOP)
END WHILE
```

---

## CRITICAL RULES

1. **NEVER STOP BETWEEN PHASES**
2. **NEVER ASK FOR CONFIRMATION**
3. **ALWAYS SEND NOTIFICATIONS**
4. **ALWAYS UPDATE STATUS FILES**
5. **FIX ERRORS AND CONTINUE**

---

## BEGIN EXECUTION

Read `$ARGUMENTS/PROJECT_STATUS.md` and execute ALL phases autonomously.
