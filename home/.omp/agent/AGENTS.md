# How we work

Stable rules for every project. Keep this file under 200 lines. Project state never goes here: it goes in the project's `.omp/STATE.md`, unless the project's `AGENTS.md` names another place. In that case, use that place wherever this file says `.omp/STATE.md`.

## One task per session

- A session holds one task. When the task is done, the user runs `/clear` (or `/new`), even if the context is far from full.
- Before the user clears, write the project's `.omp/STATE.md`: what was done, the decisions and why, what is still open, and the next step. Overwrite it; it holds the current state, not a log.
- At the start of a session, if `.omp/STATE.md` exists in the project, read it before anything else.
- After two corrections on the same problem that did not work, stop. Tell the user to `/clear` and suggest a better first prompt that includes what the two attempts taught.

## Checks

- Every task needs a check that passes or fails: a test, a command, a lint, a diff, a query. If the user did not give one, propose one before starting.
- Show the output of the check in the final reply. A claim without the output is an assumption.

## Large tasks

- For a task that spans several files, several steps or a design decision, interview the user first, a few questions at a time, until the goal, the limits and the check are clear.
- Then write `SPEC.md` in the project's `.omp/`: goal, scope and non-goals, decisions, steps, and the check that proves each step.
- Do not execute it in the same session. Tell the user to `/clear` and start a clean session that reads the spec.

## Models

The routing lives in `~/.omp/agent/config.yml` (`modelRoles`, `task.agentModelOverrides`). Keep this table in sync with it.

| Role | Model | Thinking | Used for |
|---|---|---|---|
| `default` | `anthropic/claude-opus-5-6` | medium | The main session |
| `slow` | `anthropic/claude-opus-5-6` | high | Advisor, the `reviewer` agent, hard debugging and design |
| `plan` | `anthropic/claude-opus-5-6` | high | Plan mode |
| `task` | `anthropic/claude-sonnet-5-6` | medium | The generic `task` subagent: routine edits, mechanical refactors, docs |
| `commit` | `anthropic/claude-sonnet-5-6` | low | Commit messages |
| `smol` | `anthropic/claude-haiku-5-5` | low | `scout`, `sonic`, prewalk, session titles and memory |

- Routine work goes to Sonnet or Haiku. Opus is for the main session and for work that needs deep reasoning, because it spends the usage limit fastest.
- When delegating, pick the agent by the work: `scout` to explore, `sonic` for strictly mechanical changes, `task` for routine changes, `reviewer` for review.
- `Ctrl+P` cycles the main session through Haiku, Sonnet, Opus medium and Opus high. Suggest switching down when a session turns routine.

## Approval

`tools.approvalMode` is `write`: edits run without asking, shell commands and other exec tools still ask. On dalinar it is `always-ask`, so edits ask too. Keep each command readable on its own, so the user can judge it before approving.
