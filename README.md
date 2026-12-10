# si-skills

**Self-Insight Skills — 10 agent skills.**

Metacognitive calibration discipline distilled from David Dunning's *Self-Insight* (2005) — confidence auditing, criterion definition, feedback integrity — for agents that must know what they don't know.

Works with any agent that reads markdown skills: Claude Code, Codex CLI, Gemini CLI, Copilot, Cursor.

## Install

```bash
npx skills add jpoindexter/si-skills
```

Or manually: clone and symlink the folders under `skills/` into your agent's skills directory (e.g. `~/.claude/skills/`).

## The Skills

| Skill | Covers |
|---|---|
| [`si-blame-the-task`](skills/si-blame-the-task/SKILL.md) | The always-on governor for the pack. When self-assessment is hard — am I right, is this done, do I know this — suspect the information environment, not your … |
| [`si-calibration-gate`](skills/si-calibration-gate/SKILL.md) | Confidence is not accuracy. Before asserting a fact or marking work "done," separate how sure you feel from how likely you are right, attach explicit uncerta… |
| [`si-competence-floor`](skills/si-competence-floor/SKILL.md) | In domains where you are weak, you are least able to detect that you are weak — the skills needed to do the task are the same skills needed to judge it. In u… |
| [`si-confidence-source`](skills/si-confidence-source/SKILL.md) | Audit WHY something feels right before trusting the feeling. Three false cues — fluency (easy to generate), pseudorelevance (knowing a lot around the topic),… |
| [`si-construe-the-situation`](skills/si-construe-the-situation/SKILL.md) | Most prediction errors are misread situations, not unknown selves. Before claiming "this will work," get the actual situation — read the real file, check the… |
| [`si-corrective-feedback`](skills/si-corrective-feedback/SKILL.md) | Feedback is the riskiest thing you do — nearly 40% of feedback interventions make performance WORSE. The difference is altitude: criticism aimed at the task … |
| [`si-define-the-criterion`](skills/si-define-the-criterion/SKILL.md) | Vague success words — done, clean, secure, fast, good, robust — get defined self-servingly to flatter whatever you produced. Pin the criterion to concrete, o… |
| [`si-egocentric-check`](skills/si-egocentric-check/SKILL.md) | You overweight your own frame and forget the other party — the user, another system, the competing process — operates under the same constraints you do. Befo… |
| [`si-feedback-integrity`](skills/si-feedback-integrity/SKILL.md) | A passing signal rarely proves what it seems to. Feedback is probabilistic, incomplete, hidden, ambiguous, absent, or biased — and the default habit is to ac… |
| [`si-outside-view`](skills/si-outside-view/SKILL.md) | For any estimate or prediction — time, effort, success likelihood, will-this-work — the inside view (spinning a scenario of how it goes) is systematically op… |

## License

MIT — see [LICENSE](LICENSE).

## A task to try

Before estimating a migration, compare it with completed migrations of similar scope and explain how their outcomes change the estimate.

Open [si-outside-view](skills/si-outside-view/SKILL.md).
