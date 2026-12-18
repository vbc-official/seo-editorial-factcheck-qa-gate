#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="325"
SKILL_SLUG="seo-editorial-factcheck-qa-gate"
REPO_URL="https://github.com/vbc-official/seo-editorial-factcheck-qa-gate.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Draft Manuscript & Metadata" "Full article/page draft, title tag, meta description, URL slug, and image alt text."
  printf '  - %s: %s\n' "Source Links & Internal Data" "List of cited URLs, internal benchmark sheets, or SME review notes."
  printf '  - %s: %s\n' "Brand & Compliance Rules" "Brand voice blacklist, trademark/legal disclaimers, and YMYL/regulatory constraints."
  printf '  - %s: %s\n' "Content Brief (if applicable)" "Original brief to verify intent match, required headings, and internal links."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Claim-by-claim Fact Verification Log (Claim | Source | Status: Verified / Needs Fix / Removed)."
  printf '%s\n' "2. [ ] Link, Originality, and Brand-Voice QA report."
  printf '%s\n' "3. [ ] On-page SEO metadata and accessibility pre-flight check."
  printf '%s\n' "4. [ ] Final Publish Gate verdict (`APPROVED` or `HOLD` with required fixes)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
