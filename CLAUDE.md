# Site rules

Personal site of Ahmed Al Omairi: mostly a personal tech blog, plus a Builds section for things he makes with AI. Built with Jekyll, hosted on GitHub Pages.

## Content
- Ahmed is a technical sales / pre-sales professional who builds with AI tools. Not a software developer or DevOps engineer.
- Never add employer, client or ministry names, tender or RFP numbers, prices, partner terms, or text from proposals.
- Only use facts Ahmed has given. Anything not written yet shows "Coming soon".
- Voice: tech blogger / tech journalist. First person, conversational, a strong opening line, concrete examples. Honest about level ("learning in public"). No hype or buzzwords. CV and certificate facts stay exact.

## Colours
Set in `assets/css/site.css` (`:root`). Text must pass WCAG AA.
- Page background: #FFFFFF (pure white, not off-white).
- Text and headings: #092328.
- Primary buttons: #12544F with white text. Links: #12544F.
- Accent #2A835F: status tags, hover states, small highlights. Only on white backgrounds.
- #8BBB92: light tints for cards and tags, always with #092328 text on it. Never use it as text on a light background.
- Footer and any dark band: #092328 background, white text, #8BBB92 as the accent.

## How to work
- Work on a branch. Ahmed merges into main himself.
- Show changes before committing. Run `bash scripts/check.sh` before every commit.
- Ahmed is new to git: give exact commands, one step at a time, and say what each does.

## Skills
- Design: use design-taste-frontend for visual or layout changes. Do not also use frontend-design. If the skill disagrees with the Colours section, the Colours section wins.
- When the prompt is a clear spec, skip brainstorming and planning skills.
- Run /ponytail:ponytail-review only when a batch changes layouts, CSS, JavaScript or config. Skip it for text-only batches. Fix once; do not loop.