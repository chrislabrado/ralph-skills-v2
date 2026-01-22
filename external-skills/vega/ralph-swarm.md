---
name: ralph-swarm
description: Execute multiple Ralph loops in parallel across different task files
version: 1.0.0
author: Ralph Skills
source: vega
triggers:
  - ralph-swarm
  - swarm
  - parallel
---

# Ralph Swarm - Parallel Task Execution

Execute multiple Ralph loops in parallel.

## Usage
```
/ralph-swarm <task-file-1> <task-file-2> [task-file-3...]
```

## Arguments
- `$ARGUMENTS` - Space-separated paths to task files (minimum 2)

---

## EXECUTION MODES

| Mode | Condition | Behavior |
|------|-----------|----------|
| **parallel** | Different projects | All workers simultaneously |
| **serial** | Same project | Workers in phase order |
| **mixed** | Mix of projects | Parallel between groups |

---

## PROTOCOL

1. **Validate Inputs** - Parse paths, detect conflicts
2. **Initialize Swarm** - Create worker tracking
3. **Execute Workers** - Spawn parallel Task agents
4. **Monitor Progress** - Track completion
5. **Aggregate Results** - Final summary

---

## RULES

1. **NEVER mix same-project phases in parallel**
2. **Continue on worker failure**
3. **Aggregate errors at end**

---

## BEGIN EXECUTION

Parse `$ARGUMENTS` and begin swarm execution NOW.
