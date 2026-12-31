# Decision Trace v0.2

**How did a suggestion become part of the plan?** Decision Trace reconstructs the history behind questions like this from conversations, notes, experiments, and other records you provide.

A summary might say "we tried caching and added workers." A trace identifies who proposed each change, what the user authorized, when work was first reported, and whether both choices relied on the same benchmark. Researchers, engineers, analysts, and project leads can use it to revisit a long collaboration, check the origin of an assumption, or compare work across milestones.

The skill is an observer. An early objective can be replaced, suspended, or kept alongside a new one. If you ask whether the project went off track, the report compares objectives and work across periods. You decide what those differences mean.

## Try it without installing

Give an agent [SKILL.md](SKILL.md) and the relevant history. Ask it to follow the file and use one of the prompts below. For a quick trial, paste just the synthetic source history and sample invocation from a [worked example](examples/software-engineering.md). Keep the expected report separate for comparison.

## Install

Run [install.sh](install.sh) from this checkout using a POSIX shell on macOS, Linux, or WSL. Choose an existing project directory. Without a scope flag, the installer targets the current working directory.

```sh
./install.sh codex --project "/path/to/project"
```

Replace `codex` with another target below, or use its dedicated script. Each command copies only `decision-trace/SKILL.md` under the listed skills directory. The installer works offline and does not require the harness to be installed.

| Harness and documentation | Dedicated script | Project directory | User directory (`--global`) |
| --- | --- | --- | --- |
| [Codex](https://developers.openai.com/codex/skills/) | `./scripts/install-codex.sh` | `.agents/skills` | `~/.agents/skills` |
| [Claude Code](https://code.claude.com/docs/en/skills) | `./scripts/install-claude-code.sh` | `.claude/skills` | `~/.claude/skills` |
| [OpenCode](https://opencode.ai/docs/skills/) | `./scripts/install-opencode.sh` | `.opencode/skills` | `~/.config/opencode/skills` |
| [Gemini CLI](https://geminicli.com/docs/cli/skills/) | `./scripts/install-gemini.sh` | `.gemini/skills` | `~/.gemini/skills` |
| [GitHub Copilot](https://docs.github.com/en/copilot/concepts/customizations/agent-skills) | `./scripts/install-copilot.sh` | `.github/skills` | `~/.copilot/skills` |

The shared installer accepts `codex`, `claude-code` (or `claude`), `opencode`, `gemini`, `copilot`, and `all`. For **all five**, it writes two copies. Codex, OpenCode, Gemini CLI, and Copilot can read `.agents/skills`. Claude Code uses `.claude/skills`. Other harnesses that read those locations may discover the skill too. Use the same installation method for updates to avoid leaving older copies in other locations.

```sh
# Preview both shared destinations, then install for one project.
./install.sh all --project "/path/to/project" --dry-run
./install.sh all --project "/path/to/project"

# Alternatively, install for your user across projects.
./scripts/install-claude-code.sh --global
./install.sh opencode --global
```

The user-level installer honors `CLAUDE_CONFIG_DIR` for Claude Code and `XDG_CONFIG_HOME` for OpenCode. Identical files are left alone. If a copy differs, review it and rerun with `--force` to replace it. The installer refuses to overwrite a symlinked skill. Run `./install.sh --help` for the options.

Open a fresh session in the target project. Use `$decision-trace` in Codex or `/decision-trace` in Claude Code. In other harnesses, ask the agent to use the `decision-trace` skill by name. Project discovery may depend on workspace trust. Check with `opencode debug skill` or `gemini skills list` where available.

To check the installers locally, run [`./evals/test-install.sh`](evals/test-install.sh). It uses temporary project and home directories.

## Choose a review

| Mode | Example prompt |
| --- | --- |
| Full trajectory review | "$decision-trace Reconstruct this project's objectives and major decisions from the attached notes. Show where the user and agent disagreed." |
| Targeted origin trace | "$decision-trace When did we decide to migrate the formatter, if at all? Trace the evidence behind that proposal." |
| Incremental review | "$decision-trace What changed after the pilot review? Separate new findings from earlier evidence cited again." |

Supply any relevant source files or excerpts the agent cannot already see. For an incremental review, identify the cutoff and include the earlier report or original records if available. The skill writes Markdown in your preferred language.

A full review covers sources, objectives, decisions, viewpoints, dependencies, human-agent exchanges, evidence, alternatives, and open questions. Narrower reviews focus on the requested history. Turn references point back to source entries. G, D, and E identify goals, decisions, and evidence within a report.

## Follow an exchange across rounds

Ask about feedback within any of the three modes. For example, "When the audit came back, what had changed since we postponed it? Which results were new, and what did I actually approve?"

The trace follows the same issue through proposals, replies and subsequent work. A user might select an agent-written test option, challenge a premise using existing records, then request a new measurement. The report identifies the scope of each choice and the source of each finding. It can also show where a link is missing. Repeated collaboration alone says nothing about whether a claim relies on itself for support.

The [v0.2 research report](research/feedback-structure.md) explains why this fits the existing modes and where the comparison found little difference from v0.1.

## Synthetic example outputs

- [Trading research - full review](examples/trading-research.md) - The agent proposed a significance screen at T05. The user asked about net returns at T06 and prioritized validation at T08. Adoption of the screen is unconfirmed.
- [Software engineering - origin trace](examples/software-engineering.md) - The cache and worker trials both cited B7. The user cited a separate profile and production trace for the renderer pool at T09.
- [Research project - incremental review](examples/research-project.md) - After milestone M, the user replaced the reading-speed question at T06. The agent proposed a new protocol at T07 and the user adopted it at T08.
- [Inventory review - returning to a postponed option](examples/inventory-review.md) - A ledger check changes the interpretation of missing scans. A physical audit returns and later becomes a training goal alongside the original objective.
- [Translation window - incomplete history](examples/translation-window.md) - The user authorized a replay. A later handoff describes live approval, and the available turns leave that approval unverified.

Each example includes a source history, prompt, expected report, and key relationships to check.

## Limits

Reconstruction depends on the quality and availability of the records and the agent's context window. Missing turns can hide an earlier objective or decision. Summaries can omit disagreement. A reported action may have happened before the report, and repeated accounts may share one source. Check important claims against the cited material.

The skill does not verify the underlying claims, recover private reasoning, monitor sessions, or maintain a history between runs. An agent can still misattribute a statement or infer a link the record does not establish.

## Manual evaluation

Choose one of the [18 original cases](evals/test-cases.md) or the [eight feedback cases](evals/feedback-cases.md). In a fresh session, provide the skill, quoted prompt, and input history alone. Compare the response with the withheld observations and source relationships using the [review criteria](evals/evaluation-criteria.md). Record failures and reruns separately. This evaluates the reconstruction, leaving the merits of the decisions to the reader.

After the [v0.2 comparison](evals/feedback-samples.md) at `c1a46e7`, the skill and [Inventory Review](examples/inventory-review.md) reference answer were revised to preserve who authorized what, what happened and what a source merely claimed. For an independent Claude check, supply only the revised skill and the example up to "Expected trace report". Save the answer before checking relationship 7. The original failure remains recorded.
