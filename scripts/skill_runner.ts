import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
  "id": "325",
  "slug": "seo-editorial-factcheck-qa-gate",
  "title": "Pre-Publish Editorial QA, Plagiarism Check, and Fact Verification",
  "description": "Runs a rigorous pre-publish quality gate verifying factual claims, primary sources, statistics, originality, broken links, SEO metadata, and compliance before content goes live.",
  "category": "SEO, Content & Copywriting",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Draft Manuscript & Metadata",
      "detail": "Full article/page draft, title tag, meta description, URL slug, and image alt text."
    },
    {
      "field": "Source Links & Internal Data",
      "detail": "List of cited URLs, internal benchmark sheets, or SME review notes."
    },
    {
      "field": "Brand & Compliance Rules",
      "detail": "Brand voice blacklist, trademark/legal disclaimers, and YMYL/regulatory constraints."
    },
    {
      "field": "Content Brief (if applicable)",
      "detail": "Original brief to verify intent match, required headings, and internal links."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Audit Every Factual Claim and Statistic",
      "actions": [
        "Extract all numbers, percentages, dates, pricing figures, legal/compliance statements, and attributed quotes into a verification table.",
        "Cross-check each claim against its primary source; flag or remove any unverified, outdated (> 2 years where freshness matters), or hallucinated claim."
      ]
    },
    {
      "stepTitle": "Verify Citations, Links, and Originality",
      "actions": [
        "Confirm every external link resolves (200 OK), goes to the primary source (not a secondary blog quoting a blog), and supports the exact claim made.",
        "Check for accidental close paraphrasing/plagiarism against source material and ensure proper attribution."
      ]
    },
    {
      "stepTitle": "Check Brand Voice and Anti-AI Hygiene",
      "actions": [
        "Scan for banned clichés, repetitive AI sentence cadence, and unsupported superlatives ('best', '#1', 'guaranteed').",
        "Verify consistent spelling, capitalization, and punctuation (standard ASCII hyphens, zero em-dashes)."
      ]
    },
    {
      "stepTitle": "Validate On-Page SEO & Accessibility Elements",
      "actions": [
        "Verify single H1, logical H2/H3 nesting, title tag (<= 60 chars), meta description (<= 155 chars), clean slug, and descriptive image alt text.",
        "Confirm all planned internal links point to live canonical URLs with natural anchor text."
      ]
    },
    {
      "stepTitle": "Issue Pass/Hold QA Verdict",
      "actions": [
        "Log all P0 (blockers: false claim, broken link, compliance risk) and P1 (polish: clarity, formatting) items with exact line fixes.",
        "Mark draft `APPROVED FOR PUBLISH` only when zero P0 blockers remain."
      ]
    }
  ],
  "rules": [
    "Primary Source Rule: Link to the original study, official docs, or government/standards body whenever possible.",
    "Zero-Hallucination Gate: Any statistic or quote without a verified source must be removed or replaced before publish.",
    "Publish Gate: 0 P0 blockers = Approved; >= 1 P0 blocker = Hold for Revision."
  ],
  "pitfalls": [
    "Publishing AI-generated citations or statistics that look plausible but link to 404 pages or unrelated articles.",
    "Citing a 2019 stat as current industry reality in a fast-moving market.",
    "Passing a draft on grammar alone while ignoring broken internal links or missing alt text."
  ],
  "checklist": [
    "Claim-by-claim Fact Verification Log (Claim | Source | Status: Verified / Needs Fix / Removed).",
    "Link, Originality, and Brand-Voice QA report.",
    "On-page SEO metadata and accessibility pre-flight check.",
    "Final Publish Gate verdict (`APPROVED` or `HOLD` with required fixes)."
  ]
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
