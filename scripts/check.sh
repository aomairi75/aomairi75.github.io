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
expect $H 'class="skip-link"'; expect $H 'name="theme-color" content="#1B3A8C"'
for p in builds writing topics tools about changelog; do expect $H "href=\"/$p/\""; done
expect $H 'id="contact"'; expect $H 'href="/feed.xml"'; expect $H 'Email me'
expect $H 'Built with <span translate="no">Claude</span>, hosted on GitHub Pages.'
expect $H 'data-diagram'; expect $H 'data-enter'
expect _site/assets/css/site.css '--p-bg: #F3F5FA'

# Task 3
B=_site/builds/index.html
expect $B 'Pre-Sales <span translate="no">Claude</span> Toolkit'; expect $B '<span translate="no">MarkItDown</span> web app'; expect $B 'This website'
expect _site/builds/pre-sales-claude-toolkit/index.html 'RFP Deep Dive'
expect _site/builds/markitdown-web-app/index.html 'Coming soon.'
count _site/index.html 'class="card card--row span-4"' 3; expect _site/index.html 'id="builds"'; expect _site/index.html 'See all builds'
reject _site/builds/markitdown-web-app/index.html '<p></p>'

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
expect $T 'href="/builds/pre-sales-claude-toolkit/"'; reject _site/index.html 'href="/topics/#'
expect _site-unpub/index.html 'href="/topics/#claude-skills"'; reject _site-unpub/index.html 'href="/topics/#pre-sales"'
expect _site-unpub/index.html '<span class="pill">Learning in public</span>'

# Task 6
A=_site/about/index.html
for t in 'Sultan Qaboos University' '<span translate="no">Mendix</span> Rapid Developer' 'Technical Sales Focal Point' '8 partners' 'data-moment'; do expect $A "$t"; done
reject $A 'Eight partners'; reject $A "I'm"
expect _site/tools/index.html 'didn’t build'; expect _site/tools/index.html 'LLM Council'
expect _site/changelog/index.html '27 November 2026'; expect _site/404.html 'href="/"'
expect _site/index.html 'How a bid comes together'; expect _site/index.html 'id="hub"'
[ ! -e index-v2.html ] || { echo "FAIL: index-v2.html still present"; fail=1; }

[ $fail = 0 ] && echo "All checks passed"
exit $fail
