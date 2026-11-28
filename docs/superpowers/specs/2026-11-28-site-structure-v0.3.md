# Site structure v0.3: spec (28 Nov 2026)

Structure borrowed from christitus.com (structure only, not the design). Design stays the v0.2 blueprint look in index-v2.html.

## What we take from christitus.com, and what we skip
- Take: a home page that puts content first (hero, featured, latest, topics, hub, call to action), a separate list page for each content type, topic pages with post counts, a "recommendations" page (ours: Tools I use), an RSS feed, a skip link, single column with no sidebar.
- Skip for now: forum, live streams, newsletter, YouTube, downloads store, privacy and terms pages (add a privacy page only when a form or analytics arrive), theme toggle.

## Spec

Restructure this site into a small multi-page site, using index-v2.html as the design source. Keep its look exactly (colours in :root, fonts, blueprint hero animation). Build one task at a time.

TECH
- Use Jekyll, the static site tool built into GitHub Pages, so I can write posts in Markdown. Only plugins GitHub Pages supports: jekyll-feed, jekyll-sitemap, jekyll-seo-tag. No other frameworks.
- One shared layout for header and footer, plus one include per card type (build card, post card), so I edit things in one place.
- Task 1 is local preview on my Windows PC: walk me through installing Ruby and Jekyll one step at a time and say what each step does. Work on a branch called v0.3, so nothing goes live until I merge.

NAVIGATION
Builds, Writing, Topics, Tools I use, About, Contact (links to /#contact). Keep the "AO" monogram linking home and the mobile menu.

HOME PAGE, in this order
1. Hero: keep the v0.2 hero and its animation as they are.
2. Featured builds: 3 large cards (Pre-Sales Claude Toolkit, MarkItDown web app, This website), then a link "All builds" to /builds/.
3. Latest writing: the 6 newest posts as cards (date, title, one-line summary, topic tags). If there are no posts yet, show one line: "First posts coming soon." Link "All writing" to /writing/.
4. Explore topics: topic chips with post counts, linking to /topics/#<topic>. Hide topics with 0 posts.
5. How a bid comes together: keep the 5-step section.
6. Hub: 4 cards linking to Builds, Writing, Tools I use, About.
7. Contact: the "Say hello" email block (a.omairi75@gmail.com).
8. Footer: links to Builds, Writing, Topics, Tools I use, About, Changelog, GitHub, RSS. Line: "Ahmed Al Omairi, Muscat. Built with Claude, hosted on GitHub Pages."

PAGES
- /about/: the About text, quick facts, Experience, Education and certifications from index-v2.html, unchanged.
- /builds/: every build card. Builds live as Markdown files in a _builds collection with front matter: title, type (Claude skill / AI tool / App / Experiment), status (Live / In progress / Idea), what_it_does, why, learned, link (optional), featured (true/false). Each build gets its own page at /builds/<slug>/ for a longer write-up.
- /writing/: all posts, newest first. Posts are Markdown in _posts with front matter: title, date, summary, topics (list), kind (Note or Article). Post URL: /writing/<slug>/.
- /topics/: one page with a section per topic (#claude-skills, #ai-tools, #pre-sales, #solution-architecture, #learning-in-public), each listing its posts and builds.
- /tools/: "Tools I use but didn't build". Each entry has the name, the author or maker with a link, and one line on how I use it. First entry: LLM Council skill. Leave others as dashed placeholders.
- /changelog/: move the changelog here; footer links to it.
- 404 page in the same style with a link home.

CONTENT RULES
- Copy all real text from index-v2.html. Do not write new claims.
- Anything dummy gets the .placeholder dashed outline.
- Never add employer, client, tender, partner or price details.
- Add one sample post marked as a placeholder (front matter published: false) so I can copy it for real posts.

ALSO FIX (from the web-design-guidelines review)
Skip link, theme-color meta (#1B3A8C), text-wrap: balance on h1/h2, transform-box/transform-origin on the hero sheet group, a hover state on the monogram, touch-action: manipulation on links and buttons, curly apostrophes, "8 partners" as a numeral, translate="no" on brand names (Claude, MarkItDown, Mendix, TOGAF, Excel, After Effects).

DONE MEANS
The site runs locally, every page works at desktop and phone width, /ponytail:ponytail-review is clean, and you show me screenshots before I merge v0.3 into main.

## Amendment, 28 Nov 2026: full redesign

The user chose a full redesign through the design-taste-frontend skill. That replaces "Keep its look exactly" and the v0.2 blueprint look. The structure, pages, content rules and "Done means" above still hold. Where the skill's rules and this spec clash, the plan's "Decisions" section records what wins.

## Not now (parking lot)
- Theme toggle (light/dark)
- Newsletter (after the blog has regular posts)
- Privacy page (when a form or analytics is added)
- Filters on /builds/ by type (when there are 6+ builds)
