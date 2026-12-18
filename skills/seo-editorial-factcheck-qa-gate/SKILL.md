---
name: seo-editorial-factcheck-qa-gate
description: >-
  Use when: Performing final editorial QA on human-written or AI-assisted drafts prior to CMS publication. Runs a rigorous pre-publish quality gate verifying factual claims, primary sources, statistics, originality, broken links, SEO metadata, and compliance before content goes live. Produces: Claim-by-claim Fact Verification Log (Claim | Source | Status: Verified / Needs Fix / Removed). | Kích hoạt khi cần: Kiểm duyệt biên tập, kiểm tra đạo văn và xác minh dữ kiện trước xuất bản - Vận hành cổng kiểm soát chất lượng nghiêm ngặt trước khi xuất bản nhằm xác minh dữ kiện, nguồn gốc, số liệu, tính nguyên bản, liên kết lỗi, thẻ SEO và tuân thủ quy định..
---

# Pre-Publish Editorial QA, Plagiarism Check, and Fact Verification (Kiểm duyệt biên tập, kiểm tra đạo văn và xác minh dữ kiện trước xuất bản)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** SEO, Content & Copywriting | **Repository:** `vbc-official/seo-editorial-factcheck-qa-gate`
> **VI Summary:** Vận hành cổng kiểm soát chất lượng nghiêm ngặt trước khi xuất bản nhằm xác minh dữ kiện, nguồn gốc, số liệu, tính nguyên bản, liên kết lỗi, thẻ SEO và tuân thủ quy định.

## 1. When to Use / Khi nào kích hoạt
- Performing final editorial QA on human-written or AI-assisted drafts prior to CMS publication.
- Reviewing high-stakes YMYL (Your Money Your Life), legal, financial, medical, or technical documentation.
- Eliminating hallucinated statistics, dead citations, or unverified competitor claims from content pipelines.
- Standardizing a sign-off gate across editors, writers, and SEO managers.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Zero unverified numbers: every statistic, date, quote, and benchmark must trace directly to an inspected primary source.
- Never trust AI-recalled URLs, study titles, or quotes without opening and verifying the live source.
- Separate verified facts from editorial opinions or estimates using explicit attribution ('According to [Source, Year]...' or 'In our internal test...').
- A pre-publish gate blocks shipping until all P0 accuracy, legal, and technical SEO checks pass.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Draft Manuscript & Metadata** | Full article/page draft, title tag, meta description, URL slug, and image alt text. |
| **Source Links & Internal Data** | List of cited URLs, internal benchmark sheets, or SME review notes. |
| **Brand & Compliance Rules** | Brand voice blacklist, trademark/legal disclaimers, and YMYL/regulatory constraints. |
| **Content Brief (if applicable)** | Original brief to verify intent match, required headings, and internal links. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
### Step 1: Audit Every Factual Claim and Statistic
  - Extract all numbers, percentages, dates, pricing figures, legal/compliance statements, and attributed quotes into a verification table.
  - Cross-check each claim against its primary source; flag or remove any unverified, outdated (> 2 years where freshness matters), or hallucinated claim.

### Step 2: Verify Citations, Links, and Originality
  - Confirm every external link resolves (200 OK), goes to the primary source (not a secondary blog quoting a blog), and supports the exact claim made.
  - Check for accidental close paraphrasing/plagiarism against source material and ensure proper attribution.

### Step 3: Check Brand Voice and Anti-AI Hygiene
  - Scan for banned clichés, repetitive AI sentence cadence, and unsupported superlatives ('best', '#1', 'guaranteed').
  - Verify consistent spelling, capitalization, and punctuation (standard ASCII hyphens, zero em-dashes).

### Step 4: Validate On-Page SEO & Accessibility Elements
  - Verify single H1, logical H2/H3 nesting, title tag (<= 60 chars), meta description (<= 155 chars), clean slug, and descriptive image alt text.
  - Confirm all planned internal links point to live canonical URLs with natural anchor text.

### Step 5: Issue Pass/Hold QA Verdict
  - Log all P0 (blockers: false claim, broken link, compliance risk) and P1 (polish: clarity, formatting) items with exact line fixes.
  - Mark draft `APPROVED FOR PUBLISH` only when zero P0 blockers remain.

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Primary Source Rule: Link to the original study, official docs, or government/standards body whenever possible.
- Zero-Hallucination Gate: Any statistic or quote without a verified source must be removed or replaced before publish.
- Publish Gate: 0 P0 blockers = Approved; >= 1 P0 blocker = Hold for Revision.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Publishing AI-generated citations or statistics that look plausible but link to 404 pages or unrelated articles.
- [!] Citing a 2019 stat as current industry reality in a fast-moving market.
- [!] Passing a draft on grammar alone while ignoring broken internal links or missing alt text.

### Verification Checklist
- [ ] Claim-by-claim Fact Verification Log (Claim | Source | Status: Verified / Needs Fix / Removed).
- [ ] Link, Originality, and Brand-Voice QA report.
- [ ] On-page SEO metadata and accessibility pre-flight check.
- [ ] Final Publish Gate verdict (`APPROVED` or `HOLD` with required fixes).
