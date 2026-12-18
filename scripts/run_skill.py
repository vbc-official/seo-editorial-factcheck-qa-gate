#!/usr/bin/env python3
"""Python runner and input validator for seo-editorial-factcheck-qa-gate."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
