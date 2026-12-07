# tools/

## skill-evals.sh

Builds and checks the eval files of one skill, so an agent supplies a few inputs and never hand-writes the JSON. Needs `bash` and `jq`. Output is stable: same inputs, same bytes, and a repeated call adds nothing twice.

Files written in the skill folder (format as in `skills-authoring.md` § Evaluation):
- `evals/evals.json`: `{skill_name, evals:[{id, prompt, expected_output, files, assertions}]}`.
- `evals/trigger.json`: `[{query, should_trigger}]`, for testing the description.

```bash
tools/skill-evals.sh scaffold SKILL_DIR [--trigger Q]... [--no-trigger Q]...
tools/skill-evals.sh add      SKILL_DIR --prompt P --expect E [--assert A]...
tools/skill-evals.sh check    SKILL_DIR
```

- `scaffold` turns each `<example>` block of `SKILL.md` into one eval (its `Input:` line is the prompt, the other lines are the assertions) and one should-trigger query. `--trigger` and `--no-trigger` add queries. Give at least one `--no-trigger` near miss.
- `add` appends one eval you describe: the prompt, the expected result, and optional assertions (default: the expected result).
- `check` exits non-zero unless: JSON is valid, `skill_name` matches `SKILL.md`, at least 3 evals, unique ids, no empty field, no `TODO`, and both trigger polarities exist.

Typical run: `scaffold` with two or three `--no-trigger` queries, `add` for each rule no example covers, then `check`. Running the evals (with and without the skill) is the job of the harness, not this script.
