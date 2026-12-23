# install.ps1 -- install project-harness-skill into an agent skills directory.
# Downloads the packaged archive from the latest GitHub Release (no git needed).
# Run from PowerShell:
#   irm https://raw.githubusercontent.com/zerokkkk/project-harness-skill/main/install.ps1 | iex
# Optional: set $env:PROJECT_HARNESS_INSTALL_DIR to a skills directory to override
# the default (~/.codex/skills). This skill is agent-agnostic; other agents just
# point the variable at their own skills location.
$ErrorActionPreference = 'Stop'

$repo   = 'zerokkkk/project-harness-skill'
$name   = 'project-harness-skill'
$asset  = "$name.zip"
$skillsDir = if ($env:PROJECT_HARNESS_INSTALL_DIR) {
  $env:PROJECT_HARNESS_INSTALL_DIR
} else {
  Join-Path $HOME '.codex\skills'
}

$release = Invoke-RestMethod "https://api.github.com/repos/$repo/releases/latest"
$a = $release.assets | Where-Object { $_.name -eq $asset } | Select-Object -First 1
if (-not $a) { throw "No '$asset' asset found in the latest release." }

$tmp = Join-Path ([IO.Path]::GetTempPath()) ("project-harness-" + [guid]::NewGuid())
$null = New-Item -ItemType Directory -Path $tmp
try {
  $zip = Join-Path $tmp $asset
  Write-Host "Downloading $($release.tag_name) $asset"
  Invoke-WebRequest $a.browser_download_url -OutFile $zip

  $sum = $release.assets | Where-Object { $_.name -eq ($asset + '.sha256') } | Select-Object -First 1
  if (-not $sum) { throw "Missing checksum asset ($asset.sha256)." }
  Invoke-WebRequest $sum.browser_download_url -OutFile "$zip.sha256"
  $expected = ((Get-Content "$zip.sha256" -Raw).Trim() -split '\s+')[0]
  if ((Get-FileHash $zip -Algorithm SHA256).Hash -ne $expected) { throw 'Checksum mismatch' }

  Expand-Archive -Path $zip -DestinationPath $tmp -Force

  New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null
  $dest = Join-Path $skillsDir $name
  if (Test-Path $dest) {
    Write-Host "Replacing existing install at $dest"
    [System.IO.Directory]::Delete($dest, $true)
  }
  Move-Item (Join-Path $tmp $name) $dest
  Write-Host "Installed $name to $dest"
} finally {
  try { [System.IO.Directory]::Delete($tmp, $true) } catch { }
}

Write-Host "Done. Point your project's AGENTS.md/CLAUDE.md at @project-harness-skill."