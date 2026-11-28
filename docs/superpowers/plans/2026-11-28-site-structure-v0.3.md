# Site Structure v0.3 Implementation Plan (revised: full redesign)

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans (native, chosen by the user). Steps use checkbox (`- [ ]`) syntax for tracking. Also load the `design-taste-frontend` skill (`<skill>` = `C:\Users\aomai\.claude\skills\design-taste-frontend`) before Task 2, and follow its recipe for every section named here.

**Goal:** Turn the one-page v0.2 site into a Jekyll multi-page site (home, builds, writing, topics, tools, about, changelog, 404), redesigned through the design-taste-frontend skill. The skill's random draw has already picked the parts (the deal below).

**Architecture:** Plain Jekyll on GitHub Pages. The skill's kit CSS and JS, copied unchanged into `assets/kit/` (only the files the pages load), carries the design system. The dealt `:root` block goes in `assets/css/site.css`, plus page CSS where the skill allows it. One layout holds head, nav, the closing footer and the kit scripts. Builds are a collection, posts are `_posts`, topics and tools are `_data/*.yml`. Two includes render the cards.

**Tech Stack:** Ruby 3.3 (RubyInstaller + Devkit), the `github-pages` gem (Jekyll 3.10), jekyll-feed, jekyll-sitemap, jekyll-seo-tag. Checks: `bash scripts/check.sh` (structure) and the skill's Node scripts (design), run against the built `_site/`.

**Spec:** `docs/superpowers/specs/2026-11-28-site-structure-v0.3.md` (with the redesign amendment)

## The deal (already run on 28 Nov; history in `.taste-skill/`)

- **Kind:** service (`data-type="service"`, `site-kind=other`). No effects, CSS grounds, loops or dark heroes. The page is flat colour, type, real icons, one still diagram, the hero entrance and the hover layer.
- **Category:** "Technical sales and pre-sales". **Main action:** "Email me" (a `mailto:` to the address the brief gives).
- **Palette:** `cobalt-on-sand`: sand ground `#e6dbc7`, surface `#ddd0b9`, cobalt ink and accent `#062b8a`. It fits a blueprint-and-paper trade (tender documents and architecture drawings) and keeps v0.2's cobalt.
- **Type:** `hanken` (Hanken Grotesk, one family). **Radius:** soft. Keep the printed `:root` block exactly.
- **Hero:** `split` (dealt again because `film` needs a film the site doesn't have). The text is on the left. On the right is the `lanes-agent` diagram card, held still: Request for proposal → Read and mark up → What they ask / Who delivers / What it costs → One proposal (the v0.2 drawing's labels). Float card: "30+ so far, and counting".
- **Nav** `nav-centre` · **footer** `footer-dark` (dealt again: `footer-visit` needs a door) · **close** `close-photo` → `close-word` head row without the name (no photograph, per the skill's rule) · **rhythm** `space` · **buttons** `tonal` · **mark:** the client's own "AO" monogram (a client logo replaces the dealt mark).
- **Moments:** `word-highlight` (the statement moment) on /about/. `pinned-chapters` was dealt but is dropped: it takes 2 to 4 steps and the bid process has 5, and the other section moments need photographs. Home therefore has no moment (see Decisions 4).

## Global Constraints

- Branch `v0.3`. Never push to or merge into `main`.
- Text: copy real text from index-v2.html. Rewording to meet the skill's copy rules is allowed, but each fact must already be on the v2 page. No new claims.
- Never add employer, client, tender, partner or price details.
- Plugins: only `jekyll-feed`, `jekyll-sitemap`, `jekyll-seo-tag`.
- Kit files are copied unchanged (the gate checks `kit-edited`). Page CSS lives only in `assets/css/site.css`.
- Curly apostrophes, "8 partners" as a numeral, `translate="no"` spans on Claude, MarkItDown, Mendix, TOGAF, Excel, After Effects.
- Every page: `<html lang="en" data-type="service" data-radius="soft" data-buttons="tonal">`, the three metas, the skill's head block (seo-tag supplies the title, description and og tags; theme-color `#e6dbc7`), the kit's skip link, `main id="top"`, sections as `main > section > .wrap` with `--h: 1|2`.
- All internal links use `| relative_url`. Exclude `docs/`, `scripts/`, `.taste-skill/`, `shots/`, `README.md`, `Gemfile*` and `_site-unpub/` from the build.

## Review Focus

1. **Zero posts (the real state at launch):** home shows "First posts coming soon." as the last line of the featured builds section, not as its own empty section, and Explore topics is absent. The skill's checks must pass in this state. *Task 4 and 5 checks; Task 7 gate.*
2. **The unpublished sample post leaks** into `_site/` or `feed.xml`. *Task 4 `reject` checks.*
3. **`/#contact` from an inner page** lands on the home `footer.closing` (it carries `id="contact"`). *Task 2 check.*
4. **Phone width:** the menu sheet opens on every page, and nothing scrolls sideways at 390 or 320. *Task 7 (consistency + check.mjs on every page).*
5. **Optional fields missing:** a build with no `link` and a post with no `topics` print no empty elements. *Task 3 and 4 checks.*

---

### Task 1: Branch and local preview on Windows

*Unchanged from the first draft.* This task is interactive: explain each step in one or two sentences, and the user confirms before the next one.

**Files:** create `Gemfile`, `_config.yml`, `.gitignore`, `scripts/check.sh`. Commit `index-v2.html` and `docs/superpowers/` as they are.

**Interfaces:** `bash scripts/check.sh` builds `_site/` and `_site-unpub/` (`--unpublished`), then runs the checks: `expect FILE STRING`, `reject FILE STRING` and `count FILE STRING N`, which fail when the file is missing. It prints `All checks passed` or exits non-zero. Later tasks append lines under `# Task N`.

- [ ] **Step 1:** `git switch -c v0.3`. Commit `index-v2.html` and `docs/superpowers/`, and add `.taste-skill/` and `shots/` to `.gitignore`.
- [ ] **Step 2:** The user installs RubyInstaller "Ruby+Devkit 3.3.x (x64)", leaving "Run ridk install" ticked and taking the default toolchain.
- [ ] **Step 3:** In a new terminal: `ruby -v` (expect `ruby 3.3.`) and `gem -v`.
- [ ] **Step 4:** `gem install bundler`.
- [ ] **Step 5:** Write the `Gemfile` with `github-pages` (group `:jekyll_plugins`), `webrick`, `tzinfo-data` and `wdm`.
- [ ] **Step 6:** Write `_config.yml` with: title `Ahmed Al Omairi`, tagline `Technical sales and pre-sales, Muscat`, the v2 meta description, url `https://aomairi75.github.io`, the three plugins, the `builds` collection (`output: true`, `permalink: /builds/:name/`), the `_posts` default `permalink: /writing/:title/`, `layout: post`, the `_builds` default `layout: build`, and the exclude list.
- [ ] **Step 7:** Write `scripts/check.sh` with the first check `expect _site/index.html "Ahmed"`.
- [ ] **Step 8:** `bundle install`, then `bash scripts/check.sh`. Expected: `All checks passed`.
- [ ] **Step 9:** `bundle exec jekyll serve`, then the user opens http://localhost:4000.
- [ ] **Step 10:** Commit ("Add Jekyll local preview").

### Task 2: Kit, layout, hero and closing footer

**Files:**
- Create: `assets/kit/…` (unchanged copies of the files `<skill>/assets/starter.html` loads: `system.css`, `system.js`, `ui/cards.css`, `motion/*`, `layout/layout.css`, `layout/layout.js`, `icons/icon.css`, `diagrams/*`, `moments/lib.js`, `moments/moments.js`, `moments/word-highlight/*`), `assets/css/site.css`, `_layouts/default.html`, `favicon.svg` ("AO" on a rounded square in `#062b8a`)
- Replace: `index.html`. Modify: `scripts/check.sh`

**Interfaces:**
- Produces: the `default` layout, holding the head, `header.nav.nav--centre` (AO mark → `/`, the words Builds, Writing, Topics, Tools, About, the one button "Email me") and `{{ content }}` inside `main id="top"`. Then `footer.closing.footer--dark id="contact"`: row 1 is the close, shown only when `page.close` is true (home); row 2 is the footer links (Builds, Writing, Topics, Tools I use, About, Changelog, GitHub, RSS → `/feed.xml`), the colophon "Ahmed Al Omairi, Muscat. Built with Claude, hosted on GitHub Pages." and the legal row (name and year). After that come `nav.actionbar` and the kit scripts.

- [ ] **Step 1: Arm the gate on the built page:** `node <skill>/scripts/gate.mjs --start _site/index.html --root _site --kind service --category "Technical sales and pre-sales" --primary "Email me"`.
- [ ] **Step 2: Add `# Task 2` checks** and confirm they fail:
  ```bash
  H=_site/index.html
  expect $H 'data-type="service"'; expect $H 'name="site-kind" content="other"'
  expect $H 'class="skip-link"'; expect $H 'name="theme-color" content="#e6dbc7"'
  for p in builds writing topics tools about changelog; do expect $H "href=\"/$p/\""; done
  expect $H 'id="contact"'; expect $H 'href="/feed.xml"'; expect $H 'Email me'
  expect $H 'Built with <span translate="no">Claude</span>, hosted on GitHub Pages.'
  expect $H 'data-diagram'; expect $H 'data-enter'
  expect _site/assets/css/site.css '--p-bg: #e6dbc7'
  ```
- [ ] **Step 3: Copy the kit files.** Build the layout from `starter.html`'s head, nav and closing markup, with Jekyll's `{% seo %}` and `{% feed_meta %}` in place of the hand-written title and og tags.
- [ ] **Step 4: Write the home hero** from `assets/layout/hero-split.html` (its `<section class="hero …" data-enter>` only):
  - notice line: "Version 0.3. Unfinished on purpose, updated as I go."
  - h1: "Ahmed Al Omairi, pre-sales in Muscat"
  - lead (from v2): "I turn what a client asks for, and what a group of technology partners can deliver, into one clear proposal."
  - buttons: primary "Email me" (mailto), secondary "See my builds" → `#builds`
  - the `lanes-agent` diagram card relabelled, and the float card
- [ ] **Step 5: Write the close (row 1)** as the `close-word` head row without the name: h2 "Email is the best way to reach me", the v2 line "Questions, ideas or a project to talk about.", and the "Email me" button.
- [ ] **Step 6:** Run `bash scripts/check.sh` (expect `All checks passed`), then `node <skill>/scripts/copy-lint.mjs _site/index.html --kind service`, and fix every FAIL.
- [ ] **Step 7:** Commit ("Add kit, layout, hero and closing footer").

### Task 3: Builds collection, build card, /builds/ and featured builds

**Files:** create `_builds/*.md` (3), `_includes/build-card.html`, `_layouts/build.html` and `builds/index.html`; modify `index.html` and `scripts/check.sh`.

**Interfaces:**
- Front matter: `title`, `type`, `status`, `what_it_does`, `why`, `learned`, `link` (optional, the whole link line), `featured`, `order`, `topics` (slugs), `icons` (icon ids for `icons.mjs`: the toolkit `claude`, MarkItDown `python` and `flask`, this website `github`).
- `{% include build-card.html build=b %}` renders the skill's card recipe (`cards.md`) as a linked card to `b.url`, with the real icons in its panel, tags for type and status, the dl, and `.link` only if `b.link` is set. A field the user hasn't written yet is left out; it is not dashed (see Decisions 1).

- [ ] **Step 1: Add `# Task 3` checks** and confirm they fail:
  ```bash
  B=_site/builds/index.html
  for t in 'Pre-Sales <span translate="no">Claude</span> Toolkit' '<span translate="no">MarkItDown</span> web app' 'This website'; do expect $B "$t"; done
  expect _site/builds/pre-sales-claude-toolkit/index.html 'RFP Deep Dive'
  count _site/index.html 'class="card' 3; expect _site/index.html 'id="builds"'; expect _site/index.html 'All builds'
  reject $B '<p class="link"></p>'; reject $B 'One or two lines'
  ```
- [ ] **Step 2:** Write the three build files from the v2 cards. The toolkit's "What's inside" text goes in its body. MarkItDown gets no `why` or `learned` until the user writes them.
- [ ] **Step 3:** Write the include, the build layout (a section with h1 = title, the card, then `{{ content }}`) and `/builds/` (one section, the card row of 3 following the `layout-v4.md` card-row rules).
- [ ] **Step 4:** Add the home section `id="builds"`: h2 "Builds made with Claude and Python", the 3 featured cards, then the link "See all builds" → `/builds/` (the button rule allows no "All builds" bare label, see Decisions 5).
- [ ] **Step 5:** Run `bash scripts/check.sh` and `node <skill>/scripts/icons.mjs scan _site/index.html --out assets/icons --colour`, then rebuild.
- [ ] **Step 6:** Commit ("Add builds collection and /builds/").

### Task 4: Posts, post card, /writing/, latest writing on home

**Files:** create `_posts/2026-11-28-sample-post.md` (`published: false`), `_includes/post-card.html`, `_layouts/post.html` and `writing/index.html`; modify `index.html` and `scripts/check.sh`.

**Interfaces:**
- Front matter: `title`, `date`, `summary`, `topics`, `kind`.
- `{% include post-card.html post=p %}` is a linked card with the date (`%-d %B %Y`), title, summary and topic tags (tags only if `p.topics` is set).
- Home: with 1 or more posts, the latest-writing section (`site.posts | slice: 0, 6`) is its own section with the link "Read all writing". With 0 posts, "First posts coming soon." is the last line of the builds section (the skill's merge rule for short blocks).

- [ ] **Step 1: Add `# Task 4` checks** and confirm they fail:
  ```bash
  expect _site/index.html 'First posts coming soon.'; expect _site/writing/index.html 'First posts coming soon.'
  expect _site/feed.xml '<feed'; reject _site/feed.xml 'Sample post'
  [ ! -e _site/writing/sample-post ] || { echo "FAIL: sample post published"; fail=1; }
  expect _site-unpub/writing/sample-post/index.html 'Sample post'
  expect _site-unpub/index.html 'href="/writing/sample-post/"'; expect _site-unpub/index.html 'Read all writing'
  ```
- [ ] **Step 2:** Write the sample post. The body explains each front matter field in one line, with no claims.
- [ ] **Step 3:** Write the include, the post layout (h1, date and kind, tags, `{{ content }}` at `.measure`) and `/writing/`.
- [ ] **Step 4:** Add the home logic.
- [ ] **Step 5:** Run `bash scripts/check.sh`. Expected: `All checks passed`.
- [ ] **Step 6:** Commit ("Add posts and /writing/").

### Task 5: Topics, Explore topics on home

**Files:** create `_data/topics.yml` (the five `{slug, name}` pairs from the first draft) and `topics/index.html`; modify `index.html`, `_includes/post-card.html` (topic names) and `scripts/check.sh`.

**Interfaces:**
- Count: `site.posts | where_exp: "p", "p.topics contains t.slug" | size`. The same expression on `site.builds` gives the build lists.
- /topics/ is one section with a `.rows` list, one row per topic with `id="{{ t.slug }}"`, holding its posts and builds as links, or "Nothing here yet.".
- On home, the topic chips with n > 0 are the last element of the latest-writing section (a short block merges). They are absent at 0 posts.

- [ ] **Step 1: Add `# Task 5` checks** and confirm they fail:
  ```bash
  T=_site/topics/index.html
  for s in claude-skills ai-tools pre-sales solution-architecture learning-in-public; do expect $T "id=\"$s\""; done
  expect $T 'href="/builds/pre-sales-claude-toolkit/"'; reject _site/index.html 'href="/topics/#'
  expect _site-unpub/index.html 'href="/topics/#claude-skills"'; reject _site-unpub/index.html 'href="/topics/#pre-sales"'
  ```
- [ ] **Step 2:** Write the data, the page and the home chips, and switch the card tags to names.
- [ ] **Step 3:** Run `bash scripts/check.sh`, then commit ("Add topics").

### Task 6: How a bid comes together, hub, About, Tools, Changelog, 404

**Files:** create `about/index.html`, `tools/index.html`, `_data/tools.yml`, `changelog/index.html` and `404.html`; modify `index.html` and `scripts/check.sh`; delete `index-v2.html`.

- **Home steps:** the `steps` recipe from `sections-library.md` with the 5 v2 steps, held still (order is the content, so step numbers are allowed).
- **Home hub:** 4 linked cards (Builds, Writing, Tools I use, About), each with a real icon or a fragment, using only existing copy for their lines.
- **/about/:** the `word-highlight` statement section with the v2 line "I sit between what a client asks for and what a group of technology partners can deliver." Then the About prose (split: text left, quick-facts card right), Experience as `.rows`, and Education and Certifications as `.rows` with the Mendix icon. No photo until the user supplies one.
- **/tools/:** "Tools I use but didn’t build", as `.rows` with the real icon, name, maker link and the use line. The LLM Council entry only shows once the user gives its maker, link and use line. No dummy rows.
- **/changelog/:** the v2 `.log` entries plus "28 November 2026: Version 0.3: multi-page site, new design." **404:** one section, h1 "Page not found" and the button "Go to the home page".

- [ ] **Step 1: Add `# Task 6` checks** and confirm they fail:
  ```bash
  A=_site/about/index.html
  for t in 'Sultan Qaboos University' '<span translate="no">Mendix</span> Rapid Developer' 'Technical Sales Focal Point' '8 partners' 'data-moment'; do expect $A "$t"; done
  reject $A 'Eight partners'; expect _site/tools/index.html 'didn’t build'
  expect _site/changelog/index.html '27 November 2026'; expect _site/404.html 'href="/"'
  expect _site/index.html 'How a bid comes together'
  [ ! -e index-v2.html ] || { echo "FAIL: index-v2.html still present"; fail=1; }
  ```
- [ ] **Step 2:** Build the pages. Run `icons.mjs scan` on each built page, then rebuild.
- [ ] **Step 3:** `git rm index-v2.html`, run `bash scripts/check.sh`, then commit ("Add about, tools, changelog, 404, steps and hub").

### Task 7: The skill's checks, gate, review, screenshots

- [ ] **Step 1:** `bash scripts/check.sh`, then for every built page: `copy-lint.mjs`, then `consistency.mjs <page> --root _site --widths 1440,1024,820,768,390 --rhythm-widths 1440,820,768,390 --page service --category "Technical sales and pre-sales" --primary "Email me" --profile .taste-skill/chrome-check`, then `assets/layout/check.mjs` at the five sizes, then `perf.mjs`. Fix each FAIL. A FAIL that clashes with the spec goes in `.taste-skill/waivers.json` with its reason, such as the printed email address.
- [ ] **Step 2:** `shoot.mjs` at 1440, 1024, 820x1180, 768x1024 and 390 for every page. Read each shot against the skill's checklist.
- [ ] **Step 3:** `node <skill>/scripts/gate.mjs _site/index.html` until `GATE: PASS` or `GATE: OPEN` (3 rounds).
- [ ] **Step 4:** `/ponytail:ponytail-review` on `main..v0.3`, and fix until clean.
- [ ] **Step 5:** Commit and give the skill's report: the GATE line, waivers, the deal, the voice card and what the user must supply. Show the screenshots. Do not merge.

---

## Decisions (defaults chosen; say if you want otherwise)

1. **Placeholders (user's answer, 28 Nov):** content not written yet reads "Coming soon", because it arrives in a later version. This covers the MarkItDown why and learned lines, the Tools entries and the photo. It replaces the spec's dashed-outline rule. The skill allows "Coming soon" for what the brief says is coming.
2. **Photographs:** you have none, and the skill forbids stock photos passed off as you or your work. Default: no photographs. The pictures are the diagram, real tool icons (Claude, Python, GitHub, Mendix, Excel) and type. When you can, supply a portrait and 3 to 6 photos of your work with no client details, and I'll add them.
3. **Printed email:** the skill says never print an address, but your spec asks for it. Default: print a.omairi75@gmail.com in the close and waive the check.
4. **No moment on home:** `pinned-chapters` can't take 5 steps. Default: the steps stay still, and `word-highlight` runs on /about/.
5. **Copy changes the skill's rules force:**
   - The h1 "Hi, I’m Ahmed Al Omairi" becomes "Ahmed Al Omairi, pre-sales in Muscat", because greetings are banned and the h1 must name what you do and where.
   - "Say hello" becomes "Email is the best way to reach me".
   - "All builds" and "All writing" become "See all builds" and "Read all writing".
   - The nav says "Tools", because nav labels are one word. The footer still says "Tools I use".
   - Contact becomes the nav button "Email me".
6. **The blueprint hero animation and the marker yellow are gone.** That's what the full redesign means. The RFP → proposal idea survives as the hero diagram.
