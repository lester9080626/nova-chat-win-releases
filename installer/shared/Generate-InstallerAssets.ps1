param(
    [string]$WelcomePath = (Join-Path $PSScriptRoot "welcome.md"),
    [string]$EulaPath = (Join-Path $PSScriptRoot "eula.md"),
    [string]$IconPath = "",
    [string]$OutputDirectory = (Join-Path $PSScriptRoot "assets")
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Web

function Resolve-IconPath {
    param([string]$RequestedPath)

    if (-not [string]::IsNullOrWhiteSpace($RequestedPath)) {
        $full = [System.IO.Path]::GetFullPath($RequestedPath)
        if (Test-Path -LiteralPath $full) {
            return $full
        }
        throw "NovaAI.png not found at '$full'."
    }

    $candidates = @(
        (Join-Path $PSScriptRoot "..\..\WinFormsApp1\Assets\NovaAI.png"),
        (Join-Path $PSScriptRoot "..\..\WinFormsApp1\NovaAI.png")
    )

    foreach ($candidate in $candidates) {
        $full = [System.IO.Path]::GetFullPath($candidate)
        if (Test-Path -LiteralPath $full) {
            return $full
        }
    }

    throw "Could not locate NovaAI.png in expected WinFormsApp1 paths."
}

function Assert-LegalHygiene {
    param(
        [string]$Content,
        [string]$Label
    )

    $forbiddenPatterns = @(
        'ACTION REQUIRED',
        'VERIFY WITH LEGAL COUNSEL',
        '\[TODO',
        '\[ACTION',
        '\[INSERT',
        '\[PLACEHOLDER'
    )

    foreach ($pattern in $forbiddenPatterns) {
        if ($Content -match $pattern) {
            throw "Legal hygiene check failed for '$Label': matched forbidden pattern '$pattern'."
        }
    }
}

function Convert-MarkdownToPlainText {
    param([string]$Markdown)

    $lines = $Markdown -split "\r?\n"
    $output = New-Object System.Collections.Generic.List[string]

    foreach ($rawLine in $lines) {
        $line = $rawLine.TrimEnd()

        if ($line -match '^#\s+(.+)$') {
            $title = $Matches[1].Trim()
            $output.Add($title.ToUpperInvariant())
            $output.Add(("=" * [Math]::Min($title.Length, 68)))
            continue
        }

        if ($line -match '^##\s+(.+)$') {
            $heading = $Matches[1].Trim()
            $output.Add($heading)
            $output.Add(("-" * [Math]::Min($heading.Length, 68)))
            continue
        }

        if ($line -match '^###\s+(.+)$') {
            $output.Add($Matches[1].Trim())
            continue
        }

        if ($line -match '^\-\s+(.+)$') {
            $output.Add("  * " + $Matches[1].Trim())
            continue
        }

        $output.Add($line)
    }

    $joined = ($output -join "`r`n").Trim() + "`r`n"
    return $joined
}

function Format-InlineHtml {
    param([string]$Text)

    $encoded = [System.Web.HttpUtility]::HtmlEncode($Text)

    # Auto-link https:// URLs while keeping trailing sentence punctuation outside the anchor.
    $urlRegex = [regex]'(https://[^\s<>"''`]+)'
    $linked = $urlRegex.Replace($encoded, {
        param($match)
        $rawUrl = $match.Value
        $trailing = ""
        while ($rawUrl.Length -gt 0 -and ($rawUrl.EndsWith(".") -or $rawUrl.EndsWith(",") -or $rawUrl.EndsWith(";") -or $rawUrl.EndsWith(")") -or $rawUrl.EndsWith(":"))) {
            $trailing = $rawUrl.Substring($rawUrl.Length - 1) + $trailing
            $rawUrl = $rawUrl.Substring(0, $rawUrl.Length - 1)
        }
        return "<a href=`"$rawUrl`">$rawUrl</a>$trailing"
    })

    return $linked
}

function Convert-MarkdownToHtmlBody {
    param(
        [string]$Markdown,
        [switch]$HighlightListLeadIn
    )

    $lines = $Markdown -split "\r?\n"
    $sb = New-Object System.Text.StringBuilder
    $state = @{ InList = $false }
    $paragraphLines = New-Object System.Collections.Generic.List[string]

    $flushParagraph = {
        if ($paragraphLines.Count -gt 0) {
            $text = ($paragraphLines -join " ").Trim()
            if ($text.Length -gt 0) {
                if ($text -match '^(Published by VLT)$') {
                    [void]$sb.AppendLine("    <p class=`"subtitle`">$(Format-InlineHtml $text)</p>")
                }
                elseif ($text -match '^(Maintainer:|Website:|Full Privacy Policy:|Full Terms & Conditions:)') {
                    $colonIndex = $text.IndexOf(":")
                    $label = $text.Substring(0, $colonIndex + 1)
                    $rest = $text.Substring($colonIndex + 1).Trim()
                    [void]$sb.AppendLine("    <p class=`"meta`"><strong>$(Format-InlineHtml $label)</strong> $(Format-InlineHtml $rest)</p>")
                }
                else {
                    [void]$sb.AppendLine("    <p>$(Format-InlineHtml $text)</p>")
                }
            }
            $paragraphLines.Clear()
        }
    }

    $closeList = {
        if ($state.InList) {
            [void]$sb.AppendLine("    </ul>")
            $state.InList = $false
        }
    }

    foreach ($rawLine in $lines) {
        $line = $rawLine.Trim()

        if ([string]::IsNullOrWhiteSpace($line)) {
            & $flushParagraph
            & $closeList
            continue
        }

        if ($line -match '^#\s+(.+)$') {
            & $flushParagraph
            & $closeList
            [void]$sb.AppendLine("    <h1>$(Format-InlineHtml $Matches[1].Trim())</h1>")
            continue
        }

        if ($line -match '^##\s+(.+)$') {
            & $flushParagraph
            & $closeList
            [void]$sb.AppendLine("    <h2>$(Format-InlineHtml $Matches[1].Trim())</h2>")
            continue
        }

        if ($line -match '^###\s+(.+)$') {
            & $flushParagraph
            & $closeList
            [void]$sb.AppendLine("    <h3>$(Format-InlineHtml $Matches[1].Trim())</h3>")
            continue
        }

        if ($line -match '^\-\s+(.+)$') {
            & $flushParagraph
            if (-not $state.InList) {
                [void]$sb.AppendLine("    <ul>")
                $state.InList = $true
            }
            $itemText = $Matches[1].Trim()
            if ($HighlightListLeadIn -and $itemText -match '^([^:]{2,64}):\s+(.+)$') {
                $lead = Format-InlineHtml $Matches[1].Trim()
                $body = Format-InlineHtml $Matches[2].Trim()
                [void]$sb.AppendLine("      <li><strong>${lead}:</strong> $body</li>")
            }
            else {
                [void]$sb.AppendLine("      <li>$(Format-InlineHtml $itemText)</li>")
            }
            continue
        }

        & $closeList
        if ($line -match '^(Maintainer:|Website:)') {
            & $flushParagraph
            $paragraphLines.Add($line)
            & $flushParagraph
            continue
        }

        $paragraphLines.Add($line)
    }

    & $flushParagraph
    & $closeList

    $result = $sb.ToString().TrimEnd()
    $openUlCount = ([regex]::Matches($result, '<ul>')).Count
    $closeUlCount = ([regex]::Matches($result, '</ul>')).Count
    if ($openUlCount -ne $closeUlCount) {
        throw "Unbalanced <ul> tags in generated HTML ($openUlCount open vs $closeUlCount close)."
    }

    return $result
}

function New-InstallerHtmlDocument {
    param(
        [string]$Title,
        [string]$BodyHtml,
        [switch]$Compact
    )

    $fontSize = if ($Compact) { "12.5px" } else { "13.5px" }
    $headingSize = if ($Compact) { "17px" } else { "20px" }

    return @"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="color-scheme" content="light dark">
  <title>$([System.Web.HttpUtility]::HtmlEncode($Title))</title>
  <style>
    :root {
      color-scheme: light dark;
      --text: #1c1b29;
      --muted: #52506a;
      --accent: #5239c7;
      --border: rgba(82, 57, 199, 0.2);
      --card-bg: rgba(102, 76, 219, 0.06);
    }
    @media (prefers-color-scheme: dark) {
      :root {
        --text: #f2f1fa;
        --muted: #b7b5ce;
        --accent: #a88bff;
        --border: rgba(168, 139, 255, 0.24);
        --card-bg: rgba(168, 139, 255, 0.1);
      }
    }
    * {
      box-sizing: border-box;
    }
    body {
      margin: 0;
      padding: 16px 20px;
      font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", "Helvetica Neue", sans-serif;
      font-size: $fontSize;
      line-height: 1.55;
      color: var(--text);
      background: transparent;
      -webkit-font-smoothing: antialiased;
    }
    main {
      max-width: 640px;
    }
    h1 {
      margin: 0 0 6px;
      font-size: $headingSize;
      font-weight: 700;
      letter-spacing: -0.015em;
      color: var(--text);
    }
    h2 {
      margin: 18px 0 6px;
      padding-top: 10px;
      border-top: 1px solid var(--border);
      font-size: 13.5px;
      font-weight: 650;
      color: var(--accent);
    }
    h3 {
      margin: 12px 0 4px;
      font-size: 13px;
      font-weight: 600;
    }
    p {
      margin: 0 0 10px;
    }
    p.subtitle {
      margin: 0 0 14px;
      font-size: 12px;
      font-weight: 600;
      color: var(--accent);
      letter-spacing: 0.02em;
    }
    p.meta {
      margin: 0 0 4px;
      font-size: 12px;
      color: var(--muted);
    }
    ul {
      margin: 6px 0 12px;
      padding-left: 20px;
    }
    li {
      margin: 0 0 6px;
    }
    .note {
      margin-top: 14px;
      padding: 10px 12px;
      border-radius: 8px;
      border: 1px solid var(--border);
      background: var(--card-bg);
      color: var(--text);
      font-size: 12.5px;
    }
    a {
      color: var(--accent);
      text-decoration: none;
    }
    a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
  <main>
$BodyHtml
  </main>
</body>
</html>
"@
}

function Write-Utf8File {
    param(
        [string]$Path,
        [string]$Content,
        [bool]$IncludeBom,
        [bool]$UseCrLf
    )

    $normalized = $Content -replace "\r\n", "`n"
    if ($UseCrLf) {
        $normalized = $normalized -replace "`n", "`r`n"
    }

    $encoding = New-Object System.Text.UTF8Encoding($IncludeBom)
    [System.IO.File]::WriteAllText($Path, $normalized, $encoding)
}

function Draw-WizardSidebarBmp {
    param(
        [System.Drawing.Bitmap]$Icon,
        [string]$DestinationPath
    )

    $width = 164
    $height = 314

    # Render in 32-bit ARGB for smooth alpha compositing, then blit onto strict 24-bit RGB BMP for Inno Setup.
    $canvas = New-Object System.Drawing.Bitmap($width, $height, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $bmp24 = New-Object System.Drawing.Bitmap($width, $height, [System.Drawing.Imaging.PixelFormat]::Format24bppRgb)

    try {
        $g = [System.Drawing.Graphics]::FromImage($canvas)
        try {
            $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
            $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
            $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::ClearTypeGridFit

            $rect = New-Object System.Drawing.Rectangle(0, 0, $width, $height)
            $bgBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
                $rect,
                [System.Drawing.Color]::FromArgb(255, 0x13, 0x12, 0x1F),
                [System.Drawing.Color]::FromArgb(255, 0x1C, 0x1B, 0x2E),
                [System.Drawing.Drawing2D.LinearGradientMode]::Vertical)
            try {
                $g.FillRectangle($bgBrush, $rect)
            }
            finally {
                $bgBrush.Dispose()
            }

            # Soft Astral Indigo halo behind emblem
            $glowPath = New-Object System.Drawing.Drawing2D.GraphicsPath
            try {
                $glowPath.AddEllipse(10, 46, 144, 144)
                $glowBrush = New-Object System.Drawing.Drawing2D.PathGradientBrush($glowPath)
                try {
                    $glowBrush.CenterColor = [System.Drawing.Color]::FromArgb(85, 0x66, 0x4C, 0xDB)
                    $glowBrush.SurroundColors = [System.Drawing.Color[]]@([System.Drawing.Color]::FromArgb(0, 0x66, 0x4C, 0xDB))
                    $g.FillPath($glowBrush, $glowPath)
                }
                finally {
                    $glowBrush.Dispose()
                }
            }
            finally {
                $glowPath.Dispose()
            }

            # Subtle Astral Indigo accent strip along right edge
            $accentBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
                (New-Object System.Drawing.Rectangle(($width - 3), 0, 3, $height)),
                [System.Drawing.Color]::FromArgb(140, 0x66, 0x4C, 0xDB),
                [System.Drawing.Color]::FromArgb(235, 0x66, 0x4C, 0xDB),
                [System.Drawing.Drawing2D.LinearGradientMode]::Vertical)
            try {
                $g.FillRectangle($accentBrush, $width - 3, 0, 3, $height)
            }
            finally {
                $accentBrush.Dispose()
            }

            # Centered NovaAI emblem
            $iconSize = 84
            $iconX = [int](($width - $iconSize) / 2)
            $iconY = 74
            $g.DrawImage($Icon, $iconX, $iconY, $iconSize, $iconSize)

            # Minimal identity wordmark below emblem
            $titleFont = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Point)
            $subFont = New-Object System.Drawing.Font("Segoe UI", 8.25, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Point)
            $titleBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(245, 244, 243, 255))
            $subBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(190, 183, 181, 206))
            $centerFormat = New-Object System.Drawing.StringFormat
            $centerFormat.Alignment = [System.Drawing.StringAlignment]::Center
            try {
                $g.DrawString("Nova Chat", $titleFont, $titleBrush, [System.Drawing.RectangleF]::new(8, 172, ($width - 18), 28), $centerFormat)
                $g.DrawString("Local-First AI", $subFont, $subBrush, [System.Drawing.RectangleF]::new(8, 198, ($width - 18), 22), $centerFormat)
                $g.DrawString("by VLT", $subFont, $subBrush, [System.Drawing.RectangleF]::new(8, 276, ($width - 18), 20), $centerFormat)
            }
            finally {
                $centerFormat.Dispose()
                $subBrush.Dispose()
                $titleBrush.Dispose()
                $subFont.Dispose()
                $titleFont.Dispose()
            }
        }
        finally {
            $g.Dispose()
        }

        $g24 = [System.Drawing.Graphics]::FromImage($bmp24)
        try {
            $g24.DrawImageUnscaled($canvas, 0, 0)
        }
        finally {
            $g24.Dispose()
        }

        $bmp24.Save($DestinationPath, [System.Drawing.Imaging.ImageFormat]::Bmp)
    }
    finally {
        $bmp24.Dispose()
        $canvas.Dispose()
    }
}

function Draw-WizardHeaderBmp {
    param(
        [System.Drawing.Bitmap]$Icon,
        [string]$DestinationPath
    )

    $width = 55
    $height = 58

    $canvas = New-Object System.Drawing.Bitmap($width, $height, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $bmp24 = New-Object System.Drawing.Bitmap($width, $height, [System.Drawing.Imaging.PixelFormat]::Format24bppRgb)

    try {
        $g = [System.Drawing.Graphics]::FromImage($canvas)
        try {
            $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
            $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality

            $rect = New-Object System.Drawing.Rectangle(0, 0, $width, $height)
            $bgBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
                $rect,
                [System.Drawing.Color]::FromArgb(255, 0x13, 0x12, 0x1F),
                [System.Drawing.Color]::FromArgb(255, 0x1C, 0x1B, 0x2E),
                [System.Drawing.Drawing2D.LinearGradientMode]::Vertical)
            try {
                $g.FillRectangle($bgBrush, $rect)
            }
            finally {
                $bgBrush.Dispose()
            }

            $accentPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(180, 0x66, 0x4C, 0xDB), 1)
            try {
                $g.DrawRectangle($accentPen, 0, 0, $width - 1, $height - 1)
            }
            finally {
                $accentPen.Dispose()
            }

            $iconSize = 42
            $iconX = [int](($width - $iconSize) / 2)
            $iconY = [int](($height - $iconSize) / 2)
            $g.DrawImage($Icon, $iconX, $iconY, $iconSize, $iconSize)
        }
        finally {
            $g.Dispose()
        }

        $g24 = [System.Drawing.Graphics]::FromImage($bmp24)
        try {
            $g24.DrawImageUnscaled($canvas, 0, 0)
        }
        finally {
            $g24.Dispose()
        }

        $bmp24.Save($DestinationPath, [System.Drawing.Imaging.ImageFormat]::Bmp)
    }
    finally {
        $bmp24.Dispose()
        $canvas.Dispose()
    }
}

function Draw-MacOsBackgroundPng {
    param(
        [System.Drawing.Bitmap]$Icon,
        [string]$DestinationPath
    )

    $width = 620
    $height = 420

    $canvas = New-Object System.Drawing.Bitmap($width, $height, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    try {
        $g = [System.Drawing.Graphics]::FromImage($canvas)
        try {
            $g.Clear([System.Drawing.Color]::Transparent)
            $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
            $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
            $g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality

            # Subtle Astral Indigo atmospheric glow in bottom-left that stays legible in both Light & Dark Mode
            $glowPath = New-Object System.Drawing.Drawing2D.GraphicsPath
            try {
                $glowPath.AddEllipse(-30, 190, 260, 260)
                $glowBrush = New-Object System.Drawing.Drawing2D.PathGradientBrush($glowPath)
                try {
                    $glowBrush.CenterColor = [System.Drawing.Color]::FromArgb(46, 0x66, 0x4C, 0xDB)
                    $glowBrush.SurroundColors = [System.Drawing.Color[]]@([System.Drawing.Color]::FromArgb(0, 0x66, 0x4C, 0xDB))
                    $g.FillPath($glowBrush, $glowPath)
                }
                finally {
                    $glowBrush.Dispose()
                }
            }
            finally {
                $glowPath.Dispose()
            }

            # Translucent NovaAI emblem watermark in bottom-left (22% opacity)
            $colorMatrix = New-Object System.Drawing.Imaging.ColorMatrix
            $colorMatrix.Matrix33 = 0.22
            $imageAttributes = New-Object System.Drawing.Imaging.ImageAttributes
            try {
                $imageAttributes.SetColorMatrix(
                    $colorMatrix,
                    [System.Drawing.Imaging.ColorMatrixFlag]::Default,
                    [System.Drawing.Imaging.ColorAdjustType]::Bitmap)

                $emblemSize = 136
                $destRect = [System.Drawing.Rectangle]::new(28, ($height - $emblemSize - 26), $emblemSize, $emblemSize)
                $g.DrawImage(
                    $Icon,
                    $destRect,
                    0,
                    0,
                    $Icon.Width,
                    $Icon.Height,
                    [System.Drawing.GraphicsUnit]::Pixel,
                    $imageAttributes)
            }
            finally {
                $imageAttributes.Dispose()
            }
        }
        finally {
            $g.Dispose()
        }

        $canvas.Save($DestinationPath, [System.Drawing.Imaging.ImageFormat]::Png)
    }
    finally {
        $canvas.Dispose()
    }
}

$resolvedWelcome = [System.IO.Path]::GetFullPath($WelcomePath)
$resolvedEula = [System.IO.Path]::GetFullPath($EulaPath)
$resolvedIcon = Resolve-IconPath -RequestedPath $IconPath
$resolvedOutput = [System.IO.Path]::GetFullPath($OutputDirectory)

if (-not (Test-Path -LiteralPath $resolvedWelcome)) {
    throw "welcome.md not found at '$resolvedWelcome'."
}
if (-not (Test-Path -LiteralPath $resolvedEula)) {
    throw "eula.md not found at '$resolvedEula'."
}

[System.IO.Directory]::CreateDirectory($resolvedOutput) | Out-Null

$welcomeMd = [System.IO.File]::ReadAllText($resolvedWelcome, [System.Text.Encoding]::UTF8)
$eulaMd = [System.IO.File]::ReadAllText($resolvedEula, [System.Text.Encoding]::UTF8)
Assert-LegalHygiene -Content $eulaMd -Label $resolvedEula

# 1. Generate eula.txt (UTF-8 with BOM + CRLF for Inno Setup 6)
$eulaTxt = Convert-MarkdownToPlainText -Markdown $eulaMd
Assert-LegalHygiene -Content $eulaTxt -Label "eula.txt"
$eulaTxtPath = Join-Path $resolvedOutput "eula.txt"
Write-Utf8File -Path $eulaTxtPath -Content $eulaTxt -IncludeBom $true -UseCrLf $true

# 2. Generate eula.html (macOS productbuild <license>)
$eulaBody = Convert-MarkdownToHtmlBody -Markdown $eulaMd -HighlightListLeadIn
$eulaHtml = New-InstallerHtmlDocument -Title "Nova Chat End-User License Agreement" -BodyHtml $eulaBody -Compact
Assert-LegalHygiene -Content $eulaHtml -Label "eula.html"
$eulaHtmlPath = Join-Path $resolvedOutput "eula.html"
Write-Utf8File -Path $eulaHtmlPath -Content $eulaHtml -IncludeBom $false -UseCrLf $false

# 3. Generate welcome.html (macOS productbuild <welcome>)
$welcomeBody = Convert-MarkdownToHtmlBody -Markdown $welcomeMd
$welcomeHtml = New-InstallerHtmlDocument -Title "Welcome to Nova Chat" -BodyHtml $welcomeBody
$welcomeHtmlPath = Join-Path $resolvedOutput "welcome.html"
Write-Utf8File -Path $welcomeHtmlPath -Content $welcomeHtml -IncludeBom $false -UseCrLf $false

# 4. Generate conclusion.html (macOS productbuild <conclusion>)
$conclusionBody = @"
    <h1>Nova Chat Is Ready</h1>
    <p class="subtitle">Published by VLT</p>
    <p>Nova Chat has been installed and is ready to open from your Applications folder or Spotlight.</p>
    <ul>
      <li><strong>Optional Add-Ons:</strong> If you selected Local AI Engine, Gemma 4, Kokoro-82M neural voices, or Whisper speech during installation, Nova Chat will automatically start downloading them with pause and resume support the first time you open the app.</li>
      <li><strong>Your Data Stays Local:</strong> Chats, settings, and downloaded models are stored in <code>~/Library/Application Support/NovaChat</code> and remain preserved across upgrades.</li>
      <li><strong>Flexible Anytime:</strong> You can switch between local models and your own online AI provider (OpenAI, Claude, Gemini, Groq, OpenRouter, Ollama, or LM Studio) anytime in Settings.</li>
    </ul>
    <div class="note">
      Need help getting started? Visit <a href="https://nova-chat.ai-sandbox.win">https://nova-chat.ai-sandbox.win</a>.
    </div>
"@
$conclusionHtml = New-InstallerHtmlDocument -Title "Nova Chat Installation Complete" -BodyHtml $conclusionBody
$conclusionHtmlPath = Join-Path $resolvedOutput "conclusion.html"
Write-Utf8File -Path $conclusionHtmlPath -Content $conclusionHtml -IncludeBom $false -UseCrLf $false

# 5-7. Generate BMP & PNG branding assets from NovaAI.png
$sidebarBmpPath = Join-Path $resolvedOutput "wizard-sidebar.bmp"
$headerBmpPath = Join-Path $resolvedOutput "wizard-header.bmp"
$macBgPngPath = Join-Path $resolvedOutput "macos-background.png"

$iconBitmap = [System.Drawing.Bitmap]::new($resolvedIcon)
try {
    Draw-WizardSidebarBmp -Icon $iconBitmap -DestinationPath $sidebarBmpPath
    Draw-WizardHeaderBmp -Icon $iconBitmap -DestinationPath $headerBmpPath
    Draw-MacOsBackgroundPng -Icon $iconBitmap -DestinationPath $macBgPngPath
}
finally {
    $iconBitmap.Dispose()
}

# Verify BMP dimensions and 24-bit uncompressed format
foreach ($spec in @(
    @{ Path = $sidebarBmpPath; Width = 164; Height = 314 },
    @{ Path = $headerBmpPath; Width = 55; Height = 58 }
)) {
    $check = [System.Drawing.Bitmap]::new($spec.Path)
    try {
        if ($check.Width -ne $spec.Width -or $check.Height -ne $spec.Height) {
            throw "Expected '$($spec.Path)' to be $($spec.Width)x$($spec.Height), got $($check.Width)x$($check.Height)."
        }
        if ($check.PixelFormat -ne [System.Drawing.Imaging.PixelFormat]::Format24bppRgb) {
            throw "Expected '$($spec.Path)' to be Format24bppRgb (24-bit BMP), got $($check.PixelFormat)."
        }
    }
    finally {
        $check.Dispose()
    }
}

Write-Host "Generated 7 installer assets in $resolvedOutput"
