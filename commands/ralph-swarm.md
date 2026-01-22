---
description: Execute multiple Ralph loops in parallel across different task files or phases
argument-hint: <task-file-1> <task-file-2> [task-file-3...]
---

# Ralph Swarm - Parallel Task Execution

Execute multiple Ralph loops in parallel.

## Usage

```
/ralph-swarm <task-file-1> <task-file-2> [task-file-3] ...
```

## Arguments

- `$ARGUMENTS` - Space-separated paths to task files (minimum 2)

---

## EXECUTION PROTOCOL

### Phase 0: Validate Inputs

1. Parse `$ARGUMENTS` into list of task file paths
2. Validate each file exists
3. Ensure minimum 2 files provided
4. Check for conflicts

**Conflict Detection:**
- Same project, different phases → Execute SERIALLY
- Different projects → Execute in PARALLEL
- Same project, same phase → ERROR

### Phase 1: Initialize Swarm

Create `.claude/ralph-swarm.local.md`:

```yaml
---
active: true
swarm_id: [UUID]
started_at: [ISO timestamp]
workers:
  - id: worker-1
    task_file: [path]
    status: pending
  - id: worker-2
    task_file: [path]
    status: pending
execution_mode: parallel|serial|mixed
---
```

### Phase 2: Send Start Notification

```bash
curl -s -X POST http://localhost:8100/api/v1/notifications/send \
  -H "Content-Type: application/json" \
  -d '{"title": "Ralph Swarm Started", "message": "Workers: [COUNT], Mode: [parallel|serial]", "priority": "normal", "channel": "discord"}'
```

### Phase 3: Execute Workers

**For PARALLEL execution:**
Use the Task tool to spawn multiple agents:

```
For each worker in parallel:
  1. Spawn Task agent with prompt: "Execute /ralph [task-file]"
  2. Set run_in_background: true
  3. Track worker status
```

**For SERIAL execution:**
Execute each `/ralph` call sequentially.

**For MIXED execution:**
Group by project, execute groups in parallel, phases within groups serially.

### Phase 4: Monitor Progress

- Update status on worker completion
- Send Discord notifications
- Track overall progress

### Phase 5: Aggregate Results

When all workers complete:
1. Collect completion status
2. Aggregate errors/warnings
3. Calculate total tasks completed

### Phase 6: Final Report

```bash
curl -s -X POST http://localhost:8100/api/v1/notifications/send \
  -H "Content-Type: application/json" \
  -d '{"title": "Ralph Swarm Complete", "message": "Workers: [COUNT] complete, Tasks: [TOTAL], Errors: [COUNT]", "priority": "normal", "channel": "discord"}'
```

Output summary:

```markdown
## Ralph Swarm Complete

| Worker | Task File | Status | Tasks | Duration |
|--------|-----------|--------|-------|----------|
| worker-1 | project-a/phase1.md | COMPLETE | 10 | 5m |
| worker-2 | project-b/phase1.md | COMPLETE | 8 | 4m |

### Summary
- Total Workers: 2
- Total Tasks: 18
- Errors: 0
```

---

## EXECUTION MODES

| Mode | Condition | Behavior |
|------|-----------|----------|
| **parallel** | All different projects | All workers simultaneously |
| **serial** | All same project | Workers in phase order |
| **mixed** | Mix of projects | Parallel between groups |

---

## RULES

1. **NEVER mix same-project phases in parallel** - Dependencies break
2. **ALWAYS validate files exist first**
3. **ALWAYS track state**
4. **Continue on worker failure** - Other workers should complete

---

## BEGIN EXECUTION

Parse `$ARGUMENTS` and begin swarm execution NOW.
