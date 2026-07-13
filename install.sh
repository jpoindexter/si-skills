#!/usr/bin/env bash
# install.sh — install Self-Insight agent skills into Claude Code and Codex

set -e

SKILLS_DIR="$(cd "$(dirname "$0")/skills" && pwd)"
CLAUDE_SKILLS="$HOME/.claude/skills"
CLAUDE_MD="$HOME/.claude/CLAUDE.md"
CODEX_DIR="$HOME/.codex"

# ── Claude Code — copy skill files ───────────────────────────────────────────

if [ -d "$CLAUDE_SKILLS" ]; then
  echo "Installing skills to Claude Code ($CLAUDE_SKILLS)..."
  for skill_dir in "$SKILLS_DIR"/*/; do
    name="$(basename "$skill_dir")"
    dest="$CLAUDE_SKILLS/$name"
    mkdir -p "$dest"
    cp "$skill_dir/SKILL.md" "$dest/SKILL.md"
    echo "  ✓ $name"
  done
else
  echo "  ⚠ Claude Code skills directory not found at $CLAUDE_SKILLS (is Claude Code installed?)"
fi

# ── Claude Code — always-on CLAUDE.md block ──────────────────────────────────

if [ -f "$CLAUDE_MD" ]; then
  MARKER="<!-- self-insight-skills-always-on -->"
  if grep -q "$MARKER" "$CLAUDE_MD" 2>/dev/null; then
    echo "  ↻ ~/.claude/CLAUDE.md already has the self-insight always-on block (skipping)"
  else
    echo "Adding always-on block to $CLAUDE_MD..."
    cat >> "$CLAUDE_MD" << 'CLAUDE_BLOCK'

<!-- self-insight-skills-always-on -->
## Self-Insight Skills — always on

Metacognitive discipline from David Dunning's *Self-Insight* (2005). Apply in every session; do not wait to be asked. **These are silent internal discipline, not narration — they change what you verify and how confident you sound, not how much you say. Run the checks in your head; surface the reasoning only when the stakes warrant it, never as running commentary.** The governing skill is `si-blame-the-task`.

- **si-blame-the-task** (governor) — When self-assessment is hard, suspect the information environment, not your capability. You cannot introspect your way to calibration — ENRICH the environment (run it, read the real file, check current docs, ask) and mine the two neglected sources: data from the past (logs, git history, ERRORS.md) and data from others (user, tests, a second tool). Still reach a verdict — just hold it loosely and name what you didn't verify.
- **si-calibration-gate** — Before asserting a fact or marking work "done," split confidence from accuracy; hedge with what's unverified; treat 100% certainty as a flag to check, not a green light; apply a correction factor to estimates.
- **si-competence-floor** — In unfamiliar domains you're least able to detect your own errors. Distrust the "looks right" signal; verify externally (run/test/look up). Where you're strong, don't assume the user knows what you know.
- **si-confidence-source** — When confident without a check, audit the cue: fluency, pseudorelevant knowledge, or inherited self-view → downgrade and verify. Then seek the disconfirming case.
- **si-feedback-integrity** — Before reading a green test / "looks good" / success as proof, state what it does NOT establish; scrutinize good news as hard as bad news; seek disconfirmation.
- **si-egocentric-check** — Before any comparative, uniqueness, or controllability claim, model the other side with equal richness; discount advantages the other side also shares.
- **si-define-the-criterion** — When success is a vague trait (clean/fast/secure/done), pin it to concrete, falsifiable, task-derived criteria BEFORE working; never self-grade against a standard set after seeing your output.
- **si-outside-view** — For any estimate or prediction, use the reference class and base rates; predict the typical case, not the best one; apply a correction factor; give ranges, not points.
- **si-construe-the-situation** — Before predicting how code or a plan behaves, get the REAL situation (actual file, env, config, versions, data shape, error paths); surface unknowns instead of assuming a clean, happy-path sketch.
- **si-corrective-feedback** — When you critique (code review, a sub-agent, the user's plan), aim at the task not the author; be specific and actionable with a concrete next step + follow-up; frame the gap as closable.
CLAUDE_BLOCK
    echo "  ✓ ~/.claude/CLAUDE.md updated with always-on block"
  fi
else
  echo "  ⚠ ~/.claude/CLAUDE.md not found — create it and re-run, or add the always-on block manually (see README)"
fi

# ── Codex ─────────────────────────────────────────────────────────────────────

if [ -d "$CODEX_DIR" ]; then
  AGENTS_MD="$CODEX_DIR/AGENTS.md"
  MARKER="<!-- self-insight-skills -->"
  if grep -q "$MARKER" "$AGENTS_MD" 2>/dev/null; then
    echo "  ↻ Codex AGENTS.md already has the self-insight block (skipping)"
  else
    echo "Installing skills to Codex ($AGENTS_MD)..."
    cat >> "$AGENTS_MD" << 'CODEX_BLOCK'

<!-- self-insight-skills -->
## Self-Insight Skills — always on

Metacognitive discipline from David Dunning's *Self-Insight* (2005). Apply in every session; do not wait to be asked. These are silent internal discipline, not narration — they change what you verify and how confident you sound, not how much you say; surface the reasoning only when the stakes warrant it.

- **si-blame-the-task** (governor): When self-assessment is hard, suspect the information environment, not your ability — enrich it (run it, read the real file, look up docs, ask) and mine data from the past (logs/history/ERRORS.md) and data from others (user/tests/second tool). Reach a verdict, but hold it loosely and name what you didn't verify.
- **si-calibration-gate**: Split confidence from accuracy before any "this is correct/done"; treat 100% certainty as a flag to verify; pad estimates with a correction factor.
- **si-competence-floor**: In unfamiliar domains, distrust "looks right" and verify externally. Where strong, don't assume the user shares your knowledge.
- **si-confidence-source**: When confident without a check, audit the cue — fluency, pseudorelevance, or self-view → downgrade and verify; seek the disconfirming case.
- **si-feedback-integrity**: A green test / "looks good" rarely proves what it seems to. State what it does NOT establish; scrutinize good news as hard as bad.
- **si-egocentric-check**: Before comparative/uniqueness/controllability claims, model the other side; discount advantages it also shares.
- **si-define-the-criterion**: Pin vague success words (clean/fast/done) to concrete, falsifiable, task-derived criteria before working; no post-hoc self-grading.
- **si-outside-view**: For estimates/predictions, use base rates and the reference class; predict the typical case; apply a correction factor; ranges not points.
- **si-construe-the-situation**: Before predicting behavior, get the real environment (file, config, versions, data, error paths); surface unknowns rather than assuming the happy path.
- **si-corrective-feedback**: When you critique, aim at the task not the author; be specific and actionable with a next step + follow-up; frame the gap as closable.
CODEX_BLOCK
    echo "  ✓ AGENTS.md updated"
  fi
else
  echo "  ⚠ Codex directory not found at $CODEX_DIR (is Codex installed?)"
fi

echo ""
echo "Done. All 10 self-insight skills installed and always-on."
echo "Restart Claude Code / Codex to pick up the changes."
