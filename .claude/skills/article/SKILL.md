---
name: article
description: Add a new article to the site or update an existing one from a Markdown, PDF or Word (.docx) file. Use when Ahmed says "add article", "publish this", "update article", or gives a file or a /writing/ link or title to change.
---

# Add or update an article

Posts live in `_posts/YYYY-MM-DD-slug.md`. URL is `/writing/<title-slug>/`. Follow CLAUDE.md (branch, show changes, run `bash scripts/check.sh`, never commit to main).

## 1. Get the text as Markdown
The article is the file Ahmed attaches in the chat (find its path in the message). If none is attached, ask for it.
- `.md`: use as is.
- `.docx`: `pandoc "<file>" -t gfm --wrap=none --extract-media=assets/posts/<slug> -o /tmp/article.md`
- `.pdf`: `pdftotext -layout "<file>" /tmp/article.txt`, then rebuild headings, lists and paragraphs by hand. Say it came from a PDF so Ahmed checks the layout.
- Do not rewrite his words. Only fix conversion damage (broken lines, page numbers, hyphenation). Apply CLAUDE.md content rules: remove employer, client, tender names and prices, and tell Ahmed what you removed.

## 2. Add or update?
Ask once if unclear. Update needs a target: Ahmed gives a link or a title.
- Link `/writing/<slug>/` or full URL: match the post whose title slugifies to `<slug>`.
- Title: `grep -il` the `title:` lines in `_posts/`. Several matches: list them and ask.
- No match: say so and offer to add it as new instead.

## 3a. Add
1. Filename `_posts/<today>-<slug>.md`. Slug is the title in lowercase with hyphens. Date is today unless Ahmed gives one.
2. Front matter:
   ```
   ---
   title: "..."
   date: YYYY-MM-DD
   summary: "One line for the cards."
   topics: [slug]        # only slugs from _data/topics.yml
   kind: Article         # Note for short posts
   ---
   ```
3. Missing title, summary, topics or kind: take the title from the first heading, write a one-line summary in his voice, pick topics from `_data/topics.yml`, and show your choices for approval. Never invent a new topic slug without asking.
4. Put the body below the front matter. Drop the first `# heading` if it repeats the title.

## 3b. Update
1. Keep the existing front matter and filename. Never change `date` or the slug (it would break the URL) unless asked.
2. Replace the body with the new text, or apply only the requested edits. Update `summary` or `topics` only if the content clearly changed.
3. Show the diff (`git diff`) before committing.

## 4. Finish
1. `bash scripts/check.sh`. Fix failures.
2. Show the changes. On approval: commit to a `claude/article-<slug>` branch and `git push -u origin <branch>`.
3. Open a pull request into `main` with `gh api repos/aomairi75/aomairi75.github.io/pulls -f title='Article: add/update <title>' -f head=<branch> -f base=main -f body='<text>' --jq .html_url` (`gh pr create` fails in cloud sessions). Then stop. Never merge, approve or enable auto-merge: Ahmed merges manually on GitHub.
4. Give Ahmed the PR link.
