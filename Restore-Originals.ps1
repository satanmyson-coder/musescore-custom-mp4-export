$ErrorActionPreference = 'Stop'
$root = (Get-Location).Path
$relativePaths = @(
    'src/engraving/rendering/iscorerenderer.h',
    'src/notation/internal/notationpainting.h',
    'src/notation/internal/notationpainting.cpp',
    'src/importexport/videoexport/ivideoexportconfiguration.h',
    'src/importexport/videoexport/internal/videoexportconfiguration.h',
    'src/importexport/videoexport/internal/videoexportconfiguration.cpp',
    'src/importexport/videoexport/internal/videowriter.h',
    'src/importexport/videoexport/internal/videowriter.cpp',
    'src/project/qml/MuseScore/Project/internal/Export/exportdialogmodel.h',
    'src/project/qml/MuseScore/Project/internal/Export/exportdialogmodel.cpp',
    'src/project/qml/MuseScore/Project/internal/Export/Mp4SettingsPage.qml'
)
foreach ($relative in $relativePaths) {
    $path = Join-Path $root $relative
    $backup = "$path.mp4bg-original"
    if (Test-Path -LiteralPath $backup -PathType Leaf) {
        Copy-Item -LiteralPath $backup -Destination $path -Force
        Remove-Item -LiteralPath $backup -Force
        Write-Host "Restored $relative"
    }
}
Write-Host "Restore complete. Any source file without a .mp4bg-original backup was left unchanged."
