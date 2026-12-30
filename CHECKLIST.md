# Checklist

Reference for what to update whenever content changes. Three scenarios below (A new post, B new page,
C editing an existing page), plus SEO/GEO invariants that apply to **every** change.
`YYYY-MM-DD` = today. `<slug>` = the post filename without `.html`.

> **Priority:** SEO and GEO (LLM discoverability) come **before** human UX. If a change would make the
> site friendlier for humans but weaker for search engines or AI crawlers, don't ship it — discovery is
> the bottleneck. A page nobody finds is worthless.

> **Agent instructions:** When the user says "read checklist," identify the scenario (A, B, or C),
> make all the required edits, run the **SEO/GEO invariants** pass below, and **at the end of your
> response ALWAYS give the exact PowerShell commit command** for the user to run — filled in with a
> real message, e.g. `.\git.ps1 "Add blog: <title>"`. The user runs it themselves; do not run git.

---

## SEO/GEO invariants (run on EVERY change, all scenarios)

Before committing any content edit, verify none of these regressed:

- [ ] **JSON-LD intact & valid** — structured data (`Article`, `Person`, `BreadcrumbList`, `ContactPage`,
      etc.) still present, no trailing commas, valid JSON. Never delete or orphan a schema block.
- [ ] **Keywords preserved** — every keyword/keyphrase that existed still appears at least once in
      crawlable text (not hidden behind JS, not inside a click-to-reveal, not image-only). Deduping
      repeated keywords is fine and good; *removing* them is not.
- [ ] **Heading hierarchy sound** — exactly one `<h1>` per page; `<h2>`/`<h3>` nest logically. Prefer
      real headings over `<p><strong>` for sub-sections (crawlers and LLMs weight headings).
- [ ] **Head tags untouched unless intentional** — `title`, `meta description`, `meta keywords`,
      `canonical`, OG, Twitter, `theme-color`, geo meta, and the `llms.txt` alternate link still correct.
- [ ] **Crawlability** — new/moved content is in the server-rendered HTML, not injected by JS after load.
      Links are real `<a href>`, not buttons/JS handlers, wherever a crawler should follow them.
- [ ] **`sitemap.xml` `<lastmod>` bumped** to today for every page whose content changed.
- [ ] **`llms.txt` synced** — if the edited content is mirrored in `llms.txt` (profile, expertise,
      availability, projects, site-pages list), update it so the two don't drift.

---

## A. New blog post

Create `blog/<slug>.html` (copy an existing post in `blog/` as the template — it already has the
correct relative paths `../`, nav with the Blog link, Article + BreadcrumbList JSON-LD, and the
author callout). Then update these **5** files:

- [ ] **`blog/<slug>.html`** — the post itself. Update in the copied template:
  - `<title>`, `meta description`, `meta keywords`, `canonical`
  - Open Graph: `og:url`, `og:title`, `og:description`, `article:published_time`, `article:tag` (one per tag)
  - Twitter: `twitter:title`, `twitter:description`
  - JSON-LD **Article**: `headline`, `description`, `url`, `datePublished`, `dateModified`, `keywords`, `timeRequired` (reading time)
  - JSON-LD **BreadcrumbList**: position 3 `name`
  - Visible header: date, reading time, `<h1>`, tags
  - Body content
  - `Related:` line above the author callout, linking 2 related posts by relative path. Also add the new post
    to the `Related:` line of 1-2 older posts, so every post has links from other posts, not just `blog.html`.
- [ ] **`blog.html`** — the index. Two edits:
  - Add a `<article class="blog-card">` at the **top** of `.blog-grid` (newest first). Include emoji thumbnail, `<time datetime>`, `<h2>`, description, 3 tags, Read More link to `blog/<slug>.html`.
  - Add a matching entry at the **top** of the JSON-LD `CollectionPage` → `hasPart` array (`@type: Article`, name, url, datePublished, description, author).
- [ ] **`sitemap.xml`** — add a `<url>` block for `blog/<slug>.html` (`lastmod` today, `changefreq` monthly, `priority` 0.7). Also bump `blog.html`'s `<lastmod>` to today.
- [ ] **`feed.xml`** — add an `<item>` at the **top** of the item list (title, link, guid, `pubDate` in RFC-822 e.g. `Mon, 13 Jul 2026 00:00:00 +0000`, description, author, categories). Also bump `<lastBuildDate>` to today.
- [ ] **`sitemap.html`** — add a `<div class="project-card">` under the **Writing** section linking to the new post.

Optional / judgment call:
- [ ] **`llms.txt`** — only lists `/blog.html` generally, not individual posts, so no per-post edit is required. Optionally add a "Latest Articles" section if you want AI crawlers to see individual posts.
- [ ] **`social/`** — optional promo copy (LinkedIn/X/Medium), mirroring existing `social/*-post-*` files. Note: `social/` is `Disallow`ed in robots.txt.

**Do NOT need updating per post:** `robots.txt` (wildcard `Allow: /`), `404.html`, `index.html` (no per-post list), `README.md`, training/service pages.

---

## B. New page (non-blog, e.g. a new service or training page)

- [ ] **The page itself** — full SEO head: title, description, keywords, canonical, OG, Twitter, favicon block, JSON-LD (appropriate `@type` + BreadcrumbList), nav, footer. Copy an existing top-level page as template (root-relative paths, no `../`).
- [ ] **`sitemap.xml`** — add a `<url>` block (pick sensible `changefreq`/`priority`).
- [ ] **`sitemap.html`** — add a `project-card` under the right section (Main / Training & Mentoring / Writing).
- [ ] **`llms.txt`** — add a bullet under `## Site Pages` (top-level pages ARE listed here).
- [ ] **Nav menu** — if it's a primary page, add one `{% if %}` line to `_includes/nav.html` (shared, edit once). Current nav: Home, Consulting, Training, Speaking, Blog, Resume, Contact (FAQ lives in the footer; Careers, Partnerships and Become a Trainer pages stay live and are linked from `sitemap.html`).

**Do NOT need updating:** `robots.txt` (wildcard), `feed.xml` (blog-only).

---

## C. Editing an existing page (content, copy, or layout — no new URL)

Covers everything that isn't a brand-new post or page: reworking a section, editing copy, restructuring
markup, fixing a bug in inline JS. No new URL is created, so no `sitemap.xml`/`llms.txt`/nav *additions* —
but these still apply:

- [ ] **Run the SEO/GEO invariants pass above** — this is where it matters most. Restructuring is the
      easiest way to silently drop a keyword, break a heading level, or orphan a JSON-LD block.
- [ ] **`sitemap.xml`** — bump the `<lastmod>` of each edited page to today. (Editing `index.html` →
      bump the `<loc>https://arjunthakur.dev/</loc>` entry.)
- [ ] **`llms.txt`** — if the edited content is mirrored there (e.g. homepage skills, availability,
      projects, contact details), update it so the site and `llms.txt` agree.
- [ ] **Cache-bust ONLY if you edited `css/style.css` or `js/main.js`** — bump the `?v=YYYYMMDD-n`
      query string on the `<link>`/`<script>` in **every** page that references it. Reusing existing
      CSS classes in HTML is **not** a CSS change — no bump needed.
- [ ] **Nav and footer edits go in `_includes/`** — every page must use `{% include nav.html %}` and
      `{% include footer.html %}`, never a hardcoded copy.
- [ ] **Shared/global copy** — if the same block (footer, contact details, tagline) is duplicated across
      pages, update every copy so they don't drift.

**Do NOT need updating:** `feed.xml` (unless a blog post's own content changed), `robots.txt`.

---

## Gotchas
- Blog posts live in `/blog/` → use `../` relative paths **for page body content**. The shared nav/footer use root-relative (`/`) paths and work from any directory.
- **Nav and footer are now shared Jekyll includes** (`_includes/nav.html`, `_includes/footer.html`) — edit them ONCE, not per page. The site is built by Jekyll (see `_config.yml`); do NOT re-add `.nojekyll`. Every page starts with an empty front-matter block (`---` / `---`) so Jekyll processes it.
  - The nav marks the current page with a non-clickable `<span class="nav-current" aria-current="page">` (accent-coloured). Logic lives in `_includes/nav.html`, keyed off `page.url`. A new top-level page added to the nav needs a new `{% if %}` line there.
  - To preview locally: `bundle exec jekyll serve` (needs Ruby + `bundle install`). Output builds to `_site/`.
- CSS/JS are cache-busted via `?v=YYYYMMDD-n` query strings. Bump these only if you change `css/style.css` or `js/main.js` (not when you merely reuse existing classes in HTML). The link tags live in each page's `<head>` (not the includes), so a bump still touches every page.
- `feed.xml` dates are RFC-822 (`Mon, 13 Jul 2026 ...`); `sitemap.xml` and JSON-LD dates are ISO (`2026-07-13`). Don't mix them.
- `ProfilePage` `dateCreated`/`dateModified` (index.html, resume.html) need a full datetime with timezone
  (`2026-07-13T00:00:00+05:30`). Date-only values raise a Search Console warning.
- Keep the JWT post's date as `2024-11-15` everywhere.
- Validate JSON-LD after editing (no trailing commas, valid JSON).
- Don't move contact details (email/phone/WhatsApp) out of crawlable HTML or JSON-LD for anti-spam —
  keep them in the `mailto:`/`tel:` href and `ContactPoint` schema even if the visible text is JS-revealed.

---

## Commit (Windows PowerShell, from repo root)
```powershell
.\git.ps1 "Add blog: <title>"
```
Runs pull (`--rebase --autostash`) → add . → status → commit → push, and stops on a failed pull or push.
From any other folder (e.g. `D:\git`), use the full path: `& 'D:\git\thakurarjun247.github.io\git.ps1' "message"`.
