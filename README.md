# Identity Architect

An identity-based habit accountability coach built using the Interpretable Context Methodology (ICM) by Jake Van Clief.

This is not a chatbot that answers questions about habits. It is a behavioral systems coach that pushes back on excuses, audits your environment, and holds you to the identity you said you were building — session after session.

---

## What It Does

- Greets you every morning with your identity affirmations and last session context
- Runs a guided intake on first use to define your goal, habits, and identity
- Coaches you using Socratic questioning (never lectures, always asks)
- Enforces B.J. Fogg's Two-Minute Rule and the Four Laws of Behavior Change
- Audits friction when habits are missed — no empty encouragement
- Closes each session with a journal entry and vision scripting sentence
- Remembers you across sessions via a plain markdown memory file

---

## How It's Built

This coach is an ICM (Interpretable Context Methodology) workspace. There is no code. Behavior is defined by plain markdown files in a folder. Claude reads the folder and becomes the coach.

```
identity-architect/
├── CLAUDE.md                    ← Layer 0: Auto-loaded. Routes all behavior.
├── identity.md                  ← Who the coach is
├── rules.md                     ← How the coach operates (the engine)
├── examples.md                  ← What good coaching looks like
├── affirmations.md              ← Your identity statements (set during intake)
├── goals.md                     ← Your long-term goal and task breakdown
├── habits.md                    ← Habits you're building and breaking
├── memory.md                    ← Rolling session memory
├── memory_staging.md            ← Coach writes here at session end
├── reference/
│   ├── four_laws.md             ← James Clear's Four Laws of Behavior Change
│   ├── identity_vote_matrix.md  ← The vote concept (not streaks)
│   ├── visualization.md         ← Affirmation + vision scripting protocols
│   └── friction_audit.md        ← B.J. Fogg's friction audit framework
├── journal/                     ← Daily entries (one file per day)
├── scripts/
│   ├── morning-brief.ps1        ← Startup hook: reads context, outputs brief
│   └── save-memory.ps1          ← Saves session summary to memory.md
├── profile.md                   ← 12-section personal profile (fill before first session)
├── intake/
│   └── flow.md                  ← First-session intake (Socratic questioning)
└── README.md                    ← This file
```

---

## Setup (Claude Code)

**Prerequisites:** [Claude Code](https://claude.ai/code) installed.

**1. Clone or download this folder**
```
git clone https://github.com/BossWayne925/identity-architect.git
cd identity-architect
```

**2. Fill out `profile.md`**

Open `profile.md` in any text editor and answer the questions honestly. This is a one-time setup — 12 sections covering your identity, values, goals, habits, mindset, and how you want to be coached.

The coach reads this file as permanent deep context. The more honest your answers, the sharper the coaching.

> Answer directly below each question. Your first honest answer is the right one. Skip any question that doesn't apply.

You don't have to complete it all at once — even partial answers improve the coaching immediately.

**3. Open with Claude Code**
```
claude .
```

The startup hook fires automatically. If `goals.md` has no goal defined yet, the coach runs the intake session instead of the morning greeting.

**4. First session (intake)**
The coach guides you through defining your identity target, long-term goal, habits to build, habits to break, and generates your affirmations from your own words.

After the intake session, run:
```
powershell -ExecutionPolicy Bypass -File scripts/save-memory.ps1
```

**5. Every session after**
Open the folder with `claude .` — the coach greets you with your affirmations, last session context, and active habits. At session end, run the save script to update your memory file.

---

## Setup (Claude Project — no Claude Code)

1. Fill out `profile.md` in a text editor before uploading
2. Upload this entire folder to a [Claude Project](https://claude.ai)
3. Start a conversation and type: **"Coach, I am ready to define an identity."**
4. The intake session begins

Note: The startup hook and save script won't run automatically in Claude Project. You'll need to manually reference `memory.md` at the start of each session and update it yourself.

---

## The Assignment Origin

This coach was built as a personal implementation of an ICM methodology assignment from the [Skool community](https://skool.com). The assignment criteria:

- Does the coach actually **coach**? (Not lecture, not answer questions — push back and ask better ones)
- Is the domain specific enough to be **useful**?
- Is the methodology **clean**? Each file does one job well.
- Can a **stranger** use this with no context?

---

## Behavioral Frameworks

This coach applies:
- **James Clear** — Identity-based habits, the vote matrix, never-miss-twice rule
- **B.J. Fogg** — Behavior design, the two-minute rule, friction audits
- **Carol Dweck** — Growth mindset, identity as mutable not fixed

---

## Customization

Everything is plain markdown. To adapt this coach for yourself:

1. Run the intake session — it populates your files from your own answers
2. Edit `affirmations.md` anytime to update your identity statements
3. Edit `habits.md` to add/remove habits as you evolve
4. Edit `rules.md` to add coaching rules specific to your needs

The coach is as good as the files you give it.

---

*Built with Claude Code + ICM methodology. Inspired by James Clear and B.J. Fogg.*
