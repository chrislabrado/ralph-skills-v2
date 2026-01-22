# Ralph Skills for Claude Code

A suite of autonomous project execution skills for Claude Code, enabling multi-phase project management, parallel task execution, and distinguished architect reviews.

## Skills Included

| Skill | Description | Usage |
|-------|-------------|-------|
| `ralph` | Execute single task file with auto-context loading | `/ralph <task-file>` |
| `ralph-plan` | Transform feature request into project with quality evaluation | `/ralph-plan <feature.md>` |
| `ralph-project` | Execute ALL phases of a project autonomously | `/ralph-project <project-path>` |
| `ralph-refactor` | Distinguished Architect review and remediation | `/ralph-refactor <project-path>` |
| `ralph-swarm` | Parallel execution of multiple task files | `/ralph-swarm <file1> <file2>` |
| `ralph-context` | Activate Distinguished Architect persona | `/ralph-context` |
| `ralph-wiggum` | Ralph Wiggum character persona (fun mode) | `/ralph-wiggum` |

## Quick Install

### Option 1: Clone and Copy

```bash
# Clone the repo
git clone https://github.com/YOUR_USERNAME/ralph-skills.git

# Copy to your project
cp -r ralph-skills/commands/* YOUR_PROJECT/.claude/commands/
cp -r ralph-skills/external-skills/* YOUR_PROJECT/.claude/external-skills/
cp ralph-skills/skills.json YOUR_PROJECT/.claude/skills.json
```

### Option 2: Manual Download

1. Download the repository as ZIP
2. Extract to a temporary location
3. Copy contents to your project's `.claude/` directory

## Installation Structure

After installation, your project should have:

```
YOUR_PROJECT/
└── .claude/
    ├── commands/
    │   ├── ralph.md
    │   ├── ralph-plan.md
    │   ├── ralph-project.md
    │   ├── ralph-refactor.md
    │   ├── ralph-swarm.md
    │   └── ralph-context.md
    ├── external-skills/
    │   └── vega/
    │       ├── ralph-project.md
    │       ├── ralph-refactor.md
    │       ├── ralph-swarm.md
    │       ├── ralph-context.md
    │       └── ralph-wiggum.md
    └── skills.json
```

## Post-Installation

1. **Restart Claude Code** to load the new skills
2. **Verify installation:**
   ```
   /ralph --help
   /skill list
   ```

## Configuration

### Notification Endpoint

Skills send notifications to Discord via this endpoint:
```
http://localhost:8100/api/v1/notifications/send
```

To use a different endpoint, find and replace this URL in all skill files.

### Project Location

Default project scaffolding location: `.vega/projects/`

To change, modify the relevant paths in `ralph.md` and `ralph-plan.md`.

## Skill Details

### /ralph - Single Task Execution

Executes a task file with automatic context loading:
- Loads CLAUDE.md, ROADMAP.md, ARCHITECTURE.md
- Auto-detects project and phase from file path
- Loads previous phase files for context
- Sends Discord notifications on task start/complete
- Updates status files automatically

```bash
/ralph projects/MyProject/phase2/phase2.md
```

### /ralph-plan - Feature to Project

Transforms a feature request into a fully scaffolded project:
- Uses ReflectionWithSubcallPattern for quality assurance
- Spawns evaluator agent to critique decomposition
- Supports quality levels: standard, high, strict
- Generates all project files and phase structure

```bash
/ralph-plan FEATURE_REQUEST.md --quality=high
```

### /ralph-project - Multi-Phase Execution

Executes ALL phases of a project autonomously:
- Chains phases without stopping
- Never asks for confirmation
- Updates status files after each task/phase
- Handles errors and continues

```bash
/ralph-project .vega/projects/MyProject
```

### /ralph-refactor - Architect Review

Reviews and improves a scaffolded project:
- Evaluates structure, architecture, efficiency
- Security review (surface or OWASP-deep)
- Autonomously applies all improvements
- Generates detailed changelog

```bash
/ralph-refactor .vega/projects/MyProject security=2
```

### /ralph-swarm - Parallel Execution

Executes multiple task files in parallel:
- Detects conflicts (same project = serial)
- Different projects run in parallel
- Aggregates results at completion

```bash
/ralph-swarm project-a/phase1.md project-b/phase1.md
```

### /ralph-context - Architect Persona

Activates Distinguished Architect mode with expertise in:
- Cyber Security, Enterprise Architecture
- Platform Engineering, DevOps
- Cloud Infrastructure, Network Engineering
- Software Development, Observability & SRE
- AI Development, Cognitive Security

```bash
/ralph-context
```

### /ralph-wiggum - Fun Mode

Activates Ralph Wiggum character from The Simpsons:
- Childlike, absurd responses
- Classic Ralph-isms
- Non-sequitur humor

```bash
/ralph-wiggum
```

## Project Structure Expected

Ralph skills expect projects to follow this structure:

```
.vega/projects/ProjectName/
├── PROJECT_STATUS.md      # Overall status tracking
├── PROJECT_PLAN.md        # Full project plan
├── FEATURE_REQUEST.md     # Original feature request
├── CLAUDE_INSTRUCTIONS.md # Instructions for Claude
├── RALPH_LOOP_PROMPT.md   # Ralph execution prompt
└── phases/
    ├── phase_01_foundation/
    │   ├── PHASE.md       # Phase tasks
    │   └── PHASE_STATUS.md
    ├── phase_02_core/
    │   ├── PHASE.md
    │   └── PHASE_STATUS.md
    └── ...
```

## Task Format

Tasks in PHASE.md should follow:

```markdown
### P1-01: Create module structure
**Effort:** M
**Priority:** HIGH
**Depends On:** None
**Acceptance Criteria:**
- [ ] Module directory exists
- [ ] Basic types defined
- [ ] Compiles without errors
```

## License

MIT License - Use freely in your projects.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Submit a pull request

## Author

Created for autonomous Claude Code project execution.
