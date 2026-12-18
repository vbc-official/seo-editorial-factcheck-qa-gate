# Pre-Publish Editorial QA, Plagiarism Check, and Fact Verification (Kiểm duyệt biên tập, kiểm tra đạo văn và xác minh dữ kiện trước xuất bản)

> **Category / Danh mục:** SEO, Content & Copywriting | **Repository:** `vbc-official/seo-editorial-factcheck-qa-gate` | **License:** MIT

- **EN:** Runs a rigorous pre-publish quality gate verifying factual claims, primary sources, statistics, originality, broken links, SEO metadata, and compliance before content goes live.
- **VI:** **Kiểm duyệt biên tập, kiểm tra đạo văn và xác minh dữ kiện trước xuất bản** - Vận hành cổng kiểm soát chất lượng nghiêm ngặt trước khi xuất bản nhằm xác minh dữ kiện, nguồn gốc, số liệu, tính nguyên bản, liên kết lỗi, thẻ SEO và tuân thủ quy định.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Pre-Publish Editorial QA, Plagiarism Check, and Fact Verification** (**Kiểm duyệt biên tập, kiểm tra đạo văn và xác minh dữ kiện trước xuất bản**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Performing final editorial QA on human-written or AI-assisted drafts prior to CMS publication.
- Reviewing high-stakes YMYL (Your Money Your Life), legal, financial, medical, or technical documentation.
- Eliminating hallucinated statistics, dead citations, or unverified competitor claims from content pipelines.
- Standardizing a sign-off gate across editors, writers, and SEO managers.

**Sample Prompts (EN / VI):**
- *"Use `seo-editorial-factcheck-qa-gate` to execute Pre-Publish Editorial QA, Plagiarism Check, and Fact Verification for my current project."*
- *"Áp dụng skill `seo-editorial-factcheck-qa-gate` (Kiểm duyệt biên tập, kiểm tra đạo văn và xác minh dữ kiện trước xuất bản) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Pre-Publish Editorial QA, Plagiarism Check, and Fact Verification."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Zero unverified numbers: every statistic, date, quote, and benchmark must trace directly to an inspected primary source.
- Never trust AI-recalled URLs, study titles, or quotes without opening and verifying the live source.
- Separate verified facts from editorial opinions or estimates using explicit attribution ('According to [Source, Year]...' or 'In our internal test...').
- A pre-publish gate blocks shipping until all P0 accuracy, legal, and technical SEO checks pass.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Draft Manuscript & Metadata** | Full article/page draft, title tag, meta description, URL slug, and image alt text. |
| **Source Links & Internal Data** | List of cited URLs, internal benchmark sheets, or SME review notes. |
| **Brand & Compliance Rules** | Brand voice blacklist, trademark/legal disclaimers, and YMYL/regulatory constraints. |
| **Content Brief (if applicable)** | Original brief to verify intent match, required headings, and internal links. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Draft Manuscript & Metadata": "<Full article/page draft, title tag, meta descrip>",
  "Source Links & Internal Data": "<List of cited URLs, internal benchmark sheets, o>",
  "Brand & Compliance Rules": "<Brand voice blacklist, trademark/legal disclaime>",
  "Content Brief (if applicable)": "<Original brief to verify intent match, required >"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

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

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Primary Source Rule: Link to the original study, official docs, or government/standards body whenever possible.
- Zero-Hallucination Gate: Any statistic or quote without a verified source must be removed or replaced before publish.
- Publish Gate: 0 P0 blockers = Approved; >= 1 P0 blocker = Hold for Revision.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Publishing AI-generated citations or statistics that look plausible but link to 404 pages or unrelated articles.
- [!] Citing a 2019 stat as current industry reality in a fast-moving market.
- [!] Passing a draft on grammar alone while ignoring broken internal links or missing alt text.

### Verification Checklist
- [ ] Claim-by-claim Fact Verification Log (Claim | Source | Status: Verified / Needs Fix / Removed).
- [ ] Link, Originality, and Brand-Voice QA report.
- [ ] On-page SEO metadata and accessibility pre-flight check.
- [ ] Final Publish Gate verdict (`APPROVED` or `HOLD` with required fixes).

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/seo-editorial-factcheck-qa-gate.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\seo-editorial-factcheck-qa-gate` (Windows) or `~/.gemini/config/plugins/seo-editorial-factcheck-qa-gate` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/seo-editorial-factcheck-qa-gate/` into `.agents/skills/seo-editorial-factcheck-qa-gate` or `.claude/skills/seo-editorial-factcheck-qa-gate`.

### Repository Layout / Cấu trúc tệp
```text
seo-editorial-factcheck-qa-gate/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/seo-editorial-factcheck-qa-gate/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
