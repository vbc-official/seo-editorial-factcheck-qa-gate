<#
.SYNOPSIS
PowerShell runner for standalone skill repository seo-editorial-factcheck-qa-gate.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/seo-editorial-factcheck-qa-gate'
)

$ErrorActionPreference = 'Stop'
$SkillId = '325'
$SkillSlug = 'seo-editorial-factcheck-qa-gate'
$RepoUrl = 'https://github.com/vbc-official/seo-editorial-factcheck-qa-gate.git'

$RequiredInputs = @(
    @{ Field = 'Draft Manuscript & Metadata'; Detail = 'Full article/page draft, title tag, meta description, URL slug, and image alt text.' },
    @{ Field = 'Source Links & Internal Data'; Detail = 'List of cited URLs, internal benchmark sheets, or SME review notes.' },
    @{ Field = 'Brand & Compliance Rules'; Detail = 'Brand voice blacklist, trademark/legal disclaimers, and YMYL/regulatory constraints.' },
    @{ Field = 'Content Brief (if applicable)'; Detail = 'Original brief to verify intent match, required headings, and internal links.' }
)
$Checklist = @(
    'Claim-by-claim Fact Verification Log (Claim | Source | Status: Verified / Needs Fix / Removed).',
    'Link, Originality, and Brand-Voice QA report.',
    'On-page SEO metadata and accessibility pre-flight check.',
    'Final Publish Gate verdict (`APPROVED` or `HOLD` with required fixes).'
)

$WorkflowSteps = @(
    @{ Step = 'Audit Every Factual Claim and Statistic'; Actions = @('Extract all numbers, percentages, dates, pricing figures, legal/compliance statements, and attributed quotes into a verification table.', 'Cross-check each claim against its primary source; flag or remove any unverified, outdated (> 2 years where freshness matters), or hallucinated claim.') },
    @{ Step = 'Verify Citations, Links, and Originality'; Actions = @('Confirm every external link resolves (200 OK), goes to the primary source (not a secondary blog quoting a blog), and supports the exact claim made.', 'Check for accidental close paraphrasing/plagiarism against source material and ensure proper attribution.') },
    @{ Step = 'Check Brand Voice and Anti-AI Hygiene'; Actions = @('Scan for banned clichés, repetitive AI sentence cadence, and unsupported superlatives (''best'', ''#1'', ''guaranteed'').', 'Verify consistent spelling, capitalization, and punctuation (standard ASCII hyphens, zero em-dashes).') },
    @{ Step = 'Validate On-Page SEO & Accessibility Elements'; Actions = @('Verify single H1, logical H2/H3 nesting, title tag (<= 60 chars), meta description (<= 155 chars), clean slug, and descriptive image alt text.', 'Confirm all planned internal links point to live canonical URLs with natural anchor text.') },
    @{ Step = 'Issue Pass/Hold QA Verdict'; Actions = @('Log all P0 (blockers: false claim, broken link, compliance risk) and P1 (polish: clarity, formatting) items with exact line fixes.', 'Mark draft `APPROVED FOR PUBLISH` only when zero P0 blockers remain.') }
)
$Rules = @(
    'Primary Source Rule: Link to the original study, official docs, or government/standards body whenever possible.',
    'Zero-Hallucination Gate: Any statistic or quote without a verified source must be removed or replaced before publish.',
    'Publish Gate: 0 P0 blockers = Approved; >= 1 P0 blocker = Hold for Revision.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Pre-Publish Editorial QA, Plagiarism Check, and Fact Verification'
            Category = 'SEO, Content & Copywriting'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
