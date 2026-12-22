#!/usr/bin/env pwsh
# Verify data/repos.json, README table, skills cards and the xlsx index against each other,
# then re-check live GitHub metadata (license / archived / star drift).

param(
    [string]$GhExe = 'E:\tools\gh\bin\gh.exe',
    [switch]$SkipLive
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$entries = Get-Content (Join-Path $root 'data/repos.json') -Raw | ConvertFrom-Json
$readme = Get-Content (Join-Path $root 'README.md') -Raw
$errors = @()
$warnings = @()

# 1. Data integrity
if ($entries.Count -lt 50) { $errors += "Entry count is $($entries.Count), expected >= 50." }
$dupes = $entries | Group-Object repo | Where-Object Count -gt 1
foreach ($d in $dupes) { $errors += "Duplicate repo: $($d.Name)" }
foreach ($e in $entries) {
    if ([string]::IsNullOrWhiteSpace($e.license)) { $errors += "Empty license: $($e.repo)" }
    if ($e.stars -isnot [int] -and $e.stars -isnot [long]) { $errors += "Non-numeric stars: $($e.repo)" }
    if ($e.stars -lt 3000) { $errors += "Stars below threshold: $($e.repo) ($($e.stars))" }
    if ($e.archived) { $errors += "Archived repo included: $($e.repo)" }
}

# 2. README per-category tables
$tableRows = @($readme -split "`r?`n" | Where-Object { $_ -match '^\|\s*\[[^\]]+\]' })
if ($tableRows.Count -ne $entries.Count) { $errors += "README tables have $($tableRows.Count) project rows, data has $($entries.Count)." }
$tableRepos = @()
foreach ($row in $tableRows) {
    $m = [regex]::Match($row, 'https://github\.com/([^)>]+)')
    if ($m.Success) { $tableRepos += $m.Groups[1].Value }
}
$tableUnique = @($tableRepos | Sort-Object -Unique)
if ($tableUnique.Count -ne $entries.Count) { $errors += "README table unique repos: $($tableUnique.Count), expected $($entries.Count)." }
$dataRepos = @($entries.repo | Sort-Object -Unique)
$missing = @($dataRepos | Where-Object { $tableUnique -notcontains $_ })
$extra = @($tableUnique | Where-Object { $dataRepos -notcontains $_ })
if ($missing.Count) { $errors += "README table missing: $($missing -join ', ')" }
if ($extra.Count) { $errors += "README table has unknown repos: $($extra -join ', ')" }

foreach ($e in $entries) {
    $row = $tableRows | Where-Object { $_ -match [regex]::Escape($e.url) } | Select-Object -First 1
    if (-not $row) { $errors += "README row missing: $($e.repo)"; continue }
    if ($row -notmatch "\|\s*$([regex]::Escape($e.stars.ToString('N0')))\s*\|") { $errors += "README star mismatch: $($e.repo)" }
    if ($row -notmatch "\|\s*$([regex]::Escape($e.license))\s*\|$") { $errors += "README license mismatch: $($e.repo)" }
}

# 3. README structure and credits
if ($readme -match '\*\*作者致谢：\*\*' -or $readme -match '\*\*为什么值得看：\*\*') {
    $errors += 'README still contains the old per-entry thank-you or rationale block.'
}
$sectionCount = @($readme -split "`r?`n" | Where-Object { $_ -match '^## ' }).Count
if ($sectionCount -lt 14) { $errors += "README has only $sectionCount level-2 sections, expected 12 categories plus credits and disclaimer." }
$creditsSection = ($readme -split '## 致谢开源作者')[1]
if (-not $creditsSection) { $errors += 'README is missing the credits section.' }
else {
    $creditsSection = ($creditsSection -split '## 免责声明')[0]
    $creditLines = @($creditsSection -split "`r?`n" | Where-Object { $_ -match '^- \[@' })
    $uniqueAuthorNames = @($entries.author | Sort-Object -Unique)
    if ($creditLines.Count -ne $uniqueAuthorNames.Count) { $errors += "Credits have $($creditLines.Count) lines, expected $($uniqueAuthorNames.Count) authors." }
    foreach ($author in $uniqueAuthorNames) {
        $line = $creditLines | Where-Object { $_ -match "^[-] [\[]@$([regex]::Escape($author))\]" } | Select-Object -First 1
        if (-not $line) { $errors += "Credits missing author: $author"; continue }
        $projects = @($entries | Where-Object { $_.author -eq $author } | ForEach-Object { $_.name })
        foreach ($p in $projects) {
            if ($line -notmatch [regex]::Escape($p)) { $errors += "Credits line for $author missing project: $p" }
        }
    }
}

# 4. Cards
$cards = @(Get-ChildItem (Join-Path $root 'skills') -Filter '*.md' -File)
if ($cards.Count -ne $entries.Count) { $errors += "skills/ has $($cards.Count) cards, expected $($entries.Count)." }
foreach ($e in $entries) {
    $cardPath = Join-Path $root "skills/$($e.slug).md"
    if (-not (Test-Path $cardPath)) { $errors += "Missing card: $($e.slug).md"; continue }
    $card = Get-Content $cardPath -Raw
    if ($card -notmatch [regex]::Escape($e.url)) { $errors += "Card missing repo URL: $($e.slug).md" }
    if ($card -notmatch [regex]::Escape($e.license)) { $errors += "Card missing license: $($e.slug).md" }
    if ($card -notmatch [regex]::Escape($e.stars.ToString('N0'))) { $errors += "Card star mismatch: $($e.slug).md" }
}

# 5. Original Agent Skills
function Test-SkillName {
    param([string]$Name)
    if ([string]::IsNullOrWhiteSpace($Name) -or $Name.Length -gt 64) { return $false }
    if ($Name.StartsWith('-') -or $Name.EndsWith('-') -or $Name.Contains('--')) { return $false }
    foreach ($char in $Name.ToCharArray()) {
        $code = [int]$char
        $isLower = $code -ge 97 -and $code -le 122
        $isDigit = $code -ge 48 -and $code -le 57
        if (-not $isLower -and -not $isDigit -and $char -ne '-') { return $false }
    }
    return $true
}

function Get-MarkdownTargets {
    param([string]$Text)
    $targets = @()
    $cursor = 0
    while ($cursor -lt $Text.Length) {
        $labelEnd = $Text.IndexOf('](', $cursor)
        if ($labelEnd -lt 0) { break }
        $targetStart = $labelEnd + 2
        $targetEnd = $Text.IndexOf(')', $targetStart)
        if ($targetEnd -lt 0) { break }
        $target = $Text.Substring($targetStart, $targetEnd - $targetStart).Trim()
        if ($target.Length) { $targets += $target }
        $cursor = $targetEnd + 1
    }
    return $targets
}

$skillFiles = @(Get-ChildItem (Join-Path $root 'skills') -Filter 'SKILL.md' -File -Recurse)
$originalSkillPath = Join-Path $root 'skills/frontend-design/SKILL.md'
if (-not (Test-Path $originalSkillPath -PathType Leaf)) { $errors += 'Missing original Skill: skills/frontend-design/SKILL.md' }
if ($skillFiles.Count -lt 1) { $errors += 'No nested Agent Skill found under skills/.' }
if (-not $readme.Contains('## 原创前端设计 Skill')) { $errors += 'README is missing the original Skill section.' }
if (-not $readme.Contains('skills/frontend-design/SKILL.md')) { $errors += 'README does not link to the original Skill.' }
if (-not (Test-Path (Join-Path $root 'THIRD_PARTY_NOTICES.md') -PathType Leaf)) { $errors += 'THIRD_PARTY_NOTICES.md is missing.' }

$requiredOriginalFiles = @(
    'references/intake.md',
    'references/web-design.md',
    'references/web-components.md',
    'references/mobile-design.md',
    'references/mobile-components.md',
    'references/desktop-design.md',
    'references/desktop-controls.md',
    'references/direction.md',
    'references/foundations.md',
    'references/principles.md',
    'references/design-documents.md',
    'references/quality.md',
    'references/sources.md',
    'references/media.md',
    'assets/DESIGN.web.example.md',
    'assets/DESIGN.mobile.example.md',
    'assets/DESIGN.desktop.example.md'
)
$originalSkillDir = Join-Path $root 'skills/frontend-design'
foreach ($relative in $requiredOriginalFiles) {
    $requiredPath = Join-Path $originalSkillDir $relative
    if (-not (Test-Path $requiredPath -PathType Leaf)) { $errors += "Original Skill file missing: $relative" }
    elseif ((Get-Item $requiredPath).Length -eq 0) { $errors += "Original Skill file is empty: $relative" }
}

$rootFullPath = [IO.Path]::GetFullPath($root).TrimEnd([IO.Path]::DirectorySeparatorChar)
$rootPrefix = $rootFullPath + [IO.Path]::DirectorySeparatorChar
foreach ($skillFile in $skillFiles) {
    $lines = @(Get-Content $skillFile.FullName)
    $content = Get-Content $skillFile.FullName -Raw
    if ($content.Contains('[TODO:')) { $errors += "Unfinished Skill scaffold: $($skillFile.FullName)" }
    if ($lines.Count -lt 4 -or $lines[0] -ne '---') {
        $errors += "Skill frontmatter is missing: $($skillFile.FullName)"
        continue
    }
    $frontmatterEnd = -1
    for ($i = 1; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -eq '---') { $frontmatterEnd = $i; break }
    }
    if ($frontmatterEnd -lt 1) {
        $errors += "Skill frontmatter is not closed: $($skillFile.FullName)"
        continue
    }
    $frontmatter = @($lines[1..($frontmatterEnd - 1)])
    $nameLine = $frontmatter | Where-Object { $_.StartsWith('name: ') } | Select-Object -First 1
    $descriptionLine = $frontmatter | Where-Object { $_.StartsWith('description: ') } | Select-Object -First 1
    if (-not $nameLine) { $errors += "Skill name is missing: $($skillFile.FullName)" }
    else {
        $name = $nameLine.Substring('name: '.Length).Trim()
        if (-not (Test-SkillName $name)) { $errors += "Invalid Skill name: $name" }
        if ($name -cne $skillFile.Directory.Name) { $errors += "Skill name/directory mismatch: $name vs $($skillFile.Directory.Name)" }
    }
    if (-not $descriptionLine) { $errors += "Skill description is missing: $($skillFile.FullName)" }
    else {
        $description = $descriptionLine.Substring('description: '.Length).Trim()
        if (-not $description.Length -or $description.Length -gt 1024) { $errors += "Skill description length is invalid: $($skillFile.FullName)" }
    }

    $skillMarkdown = @(Get-ChildItem $skillFile.Directory.FullName -Filter '*.md' -File -Recurse)
    foreach ($markdown in $skillMarkdown) {
        $markdownText = Get-Content $markdown.FullName -Raw
        foreach ($target in (Get-MarkdownTargets $markdownText)) {
            if ($target.StartsWith('http://') -or $target.StartsWith('https://') -or $target.StartsWith('mailto:') -or $target.StartsWith('#')) { continue }
            if ($target.Contains('://')) { continue }
            $localTarget = $target.Split('#')[0].Split('?')[0].Trim()
            if (-not $localTarget) { continue }
            if ($localTarget.StartsWith('<') -and $localTarget.EndsWith('>')) { $localTarget = $localTarget.Substring(1, $localTarget.Length - 2) }
            $localTarget = [Uri]::UnescapeDataString($localTarget)
            $destination = [IO.Path]::GetFullPath((Join-Path $markdown.Directory.FullName $localTarget))
            if ($destination -cne $rootFullPath -and -not $destination.StartsWith($rootPrefix, [StringComparison]::OrdinalIgnoreCase)) {
                $errors += "Skill link escapes repository: $($markdown.FullName) -> $target"
                continue
            }
            if (-not (Test-Path $destination -PathType Leaf)) { $errors += "Broken local Skill link: $($markdown.FullName) -> $target" }
        }
    }
}

# 6. xlsx
$xlsxPath = Join-Path $root '目录索引.xlsx'
if (-not (Test-Path $xlsxPath)) { $errors += '目录索引.xlsx is missing.' }
else {
    $nodeScript = @'
const ExcelJS = require('exceljs');
const wb = new ExcelJS.Workbook();
wb.xlsx.readFile(process.argv[1]).then(() => {
  const ws = wb.worksheets[0];
  const headers = ws.getRow(1).values.slice(1);
  console.log(JSON.stringify({ rows: ws.rowCount - 1, headers }));
}).catch((e) => { console.error(e.message); process.exit(1); });
'@
    $xlsxJson = node -e $nodeScript $xlsxPath 2>&1
    if ($LASTEXITCODE -ne 0) { $errors += "xlsx read failed: $xlsxJson" }
    else {
        $x = $xlsxJson | ConvertFrom-Json
        if ($x.rows -ne $entries.Count) { $errors += "xlsx has $($x.rows) rows, expected $($entries.Count)." }
        $expectedHeaders = @('序号','名称','仓库','类别','Star','许可证','适用场景','作者链接','数据日期')
        if (($x.headers -join '|') -ne ($expectedHeaders -join '|')) { $errors += "xlsx headers mismatch: $($x.headers -join ', ')" }
    }
}

# 7. Live GitHub metadata
if (-not $SkipLive) {
    foreach ($e in $entries) {
        $jq = '{stars: .stargazers_count, license: .license.spdx_id, archived: .archived}'
        $raw = $null
        for ($attempt = 1; $attempt -le 2; $attempt++) {
            $raw = & $GhExe api "repos/$($e.repo)" --jq $jq 2>&1
            if ($LASTEXITCODE -eq 0) { break }
            Start-Sleep -Seconds 2
        }
        if ($LASTEXITCODE -ne 0) { $warnings += "Live check failed for $($e.repo)"; continue }
        $live = $raw | ConvertFrom-Json
        if ($live.archived) { $errors += "Repo is now archived: $($e.repo)" }
        if ($live.license -and $live.license -ne 'NOASSERTION' -and $live.license -ne $e.license) {
            $errors += "License changed: $($e.repo) $($e.license) -> $($live.license)"
        }
        if ($live.stars -ne $e.stars) {
            $warnings += "Star drift: $($e.repo) $($e.stars) -> $($live.stars)"
        }
    }
}

Write-Host "Entries: $($entries.Count) | Categories: $(@($entries.category | Sort-Object -Unique).Count) | Cards: $($cards.Count) | Agent Skills: $($skillFiles.Count)"
if ($warnings.Count) {
    Write-Host "Warnings ($($warnings.Count)):"
    $warnings | ForEach-Object { Write-Host "  - $_" }
}
if ($errors.Count) {
    Write-Host "FAILED ($($errors.Count) errors):"
    $errors | ForEach-Object { Write-Host "  - $_" }
    exit 1
}
Write-Host 'PASS: README, data, cards, Agent Skills and xlsx are consistent.'
