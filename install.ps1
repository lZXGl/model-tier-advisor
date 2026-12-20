param(
    [string]$TargetDir = ''
)

$ErrorActionPreference = 'Stop'

$RepoUrl = 'https://raw.githubusercontent.com/lZXGl/model-tier-advisor/main/SKILL.md'
$SkillName = 'model-tier-advisor'
$LocalSkill = if ($PSScriptRoot) { Join-Path $PSScriptRoot 'SKILL.md' } else { $null }

$Targets = @()
if ($TargetDir) {
    $Targets += Join-Path $TargetDir "skills\$SkillName"
} else {
    $Bases = @(
        (Join-Path $HOME '.gemini\config'),
        (Join-Path $HOME '.claude'),
        (Join-Path $HOME '.codex'),
        (Join-Path $HOME '.opencode'),
        (Join-Path $HOME '.agents')
    )
    foreach ($Base in $Bases) {
        if (Test-Path -LiteralPath $Base -PathType Container) {
            $Targets += Join-Path $Base "skills\$SkillName"
        }
    }
    if ($Targets.Count -eq 0) {
        $Targets += Join-Path $HOME ".agents\skills\$SkillName"
    }
}

$TempFile = $null
try {
    if ($LocalSkill -and (Test-Path -LiteralPath $LocalSkill -PathType Leaf)) {
        $SourceFile = $LocalSkill
    } else {
        $TempFile = Join-Path ([System.IO.Path]::GetTempPath()) ("$SkillName-" + [System.Guid]::NewGuid().ToString('N') + '.md')
        Invoke-WebRequest -Uri $RepoUrl -OutFile $TempFile -UseBasicParsing
        $SourceFile = $TempFile
    }

    foreach ($Dest in $Targets) {
        New-Item -ItemType Directory -Path $Dest -Force | Out-Null
        $DestFile = Join-Path $Dest 'SKILL.md'
        Copy-Item -LiteralPath $SourceFile -Destination $DestFile -Force
        Write-Host "Installed: $DestFile"
    }
} finally {
    if ($TempFile -and (Test-Path -LiteralPath $TempFile)) {
        Remove-Item -LiteralPath $TempFile -Force
    }
}

Write-Host 'Next: ask your agent to discover your live available models and thinking levels and configure model-tier-advisor.'
Write-Host 'Prompt: Discover my live available models and thinking levels and configure model-tier-advisor'
