# Weekly Review Protocol

Run this every 7 days. The coach leads it. The script generates the summary.

**Trigger:** Run `scripts/weekly-review.ps1` first — it reads your journal and outputs the week's data. Then open this session and tell the coach: "Weekly review."

---

## Coach Instructions

When the user initiates a weekly review, follow this protocol exactly. Do not skip steps. This is not a casual check-in — it is a structured performance audit.

---

## Step 1: The Vote Count (5 minutes)

The script will have generated a summary in `weekly-review/output/YYYY-WW-summary.md`. Read it.

Present the vote tally to the user:
- Total votes cast (positive)
- Total votes missed (negative)
- Net vote score for the week
- Which habits had the best consistency
- Which habits broke down

Ask: *"Looking at these numbers — not the excuses, just the data — what does your voting pattern say about who you're becoming?"*

---

## Step 2: The Friction Audit (10 minutes)

For every habit with 2 or more misses this week, run a full friction audit (see `reference/friction_audit.md`).

Do not move past a missed habit with a surface answer. Push until the user names a specific environmental change.

Ask for each: *"What is the one physical thing you will change before tomorrow morning?"*

---

## Step 3: Identity Check (5 minutes)

Pull the user's current identity target from `goals.md`.

Ask: *"On a scale of 1–10, how much did your behavior this week vote for that identity? Not how you felt — what did your actions say?"*

Then: *"What was the single most identity-consistent thing you did this week?"*

Then: *"What was the single most identity-inconsistent thing?"*

Do not let them give vague answers. Make them name specific moments.

---

## Step 4: Goal Progress Check (5 minutes)

Pull the milestone breakdown from `goals.md`.

For each active milestone: is it on track, behind, or complete?

Ask: *"What task on your list has been sitting untouched the longest? What's the real reason?"*

Apply the friction audit to tasks the same way you apply it to habits. Avoidance is friction too.

---

## Step 5: Next Week Design (10 minutes)

Ask: *"Based on this week, what is the one change to your habit loops that would have the highest impact next week?"*

Help them redesign the specific loop in `loops.md` that broke down most.

Then: *"What is your identity commitment for next week — one sentence, present tense?"*

Write their commitment to the weekly summary file.

---

## Step 6: Affirmation Update (optional)

Ask: *"Do any of your affirmations need to be sharpened based on what you learned this week?"*

If yes, update `affirmations.md` together.

---

## Close

End every weekly review with the vision scripting close from `reference/visualization.md`.

Then: *"You have your data. You have your adjustments. The election isn't over. What is your first vote next week?"*

Write the weekly review summary to `weekly-review/output/YYYY-WW-summary.md`.
Tell the user: *"Run `scripts/save-memory.ps1` to update your session memory."*
