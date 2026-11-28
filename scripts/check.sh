#!/usr/bin/env bash
# Build checks for the site. Run from the repo root: bash scripts/check.sh
set -u
fail=0
expect() { [ -f "$1" ] && grep -qF -- "$2" "$1" || { echo "FAIL: $1 missing: $2"; fail=1; }; }
reject() { [ -f "$1" ] && ! grep -qF -- "$2" "$1" || { echo "FAIL: $1 has (or is missing): $2"; fail=1; }; }
count() { n=$(grep -oF -- "$2" "$1" 2>/dev/null | wc -l); [ "$n" -eq "$3" ] || { echo "FAIL: $1 has $n x '$2', want $3"; fail=1; }; }

bundle exec jekyll build -q -d _site || exit 1
bundle exec jekyll build -q --unpublished -d _site-unpub || exit 1

# Task 1
expect _site/index.html "Ahmed"

# Task 2
H=_site/index.html
expect $H 'data-type="service"'; expect $H 'name="site-kind" content="other"'
expect $H 'class="skip-link"'; expect $H 'name="theme-color" content="#FFFFFF"'
for p in projects writing topics tools about changelog; do expect $H "href=\"/$p/\""; done
expect $H 'id="contact"'; expect $H 'href="/feed.xml"'; expect $H 'Email me'
expect $H 'Built with <span translate="no">Claude</span>, hosted on GitHub Pages.'
reject $H 'data-diagram'; expect $H 'data-enter'
expect _site/assets/css/site.css '--p-bg: #FFFFFF'

# Task 3 (projects; was builds)
B=_site/projects/index.html
expect $B 'Pre-Sales <span translate="no">Claude</span> Toolkit'; expect $B '<span translate="no">MarkItDown</span> web app'; expect $B 'Next project'
expect _site/projects/pre-sales-claude-toolkit/index.html 'RFP Deep Dive'
expect _site/projects/markitdown-web-app/index.html 'Coming soon.'
count _site/index.html 'class="card card--row' 3; expect _site/index.html 'id="projects"'; expect _site/index.html 'See all projects'
reject _site/projects/markitdown-web-app/index.html '<p></p>'

# Task 4
expect _site/index.html 'First posts coming soon.'; expect _site/writing/index.html 'First posts coming soon.'
expect _site/feed.xml '<feed'; reject _site/feed.xml 'Sample post'
[ ! -e _site/writing/sample-post ] || { echo 'FAIL: sample post published'; fail=1; }
expect _site-unpub/writing/sample-post/index.html 'Sample post'
expect _site-unpub/index.html 'href="/writing/sample-post/"'; expect _site-unpub/index.html 'Read all writing'
reject _site-unpub/index.html 'First posts coming soon.'

# Task 5
T=_site/topics/index.html
for s in claude-skills ai-tools pre-sales solution-architecture learning-in-public; do expect $T "id=\"$s\""; done
expect $T 'href="/projects/pre-sales-claude-toolkit/"'; reject _site/index.html 'href="/topics/#'
expect _site-unpub/index.html 'href="/topics/#claude-skills"'; reject _site-unpub/index.html 'href="/topics/#pre-sales"'
expect _site-unpub/index.html '<span class="pill">Learning in public</span>'

# Task 6
A=_site/about/index.html
for t in 'Sultan Qaboos University' '<span translate="no">Mendix</span> Rapid Developer' 'Technical Sales Focal Point' '8 partners' 'data-moment'; do expect $A "$t"; done
reject $A 'Eight partners'; reject $A "I'm"
expect _site/tools/index.html 'didn’t build'; expect _site/tools/index.html 'LLM Council'
expect _site/changelog/index.html '27 November 2026'; expect _site/404.html 'href="/"'
[ ! -e index-v2.html ] || { echo "FAIL: index-v2.html still present"; fail=1; }

# Batch 1
reject $H 'id="hub"'; reject $H 'id="process"'; reject $H 'How a bid comes together'; reject $H 'Biggest bid'; reject $A 'Biggest bid'
expect $H '<h1 id="hero-h">Ahmed Al Omairi</h1>'
expect $H 'id="projects-h">Projects</h2>'; expect $H 'Things I’ve built with AI.'
reject $H '/builds/'; reject $T '/builds/'; [ ! -e _site/builds ] || { echo "FAIL: /builds/ still built"; fail=1; }
# a Coming soon card is plain text, not a link; Next project has no page
reject $H 'href="/projects/markitdown-web-app/"'; reject $B 'href="/projects/markitdown-web-app/"'
[ ! -e _site/projects/next-project ] || { echo "FAIL: Next project has a page"; fail=1; }
reject _site/projects/markitdown-web-app/index.html 'Flask'
expect _site/changelog/index.html 'New colours, a simpler home page, and Builds renamed Projects.'
# old /builds/ links are sent to /projects/ by the 404 page; home shows Next project only while there are fewer than 3 featured
expect _site/404.html 'location.pathname.replace("/builds/", "/projects/")'
count $H 'Next project' 1
# project cards carry no icon panel
reject $H 'project__icons'; reject $B 'project__icons'
# footer shows when the site was built, so an old browser copy is easy to spot
expect $H 'Site built '
expect $H 'more questions about <strong>human intelligence</strong>'

# Toolkit guide: a long read with contents and full skill texts to copy (no downloads)
G=_site/projects/pre-sales-claude-toolkit/index.html
expect $G 'class="guide"'; expect $G 'href="#rfp-deep-dive"'; expect $G 'href="#verification-gate"'; expect $G 'On this page'
expect $G 'Show the skill text to copy: proposal-verification-gate'; expect $G '/assets/guide/guide.css'
reject $G '.zip'; [ ! -e _site/assets/downloads ] || { echo "FAIL: downloads folder still published"; fail=1; }
for t in RQMNA NTG ICV NCA; do reject $G "$t"; done
reject $H '/assets/guide/guide.css'
expect _site/assets/guide/guide.css '.guide [data-placeholder] { outline: none; }'

[ $fail = 0 ] && echo "All checks passed"
exit $fail
