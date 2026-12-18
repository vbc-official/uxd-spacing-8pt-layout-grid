<#
.SYNOPSIS
PowerShell runner for standalone skill repository uxd-spacing-8pt-layout-grid.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/uxd-spacing-8pt-layout-grid'
)

$ErrorActionPreference = 'Stop'
$SkillId = '279'
$SkillSlug = 'uxd-spacing-8pt-layout-grid'
$RepoUrl = 'https://github.com/vbc-official/uxd-spacing-8pt-layout-grid.git'

$RequiredInputs = @(
    @{ Field = 'Target Breakpoints'; Detail = 'Device widths supported (e.g., 360px mobile, 768px tablet, 1024px laptop, 1280px/1440px desktop).' },
    @{ Field = 'Navigation Chrome'; Detail = 'Presence of persistent sidebars, top bars, or collapsible drawers affecting available content width.' },
    @{ Field = 'Density Profile'; Detail = 'Whether the product is spacious/marketing-oriented or compact/enterprise.' },
    @{ Field = 'Max Content Width'; Detail = 'Maximum container width (e.g., 1200px, 1280px, or fluid) and outer page gutter rules.' }
)
$Checklist = @(
    '8pt spacing scale token table with usage guidance for micro, component, and layout tiers.',
    'Responsive grid specification (columns, gutters, outer margins, max-width) for all breakpoints.',
    'Card and form spacing anatomy diagrams showing inner vs. outer proximity ratios.',
    'Layout audit confirming zero horizontal scrollbars and consistent 4px/8px alignment.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Consistent 8pt Spacing Scales, Breakpoints, and Visual Rhythm'
            Category = 'UI/UX & Design Systems'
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
