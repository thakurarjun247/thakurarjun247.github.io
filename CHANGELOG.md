# Changelog

## 2026-11-30 — Creative Lead, AI Video: hiring closed

### Changed
- **careers/creative-lead-ai-video.html** — marked archived / hiring closed: title, meta, OG/Twitter titles,
  "Hiring closed" callout, embedded Google Form removed (`#apply` anchor kept with a closed note), JobPosting
  `validThrough` set to 2026-11-30 so Google drops it from job listings.
- **careers.html** — role moved from Open Roles to Closed Roles; meta descriptions and ItemList JSON-LD updated.
- **llms.txt**, **sitemap.html**, **sitemap.xml** — role marked archived; lastmod bumped.

## 2026-11-08 — Homepage hero: real stats, calmer badges, mobile headline

### Fixed
- **index.html** — hero stats now carry the real numbers in the HTML (15+, 5, 900+) instead of "0". Crawlers that
  don't run JavaScript (GPTBot, ClaudeBot, PerplexityBot) were reading "0 Years Production Engineering". The
  count-up animation in js/main.js still runs for visitors.

### Changed
- **index.html** — the 3 cyan credential pills became one muted text line (same words, so nothing lost for SEO).
  The green "Available" pill is now the only badge above the headline.
- **css/style.css** — new `.hero-credentials` style; on screens up to 768px the hero photo shrinks to 150px so the
  headline sits on the first screen. Cache-bust on index.html only: `style.css?v=20261108-1`.

## 2026-11-08 — Careers page intro trimmed

### Changed
- **careers.html** — removed the "Careers at Arjun Thakur" title with its intro paragraph, and the "How I hire"
  callout. The page keeps one H1, now "Careers: Open Roles", and the duplicate "Open Roles" H2 above the cards is gone.
  Title, meta description and JSON-LD are unchanged.
- **careers.html** — removed the hero badges (Indore / Dewas, Full-time & part-time roles, Students welcome).
- **careers.html** — now just two sections: "Open Roles (We are hiring)" (the page's H1) and "Closed Roles
  (Not hiring anymore)". Removed the page header (breadcrumb, "Careers: Open Roles", both buttons) and the bottom
  "Found your role?" call to action. BreadcrumbList JSON-LD kept.

## 2026-11-08 — Nav reordered: Careers in, Interviews and FAQ moved to footer

### Changed
- **_includes/nav.html** — removed Interviews and FAQ from the top menu to save space, added Careers.
  New order: Home, Consulting, Training, Speaking, Blog, Resume, Team, Careers, Contact. Blog posts and job
  pages now highlight Blog / Careers. No page was removed and no URL changed.
- **_includes/footer.html** — added an Interviews link next to FAQ, so `interviews.html` keeps a link from
  every page (it is still in sitemap.xml, sitemap.html, llms.txt and linked from the homepage and service pages).
- **CHECKLIST.md** — current-nav line updated.

## 2026-11-08 — New role: Creative Lead, AI Video & Characters

### Added
- **careers/creative-lead-ai-video.html** — job page (content from the JD PDF), JobPosting + BreadcrumbList
  JSON-LD, embedded Google Form (owned by arjun@arjunthakur.dev; links only, no uploads, so it embeds fully and needs no sign-in).
  Form and response Sheet live in Drive folder "Hiring - Creative Lead, AI Video".
- **careers.html** — listed under Open Roles (card + ItemList JSON-LD); meta description refreshed.
- **sitemap.xml, sitemap.html, llms.txt** — new page added; careers.html lastmod bumped.

## 2026-11-02 — Voice RAG post: broken video embeds hidden

### Fixed
- **blog/voice-rag-kannada-english-code-mixed.html** — the 2 YouTube embeds still had placeholder IDs and showed
  as broken frames. Commented out, not deleted. To restore, set the real IDs and remove the comment markers.

## 2026-11-02 — Technical scan fixes (no copy or URL changes)

### Fixed
- **blog/voice-rag-kannada-english-code-mixed.html** — `width`/`height` on the 5 diagrams to reduce layout shift.
- **contact.html, resume.html, training.html** — missing `twitter:image` added, same image as `og:image`.
- **favicon.ico** — added at the root; the default path returned 404.

## 2026-11-02 — Nav and internal link fixes

### Fixed
- **_includes/nav.html** — Home now shows as current on the homepage (`page.url` is `/`, so the old
  `index.html` check never matched). Interview sub-pages keep a real link to `interviews.html`, highlighted,
  instead of a non-clickable label that removed the only nav link to the hub.
- **speaking/ship-sabha-ai-evaluations-chennai.html** — hardcoded nav and footer replaced with the shared
  includes. The old nav had no Interviews link; the shared footer is a superset of the old one.

### Added
- **All 10 blog posts, blog/_TEMPLATE.html** — `Related:` line above the author callout linking 2 related
  posts. Most posts had no links from other posts. Existing classes only, so no cache-bust.
- **sitemap.xml** — `<lastmod>` bumped to 2026-11-02 for those posts and the Ship Sabha page. Article
  `dateModified` left alone, as the articles themselves did not change.
- **CHECKLIST.md** — nav steps corrected to the shared include; `Related:` line added to the new-post steps.

### Removed
- **_config.yml** — `Claude outputs/` excluded from the build, so its page and PDF are no longer published.

## 2026-11-02 — Search Console fixes: ProfilePage datetimes, homepage links

### Fixed
- **index.html, resume.html** — `ProfilePage` `dateCreated`/`dateModified` are now full datetimes with
  timezone, clearing the Search Console "Invalid datetime value" warnings. `dateModified` brought up to date.
- **All pages and `_includes/nav.html`** — 51 internal links to `index.html` now point to `/`, so internal
  links agree with the canonical homepage URL. Link-only edits, so no `sitemap.xml` `<lastmod>` bumps for those.
- **sitemap.xml** — `/` and `resume.html` `<lastmod>` bumped to 2026-11-02.
- **CHECKLIST.md** — gotcha added for the `ProfilePage` datetime format.

## 2026-09-26 — Careers becomes a hub; each role gets its own page under `careers/`

`careers.html` is now a hub that lists open roles. Each role lives at its own URL under `careers/`, so every
role can carry its own `JobPosting` schema, title and keywords. The existing sales role moved there with its copy
unchanged, and a new Junior AI Associate role was added.

### Added
- **careers/junior-ai-associate.html** — new role page: full-time (₹15,000/month) or part-time 4 hrs/day
  (₹7,000/month), first month paid probation at 50%. Full SEO head, `JobPosting` (with `baseSalary`, both
  `FULL_TIME` and `PART_TIME`) and 3-level `BreadcrumbList`. Page-scoped `<style>` for the pay table only;
  `css/style.css` untouched, so no cache-bust.
- **careers/sales-outreach-associate.html** — the sales role moved from `careers.html`. Body copy, `JobPosting`
  block (identifier `sales-outreach-associate-2026`) and keywords carried over verbatim; `BreadcrumbList` extended
  to 3 levels. Uses `../` relative paths, same as `blog/`.

### Changed
- **careers.html** — rewritten as a hub: role cards linking to each page, `ItemList` JSON-LD of open roles,
  `BreadcrumbList` kept. `JobPosting` moved to the sales role page (not deleted). All previous meta keywords kept,
  AI-role keywords added. A small inline script forwards old deep links `careers.html#role` / `#apply` to the
  sales role page.
- **sitemap.xml** — `careers.html` and `sitemap.html` `<lastmod>` bumped to 2026-09-26; both role pages added.
- **sitemap.html** — Careers card reworded as the hub; a card added for each role.
- **llms.txt** — `/careers.html` entry rewritten as the hub; a bullet added for each role page under Site Pages.

## 2026-09-08 — Trainer résumé leads with training; both delivery tracks represented

The trainer résumé and `resume.html` now lead with the training identity rather than the engineering one, and
both standing delivery tracks — code-first and no-code/low-code — are represented so the résumé covers
technical and non-technical audiences alike. Additive throughout; no existing content removed.

### Changed
- **resumes/Arjun-Thakur-AI-Trainer-Resume.pdf** and **resumes/src/Arjun-Thakur-AI-Trainer-Resume.docx** —
  headline reordered to "Corporate AI Trainer & Agentic AI Developer | Principal / Lead AI Engineer |
  Architect & Fractional CTO | Founder | ex-Amazon, ex-Agoda". "Available for" line now leads with corporate
  AI training and notes both code-first and no-code tracks. New Summary bullet covering both audiences. New
  "Training Programs" section describing the two tracks generically. "Training & Enablement" skills line
  extended with no-code / low-code enablement (n8n, NotebookLM). Certifications moved from directly under
  Summary to sit after Education, so the AI-training content leads and the AWS credentials sit with the other
  qualifications — matching the order `resume.html` already used.
  Deliberately **generic**: no programme URLs and no fixed day counts, so the same résumé suits a client who
  wants a differently-scoped programme. The only day count remaining is the factual LG delivery record.
- **resume.html** — sub-headline reordered to match the PDF (all prior role tokens retained). New Summary
  bullet on the two tracks. New "Training and Enablement" card added as the first Core Skills category
  (the PDF had this line; the page did not — the two had drifted). New "Training Programmes" block linking
  to the two programme pages; unlike the PDF, the web page links out, since internal linking helps discovery.
- **resume.html download buttons** — regrouped by résumé rather than by format. The Trainer résumé now offers
  **PDF and editable Word (.docx)**, so a training partner or vendor can adapt the profile before submitting it to
  their own end client; the Consultant résumé stays PDF-only. The `.docx` is published at
  `resumes/Arjun-Thakur-AI-Trainer-Resume.docx` (alongside the PDF, not under `src/`) so the public URL is clean.
  Reuses the existing `download-pdf-btn` handler, which is format-agnostic despite its name — no JS change, no cache-bust.
- **sitemap.xml** — `resume.html` `<lastmod>` bumped to 2026-09-08.
- **llms.txt** — `/resume.html` entry rewritten to describe the training-led ordering and both tracks.

### Notes
- The previous `resumes/src/*.docx` sources were stale: dated 30 July against 12 August PDFs, and missing the
  "Training & Enablement" skills line, Microsoft AutoGen / Azure OpenAI, and the entire RECENT TRAININGS
  section. They were superseded by the current source supplied for this edit; regenerating from them would
  have silently deleted that content.
- Verified against `git HEAD`: 45 headings after vs 41 before, **none lost**; no keyword token dropped; one
  `<h1>`; all JSON-LD parses; `sitemap.xml` well-formed. `css/style.css` and `js/main.js` untouched, so no
  cache-bust was needed.


## 2026-09-05 — Two flagship training programme pages + hub restructure

Added dedicated, shareable pages for the two flagship corporate training programmes, so prospects and vendor
partners can be pointed at a URL instead of receiving an email attachment. Each page carries the full day-by-day
curriculum in crawlable HTML (the PDF is an export, not the source), a download button, and share controls.

### Added
- **rag-agentic-ai-engineering-5-day-training.html** (new) — 5-day RAG & agentic AI engineering programme for
  software engineers. Full SEO head; JSON-LD `Course` (with two `CourseInstance` entries, onsite + online),
  `Service`, `BreadcrumbList` and `FAQPage`. Day-by-day curriculum with per-block minute budgets, LangGraph vs
  AWS Bedrock stack comparison, outcomes, takeaways, technologies list, delivery formats, 7-question FAQ.
- **low-code-ai-automation-n8n-3-day-training.html** (new) — 3-day no-code programme (n8n + NotebookLM) for
  non-technical teams. Same schema set and page structure.
- **trainings/** — the two curriculum PDFs (4pp and 3pp, A4), linked from both pages.
- **Action bar** on both pages: Download PDF (left), and Copy page link / Copy PDF link / Email / WhatsApp /
  LinkedIn (right). Copy uses `navigator.clipboard` with a `document.execCommand` fallback; implemented as an
  inline script so `js/main.js` is untouched and no cache-bust is needed.

### Changed
- **training.html** — the two flagship programmes added as the first two cards in the "1:1 & Team Training
  Tracks" grid. This is the **only** change to the page: verified byte-identical to the previous version
  apart from the two inserted cards, so no existing heading, keyword or section was touched.
- **sitemap.xml** — two new `<url>` blocks (priority 0.9); `training.html` `<lastmod>` bumped to 2026-09-05.
- **sitemap.html** — two new `project-card` entries under Training & Mentoring.
- **llms.txt** — two new bullets under `## Site Pages`, both marked FLAGSHIP, with full technology coverage
  so AI assistants can answer questions about the programmes without fetching the pages.

### SEO/GEO notes
- Both pages use only existing CSS classes plus inline styles — `css/style.css` and `js/main.js` are unchanged,
  so no `?v=` cache-bust was required on any of the other 49 pages.
- All 8 JSON-LD blocks across the two pages validated as parseable; one `<h1>` per page; headings nest cleanly.
- `Course` schema `provider` links by `@id` to `https://arjunthakur.dev/#person`, joining the existing entity graph.
- Titles and keywords carry acronyms and full forms together (RAG / Retrieval-Augmented Generation,
  MCP / Model Context Protocol, HITL, LLM) plus Hong Kong and Japan geo terms.


## 2026-08-25 — New service page: AI Cost Optimization

Added a dedicated AI cost-optimization / AI-FinOps service page aimed at CTOs, VPs of Engineering, CFOs,
and CEOs whose AI/LLM and cloud bills are rising faster than usage. Deliberately distinct from
`reduce-costs-with-ai.html` (which uses AI to cut *operational* costs); this page cuts the cost of the
*AI system itself* — LLM/API token spend, GPU and inference compute, and cloud AI spend.

### Added
- **ai-cost-optimization.html** (new) — full SEO head (title/description/keywords/canonical/OG/Twitter,
  geo meta, favicon, llms.txt alternate); JSON-LD `Service` + `BreadcrumbList` + `FAQPage`. Sections:
  where the AI bill leaks (token bloat, wrong-size models, no caching, runaway loops, idle GPU, no unit
  economics), a 3-step engagement (Audit → Optimise → Verify & monitor), a "cut costs without breaking
  the product" callout, a cost-engineering track-record callout, FAQ, and cross-linked Related cards.

### Changed
- **sitemap.xml** — added `<url>` for the new page (priority 0.9); bumped `<lastmod>` to 2026-08-25 on
  `/`, `consulting.html`, and `reduce-costs-with-ai.html` (all edited).
- **sitemap.html** — new `project-card` under Main.
- **llms.txt** — new bullet under `## Site Pages` and a new Business FAQ Q&A; both note it's distinct
  from `reduce-costs-with-ai.html`.
- **consulting.html** — new card in the "For Business Leaders" grid.
- **index.html** — new card in the services grid and a new inline link in the business-leaders line.
- **reduce-costs-with-ai.html** — reciprocal Related card clarifying the two pages' distinction.

## 2026-07-16 — New service: interviewing & hiring (2 pages)

Added a new service line — technical interviewing and hiring — split across two audience-specific,
SEO/GEO-optimized pages, wired into the home page, sitemaps, and llms.txt.

### Added
- **hire-technical-interviewer.html** (new) — FOR COMPANIES. "Interview as a service" (expert external
  panelist for AI/ML, DSA, system design, Java/Spring rounds) plus "build your team from scratch"
  (hiring-loop design, rubrics, calibration, interviewer training). Hourly, rate on request.
  Keyword-rich `<title>`/meta/keywords; JSON-LD `Service` + `OfferCatalog`, `BreadcrumbList`, and
  `FAQPage`; cross-links to the candidate page.
- **mock-interview-coaching.html** (new) — FOR CANDIDATES. 1:1 mock interviews and interview coaching
  (DSA, system design, AI/ML, Java/Spring, behavioral) with structured written feedback. Same JSON-LD
  triple and cross-links back to the company page.

### Changed
- **index.html** — added two `makesOffer` JSON-LD entries; a new "Interviewing & Hiring" service card in
  the services grid; and two related-service cards linking both new pages.
- **sitemap.xml** — added both new URLs (priority 0.9, lastmod 2026-07-16).
- **sitemap.html** — added both pages to the "Main" card grid.
- **llms.txt** — appended a new "Interviewing & Hiring Services" section (append-only, per convention);
  nothing above it modified.

### SEO/GEO notes
- JSON-LD uses raw `&` inside string values (not `&amp;`) so structured data renders correctly; all
  ld+json across the two new pages and index.html validated as parseable with no leftover HTML entities.

## 2026-07-13 — Contact + homepage UX pass (SEO/GEO-preserving)

User-friendliness improvements made without sacrificing SEO or GEO — every keyword kept in
crawlable text, JSON-LD untouched and validated, heading semantics improved.

### Changed
- **index.html**
  - Reworked the "Core Technical Skills" block from 12 stacked paragraphs into a scannable
    `.skills-grid` card grid (reusing existing `.skill-category` CSS — no new styles, no cache-bust).
    Each category label is now a real `<h3>` under the section `<h2>`, adding structured subheadings
    for crawlers/LLMs. All keywords preserved verbatim.
  - Deduped the "Current Availability → Open To" list from 11 near-duplicate bullets to 8 distinct
    ones (removed keyword-stuffing repetition; every distinct keyword still present once).
- **contact.html**
  - Trimmed the promise/SLA strip from three tiles to one ("30 min · Free intro call"). Removed
    "< 24h Email response" and "Worldwide · Remote-first" — both still covered by the form success
    message and the JSON-LD `areaServed`, so no crawlable content lost.

### Fixed
- **contact.html**
  - Contact form no longer fakes success on failure. A genuine network failure now shows an error
    prompting the user to email directly, instead of silently showing "Brief received" and dropping
    the lead. (`.catch` → real error handler rather than `showSuccess`.)

### Docs / SEO housekeeping
- **sitemap.xml** — bumped `<lastmod>` to `2026-07-13` for `/` and `/contact.html`.
- **CHECKLIST.md** — rewritten: added Scenario C (editing an existing page), a universal SEO/GEO
  invariants pre-commit pass, an explicit "SEO/GEO before human UX" priority note, and a contact-detail
  anti-spam gotcha.

## 2026-07-10 — SEO / GEO optimization pass

Optimization of the existing site for traditional search (Google) and AI/generative
search (ChatGPT, Claude, Perplexity, Google AI Overviews). No pages, articles, layout,
or design were changed — technical SEO and structured-data improvements only.

### Fixed
- **sitemap.xml**
  - Added two live pages that were missing from the sitemap:
    - `/blog/two-agent-stacks-bedrock-vs-langgraph.html`
    - `/speaking/ship-sabha-ai-evaluations-chennai.html` (with image entry)
  - Corrected all `lastmod` dates from the stale `2026-05-04` to real modification dates.
  - Fixed the JWT post date mismatch (sitemap said `2025-11-15`; page is `2024-11-15`).
  - Adjusted `changefreq` values to be realistic (evergreen posts → `yearly`).
- **images/favicon/site.webmanifest**
  - Populated empty `name` and `short_name` (were `""`).
  - Fixed broken icon paths (`/android-chrome-*.png` → `/images/favicon/android-chrome-*.png`) that were returning 404.
  - Added `description`, `start_url`, `scope`, and icon `purpose`.
  - Aligned `theme_color`/`background_color` with the site's brand (cyan `#22d3ee` on dark `#0b0f15`).

### Added
- **Social share image** `images/og-cover.jpg` (1200×630)
  - Branded card (name, title, specializations, services, domain) replacing the previous
    400×400 square that mismatched the `summary_large_image` Twitter/OG card type.
  - Wired into `og:image` + `twitter:image` (with correct `1200×630` dimensions) on:
    index, resume, training, speaking, blog, contact.
  - The portrait `arjun.jpeg` is retained as the Person schema `image`.

### Structured data (JSON-LD) — entity graph
- **index.html**
  - Introduced stable `@id` anchors and cross-linked the entities so search/AI engines
    resolve them as one connected graph instead of separate duplicates:
    - Person → `https://arjunthakur.dev/#person`
    - Organization (Yuvan) → `https://arjunthakur.dev/#yuvan`
    - WebSite → `https://arjunthakur.dev/#website`
  - Person now references Yuvan via `worksFor` and `founder` (by `@id`);
    WebSite references Person via `about` / `publisher` / `author`;
    ProfilePage `mainEntity` references Person by `@id` (removed the duplicate inline Person).
  - Added `hasOccupation` (Occupation with skills) and `homeLocation` to Person.
  - Added `makesOffer` to Person — surfaces the sellable services as structured data:
    AI Engineering Consulting, AI Architecture / Fractional CTO, AI & Technical Training,
    Speaking & Workshops (training/speaking offers link to their pages).
  - Added `knowsAbout` to the Yuvan Organization.
  - Synced ProfilePage `dateModified` → `2026-07-02`.
- **resume.html**
  - Linked the resume's Person and Yuvan nodes to the same `@id`s for cross-page
    entity consolidation.
  - Synced ProfilePage `dateModified` → `2026-07-02`.

### Why it matters
- Cleaner crawl + fresh `lastmod` → faster (re)indexing of new content.
- Connected entity graph + `makesOffer`/`hasOccupation` → stronger entity recognition and
  better eligibility to be cited by AI search for queries about the person and services.
- Valid manifest + correct social image → fixes a Best-Practices/PWA gap and produces
  proper link previews when the site is shared.

### Notes
- All JSON-LD validated (0 parse errors), sitemap and manifest verified well-formed.
- Not changed: robots.txt, llms.txt, page copy, CSS/JS, layout.
- Still the biggest remaining lever (not addressed here, by request): publishing more
  first-hand technical content to build topical authority.
