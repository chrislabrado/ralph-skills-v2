---
description: Transform feature request into project structure using recursive LLM patterns for higher quality decomposition
argument-hint: <feature-request.md> [--quality=standard|high|strict]
---

# Ralph Plan - Recursive Feature Decomposition

Transform a feature request into a project structure using the **ReflectionWithSubcallPattern** for superior task decomposition quality.

## Usage

```
/ralph-plan <feature-request.md>
/ralph-plan <feature-request.md> --quality=high
/ralph-plan <feature-request.md> --quality=strict
```

## Arguments

- `$ARGUMENTS` - Path to feature request markdown file (required)
- `--quality` - Quality level (default: standard)
  - `standard` - 1 iteration, basic validation
  - `high` - Up to 3 iterations, score threshold 0.8
  - `strict` - Up to 5 iterations, score threshold 0.9

---

## EXECUTION PROTOCOL

### STAGE 1: READ AND ANALYZE FEATURE REQUEST

#### Step 1.1: Load Feature Request

Read the file at `$ARGUMENTS` and extract:

```
EXTRACT FROM DOCUMENT:
- Project Name: (infer from title/filename, use PascalCase_v1 format)
- Description: (1-2 sentence summary)
- Core Requirements: (numbered list of must-haves)
- Technical Domain: (Rust agent, Console UI, API, Database, etc.)
- Success Criteria: (how do we know it's done?)
- Design Decisions: (any decisions already made)
- Constraints: (technology, time, dependencies)
```

#### Step 1.2: Assess Input Complexity

Evaluate input size and complexity:

| Input Characteristic | Action |
|---------------------|--------|
| < 500 words, single feature | Standard decomposition |
| 500-2000 words, multiple features | Apply compression, then decompose |
| > 2000 words, complex system | Chunk into sub-features, decompose each |

#### Step 1.3: Determine Project Type

| If Document Contains | Project Type | Phase Template |
|---------------------|--------------|----------------|
| "agent", "rust/vega-core/src/agents" | `agent` | Agent Development |
| "console", "dashboard", "page.tsx" | `ui` | Console UI |
| "API", "endpoint", "routes" | `api` | API Development |
| "knowledge graph", "entity", "cypher" | `knowledge` | Knowledge Graph |
| "integration", "external service" | `integration` | Integration |
| Mixed/unclear | `hybrid` | General Development |

#### Step 1.4: Determine Quality Level

Parse `--quality` flag or default to `standard`:

| Quality Level | Max Iterations | Score Threshold |
|---------------|----------------|-----------------|
| `standard` | 1 | 0.7 |
| `high` | 3 | 0.8 |
| `strict` | 5 | 0.9 |

---

### STAGE 2: INITIAL PHASE BREAKDOWN

Generate initial phase breakdown based on project type.

**Agent Development Template:**
```
Phase 1: Foundation and Scaffolding
Phase 2: Core Logic
Phase 3: Integration
Phase 4: Testing and Polish
```

**Console UI Template:**
```
Phase 1: Component Design
Phase 2: Core Implementation
Phase 3: Features and Polish
Phase 4: Testing and Documentation
```

**API Development Template:**
```
Phase 1: Schema and Routes
Phase 2: Implementation
Phase 3: Integration and Testing
```

For each phase, generate 6-12 tasks following:
```
P{phase}-{number}: {Action Verb} {Component}
Effort: {S|M|L|XL}
Priority: {CRITICAL|HIGH|MEDIUM|LOW}
Depends On: {P{X}-{Y} or "None"}
Acceptance Criteria: {Testable condition}
```

---

### STAGE 3: RECURSIVE QUALITY EVALUATION

**For quality levels `high` and `strict`:**

#### Step 3.1: Spawn Evaluator Agent

Use the Task tool to spawn a separate evaluator:

```
You are a PROJECT PLANNING EVALUATOR. You did NOT create this plan.
Your job is to critique it objectively.

EVALUATION CRITERIA:
1. COMPLETENESS: Are all requirements covered?
2. SCOPE: Is each task appropriately sized?
3. DEPENDENCIES: Are dependencies correctly identified?
4. GAPS: Are there missing tasks or phases?
5. REDUNDANCY: Are there duplicate tasks?
6. TESTABILITY: Does each task have clear acceptance criteria?

OUTPUT FORMAT (JSON):
{
  "score": 0.0-1.0,
  "issues": [...],
  "suggestions": [...],
  "verdict": "pass|needs_refinement|reject"
}
```

#### Step 3.2: Refinement Loop

```
WHILE iteration <= max_iterations AND score < threshold:
    1. Analyze evaluator feedback
    2. Refine plan (add/modify/remove tasks)
    3. Re-evaluate with fresh evaluator
    4. Increment iteration
END WHILE
```

---

### STAGE 4: CREATE PROJECT FOLDER

#### Step 4.1: Create Directory Structure

```
.vega/projects/{ProjectName}/
├── PROJECT_STATUS.md
├── PROJECT_PLAN.md
├── FEATURE_REQUEST.md
├── CLAUDE_INSTRUCTIONS.md
├── RALPH_LOOP_PROMPT.md
└── phases/
    └── phase_{NN}_{name}/
        ├── PHASE.md
        └── PHASE_STATUS.md
```

#### Step 4.2: Generate PROJECT_STATUS.md

```markdown
# PROJECT_STATUS.md - {ProjectName}

**Project:** {ProjectName}
**Created:** {TODAY}
**Status:** NOT_STARTED
**Decomposition:** ralph-plan ({quality_level}, {iterations} iterations, score {final_score})

## Overall Progress

| Field | Value |
|-------|-------|
| Status | NOT_STARTED |
| Progress | 0% |
| Current Phase | - |
| Phases Complete | 0/{total_phases} |
| Total Tasks | {total_tasks} |

## Phase Status

| Phase | Name | Status | Progress | Tasks |
|-------|------|--------|----------|-------|
{for each phase}
| {N} | {name} | NOT_STARTED | 0% | {task_count} |
{end for}
```

---

### STAGE 5: GENERATE PHASE FILES

For EACH phase, create:
- `PHASE.md` with tasks and acceptance criteria
- `PHASE_STATUS.md` for tracking

---

### STAGE 6: GENERATE CLAUDE INSTRUCTIONS

Create `CLAUDE_INSTRUCTIONS.md` with:
- Project context
- Technical decisions
- Code patterns to follow
- Testing requirements

---

### STAGE 7: VALIDATION AND OUTPUT

#### Step 7.1: Validate Structure

Verify all required files exist.

#### Step 7.2: Send Notification

```bash
curl -s -X POST http://localhost:8100/api/v1/notifications/send \
  -H "Content-Type: application/json" \
  -d '{"title": "Ralph Plan Complete: {ProjectName}", "message": "{N} phases, {T} tasks. Quality: {score}. Ready for /ralph-project", "priority": "normal", "channel": "discord"}'
```

#### Step 7.3: Output Summary

```
## Project Created: {ProjectName}

**Location:** .vega/projects/{ProjectName}/
**Quality Score:** {final_score} ({iterations} iterations)

### Next Steps
1. Review CLAUDE_INSTRUCTIONS.md
2. Execute with: `/ralph-project .vega/projects/{ProjectName}`
```

---

## RULES (NON-NEGOTIABLE)

1. **Always create all files** - No partial scaffolding
2. **Follow naming conventions** - PascalCase_v1 for project, lowercase_underscore for phases
3. **Include acceptance criteria** - Every task must have testable criteria
4. **Maintain ralph-project compatibility** - Structure must work with `/ralph-project`
5. **Send notifications** - Notify on completion
6. **Copy original feature request** - Preserve source document

---

## BEGIN EXECUTION

Read `$ARGUMENTS` and begin project scaffolding NOW.
