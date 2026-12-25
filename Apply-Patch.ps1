$ErrorActionPreference = 'Stop'

$root = (Get-Location).Path

# If this is a Git checkout, require the exact MuseScore 4.7.8 revision shown in the user's About dialog.
# Source archives without a .git directory are still protected by the exact replacement-block checks below.
if ((Test-Path -LiteralPath (Join-Path $root '.git')) -and (Get-Command git -ErrorAction SilentlyContinue)) {
    $revision = (& git -C $root rev-parse --short=7 HEAD 2>$null | Out-String).Trim()
    if ($LASTEXITCODE -eq 0 -and $revision -ne 'f40e076') {
        throw "Wrong MuseScore source revision: $revision. This patch targets 4.7.8 / f40e076. No files have been changed."
    }
}

$patches = @(
    [pscustomobject]@{
        Path = 'src/engraving/rendering/iscorerenderer.h'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('I2luY2x1ZGUgPHZhcmlhbnQ+Cg=='))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('I2luY2x1ZGUgPHZhcmlhbnQ+CiNpbmNsdWRlIDxvcHRpb25hbD4K'))
        Name = 'Add optional include'
    },
    [pscustomobject]@{
        Path = 'src/engraving/rendering/iscorerenderer.h'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgICAgICBib29sIHByaW50UGFnZUJhY2tncm91bmQgPSB0cnVlOwogICAgICAgIFJlY3RGIGZyYW1lUmVjdDsK'))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgICAgICBib29sIHByaW50UGFnZUJhY2tncm91bmQgPSB0cnVlOwogICAgICAgIC8vIE9wdGlvbmFsIGN1c3RvbSBwYWdlLXNoZWV0IGNvbG9yIHVzZWQgYnkgTVA0IGV4cG9ydC4KICAgICAgICBzdGQ6Om9wdGlvbmFsPG11c2U6OmRyYXc6OkNvbG9yPiBwcmludFBhZ2VCYWNrZ3JvdW5kQ29sb3I7CiAgICAgICAgUmVjdEYgZnJhbWVSZWN0Owo='))
        Name = 'Add page color to paint options'
    },
    [pscustomobject]@{
        Path = 'src/notation/internal/notationpainting.h'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('I2lmbmRlZiBNVV9OT1RBVElPTl9OT1RBVElPTlBBSU5USU5HX0gKI2RlZmluZSBNVV9OT1RBVElPTl9OT1RBVElPTlBBSU5USU5HX0gK'))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('I2lmbmRlZiBNVV9OT1RBVElPTl9OT1RBVElPTlBBSU5USU5HX0gKI2RlZmluZSBNVV9OT1RBVElPTl9OT1RBVElPTlBBSU5USU5HX0gKI2luY2x1ZGUgPG9wdGlvbmFsPgo='))
        Name = 'Add optional include to notation painting'
    },
    [pscustomobject]@{
        Path = 'src/notation/internal/notationpainting.h'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIHZvaWQgcGFpbnRQYWdlU2hlZXQobXVzZTo6ZHJhdzo6UGFpbnRlciogcGFpbnRlciwgY29uc3QgZW5ncmF2aW5nOjpQYWdlKiBwYWdlLCBjb25zdCBtdXNlOjpSZWN0RiYgcGFnZVJlY3QsCiAgICAgICAgICAgICAgICAgICAgICAgIGJvb2wgcHJpbnRQYWdlQmFja2dyb3VuZCkgY29uc3Q7Cg=='))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIHZvaWQgcGFpbnRQYWdlU2hlZXQobXVzZTo6ZHJhdzo6UGFpbnRlciogcGFpbnRlciwgY29uc3QgZW5ncmF2aW5nOjpQYWdlKiBwYWdlLCBjb25zdCBtdXNlOjpSZWN0RiYgcGFnZVJlY3QsCiAgICAgICAgICAgICAgICAgICAgICAgIGJvb2wgcHJpbnRQYWdlQmFja2dyb3VuZCwgY29uc3Qgc3RkOjpvcHRpb25hbDxtdXNlOjpkcmF3OjpDb2xvcj4mIHByaW50UGFnZUJhY2tncm91bmRDb2xvcikgY29uc3Q7Cg=='))
        Name = 'Extend page sheet painter declaration'
    },
    [pscustomobject]@{
        Path = 'src/notation/internal/notationpainting.cpp'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIE9wdGlvbnMgbXlvcHQgPSBvcHQ7CiAgICBib29sIHByaW50UGFnZUJhY2tncm91bmQgPSBteW9wdC5wcmludFBhZ2VCYWNrZ3JvdW5kOwogICAgbXlvcHQub25QYWludFBhZ2VTaGVldCA9IFt0aGlzLCBwcmludFBhZ2VCYWNrZ3JvdW5kXShQYWludGVyKiBwYWludGVyLCBjb25zdCBQYWdlKiBwYWdlLCBjb25zdCBSZWN0RiYgcGFnZVJlY3QpIHsKICAgICAgICBwYWludFBhZ2VTaGVldChwYWludGVyLCBwYWdlLCBwYWdlUmVjdCwgcHJpbnRQYWdlQmFja2dyb3VuZCk7CiAgICB9Owo='))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIE9wdGlvbnMgbXlvcHQgPSBvcHQ7CiAgICBib29sIHByaW50UGFnZUJhY2tncm91bmQgPSBteW9wdC5wcmludFBhZ2VCYWNrZ3JvdW5kOwogICAgc3RkOjpvcHRpb25hbDxtdXNlOjpkcmF3OjpDb2xvcj4gcHJpbnRQYWdlQmFja2dyb3VuZENvbG9yID0gbXlvcHQucHJpbnRQYWdlQmFja2dyb3VuZENvbG9yOwogICAgbXlvcHQub25QYWludFBhZ2VTaGVldCA9IFt0aGlzLCBwcmludFBhZ2VCYWNrZ3JvdW5kLCBwcmludFBhZ2VCYWNrZ3JvdW5kQ29sb3JdKFBhaW50ZXIqIHBhaW50ZXIsIGNvbnN0IFBhZ2UqIHBhZ2UsIGNvbnN0IFJlY3RGJiBwYWdlUmVjdCkgewogICAgICAgIHBhaW50UGFnZVNoZWV0KHBhaW50ZXIsIHBhZ2UsIHBhZ2VSZWN0LCBwcmludFBhZ2VCYWNrZ3JvdW5kLCBwcmludFBhZ2VCYWNrZ3JvdW5kQ29sb3IpOwogICAgfTsK'))
        Name = 'Pass custom paper color into painting'
    },
    [pscustomobject]@{
        Path = 'src/notation/internal/notationpainting.cpp'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('dm9pZCBOb3RhdGlvblBhaW50aW5nOjpwYWludFBhZ2VTaGVldChQYWludGVyKiBwYWludGVyLCBjb25zdCBQYWdlKiBwYWdlLCBjb25zdCBSZWN0RiYgcGFnZVJlY3QsIGJvb2wgcHJpbnRQYWdlQmFja2dyb3VuZCkgY29uc3QK'))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('dm9pZCBOb3RhdGlvblBhaW50aW5nOjpwYWludFBhZ2VTaGVldChQYWludGVyKiBwYWludGVyLCBjb25zdCBQYWdlKiBwYWdlLCBjb25zdCBSZWN0RiYgcGFnZVJlY3QsIGJvb2wgcHJpbnRQYWdlQmFja2dyb3VuZCwKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBjb25zdCBzdGQ6Om9wdGlvbmFsPG11c2U6OmRyYXc6OkNvbG9yPiYgcHJpbnRQYWdlQmFja2dyb3VuZENvbG9yKSBjb25zdAo='))
        Name = 'Extend page sheet painter definition'
    },
    [pscustomobject]@{
        Path = 'src/notation/internal/notationpainting.cpp'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgICAgICBwYWludGVyLT5maWxsUmVjdChwYWdlUmVjdCwgQ29sb3I6OldISVRFKTsKICAgICAgICByZXR1cm47Cg=='))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgICAgICBwYWludGVyLT5maWxsUmVjdChwYWdlUmVjdCwgcHJpbnRQYWdlQmFja2dyb3VuZENvbG9yLnZhbHVlX29yKENvbG9yOjpXSElURSkpOwogICAgICAgIHJldHVybjsK'))
        Name = 'Replace hard-coded white page background'
    },
    [pscustomobject]@{
        Path = 'src/importexport/videoexport/ivideoexportconfiguration.h'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIHZpcnR1YWwgY29uc3Qgc3RkOjp2ZWN0b3I8c3RkOjpzdHJpbmc+JiBhdmFpbGFibGVSZXNvbHV0aW9ucygpIGNvbnN0ID0gMDsKICAgIHZpcnR1YWwgaW50IGZwcygpIGNvbnN0ID0gMDsK'))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIHZpcnR1YWwgY29uc3Qgc3RkOjp2ZWN0b3I8c3RkOjpzdHJpbmc+JiBhdmFpbGFibGVSZXNvbHV0aW9ucygpIGNvbnN0ID0gMDsKICAgIHZpcnR1YWwgc3RkOjpzdHJpbmcgcGFnZUJhY2tncm91bmRDb2xvcigpIGNvbnN0ID0gMDsKICAgIHZpcnR1YWwgdm9pZCBzZXRQYWdlQmFja2dyb3VuZENvbG9yKHN0ZDo6b3B0aW9uYWw8c3RkOjpzdHJpbmc+IGNvbG9yKSA9IDA7CiAgICB2aXJ0dWFsIGludCBmcHMoKSBjb25zdCA9IDA7Cg=='))
        Name = 'Add page color to video export interface'
    },
    [pscustomobject]@{
        Path = 'src/importexport/videoexport/internal/videoexportconfiguration.h'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIGNvbnN0IHN0ZDo6dmVjdG9yPHN0ZDo6c3RyaW5nPiYgYXZhaWxhYmxlUmVzb2x1dGlvbnMoKSBjb25zdCBvdmVycmlkZTsKCiAgICBpbnQgZnBzKCkgY29uc3Qgb3ZlcnJpZGU7Cg=='))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIGNvbnN0IHN0ZDo6dmVjdG9yPHN0ZDo6c3RyaW5nPiYgYXZhaWxhYmxlUmVzb2x1dGlvbnMoKSBjb25zdCBvdmVycmlkZTsKICAgIHN0ZDo6c3RyaW5nIHBhZ2VCYWNrZ3JvdW5kQ29sb3IoKSBjb25zdCBvdmVycmlkZTsKICAgIHZvaWQgc2V0UGFnZUJhY2tncm91bmRDb2xvcihzdGQ6Om9wdGlvbmFsPHN0ZDo6c3RyaW5nPiBjb2xvcikgb3ZlcnJpZGU7CgogICAgaW50IGZwcygpIGNvbnN0IG92ZXJyaWRlOwo='))
        Name = 'Add page color methods to configuration'
    },
    [pscustomobject]@{
        Path = 'src/importexport/videoexport/internal/videoexportconfiguration.h'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIHN0ZDo6b3B0aW9uYWw8c3RkOjpzdHJpbmc+IG1fcmVzb2x1dGlvbiA9IHN0ZDo6bnVsbG9wdDsKICAgIHN0ZDo6b3B0aW9uYWw8aW50PiBtX2ZwcyA9IHN0ZDo6bnVsbG9wdDsK'))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIHN0ZDo6b3B0aW9uYWw8c3RkOjpzdHJpbmc+IG1fcmVzb2x1dGlvbiA9IHN0ZDo6bnVsbG9wdDsKICAgIHN0ZDo6b3B0aW9uYWw8c3RkOjpzdHJpbmc+IG1fcGFnZUJhY2tncm91bmRDb2xvciA9IHN0ZDo6bnVsbG9wdDsKICAgIHN0ZDo6b3B0aW9uYWw8aW50PiBtX2ZwcyA9IHN0ZDo6bnVsbG9wdDsK'))
        Name = 'Add stored page color'
    },
    [pscustomobject]@{
        Path = 'src/importexport/videoexport/internal/videoexportconfiguration.cpp'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('c3RhdGljIGNvbnN0IHN0ZDo6c3RyaW5nIERFRkFVTFRfUkVTT0xVVElPTiA9ICIxMDgwcCI7Cg=='))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('c3RhdGljIGNvbnN0IHN0ZDo6c3RyaW5nIERFRkFVTFRfUkVTT0xVVElPTiA9ICIxMDgwcCI7CnN0YXRpYyBjb25zdCBzdGQ6OnN0cmluZyBERUZBVUxUX1BBR0VfQkFDS0dST1VORF9DT0xPUiA9ICIjRkZGRkZGIjsK'))
        Name = 'Set white as default page color'
    },
    [pscustomobject]@{
        Path = 'src/importexport/videoexport/internal/videoexportconfiguration.cpp'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('dm9pZCBWaWRlb0V4cG9ydENvbmZpZ3VyYXRpb246OnNldFJlc29sdXRpb24oc3RkOjpvcHRpb25hbDxzdGQ6OnN0cmluZz4gcmVzb2x1dGlvbikKewogICAgbV9yZXNvbHV0aW9uID0gcmVzb2x1dGlvbjsKfQoKY29uc3Qgc3RkOjp2ZWN0b3I8c3RkOjpzdHJpbmc+JiBWaWRlb0V4cG9ydENvbmZpZ3VyYXRpb246OmF2YWlsYWJsZVJlc29sdXRpb25zKCkgY29uc3QK'))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('dm9pZCBWaWRlb0V4cG9ydENvbmZpZ3VyYXRpb246OnNldFJlc29sdXRpb24oc3RkOjpvcHRpb25hbDxzdGQ6OnN0cmluZz4gcmVzb2x1dGlvbikKewogICAgbV9yZXNvbHV0aW9uID0gcmVzb2x1dGlvbjsKfQoKc3RkOjpzdHJpbmcgVmlkZW9FeHBvcnRDb25maWd1cmF0aW9uOjpwYWdlQmFja2dyb3VuZENvbG9yKCkgY29uc3QKewogICAgcmV0dXJuIG1fcGFnZUJhY2tncm91bmRDb2xvci52YWx1ZV9vcihERUZBVUxUX1BBR0VfQkFDS0dST1VORF9DT0xPUik7Cn0KCnZvaWQgVmlkZW9FeHBvcnRDb25maWd1cmF0aW9uOjpzZXRQYWdlQmFja2dyb3VuZENvbG9yKHN0ZDo6b3B0aW9uYWw8c3RkOjpzdHJpbmc+IGNvbG9yKQp7CiAgICBtX3BhZ2VCYWNrZ3JvdW5kQ29sb3IgPSBjb2xvcjsKfQoKY29uc3Qgc3RkOjp2ZWN0b3I8c3RkOjpzdHJpbmc+JiBWaWRlb0V4cG9ydENvbmZpZ3VyYXRpb246OmF2YWlsYWJsZVJlc29sdXRpb25zKCkgY29uc3QK'))
        Name = 'Implement page color configuration'
    },
    [pscustomobject]@{
        Path = 'src/importexport/videoexport/internal/videowriter.h'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgICAgICBWaWV3TW9kZSB2aWV3TW9kZSA9IFZpZXdNb2RlOjpQYWdlRnVsbDsKICAgICAgICBtdXNlOjpQb2ludEYgbW92ZVRvQ2VudGVyOwo='))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgICAgICBWaWV3TW9kZSB2aWV3TW9kZSA9IFZpZXdNb2RlOjpQYWdlRnVsbDsKICAgICAgICBtdXNlOjpQb2ludEYgbW92ZVRvQ2VudGVyOwogICAgICAgIHN0ZDo6c3RyaW5nIHBhZ2VCYWNrZ3JvdW5kQ29sb3IgPSAiI0ZGRkZGRiI7Cg=='))
        Name = 'Add page color to video writer config'
    },
    [pscustomobject]@{
        Path = 'src/importexport/videoexport/internal/videowriter.cpp'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('I2luY2x1ZGUgPFFQYWludGVyPgojaW5jbHVkZSA8UVRocmVhZD4K'))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('I2luY2x1ZGUgPFFQYWludGVyPgojaW5jbHVkZSA8UVRocmVhZD4KI2luY2x1ZGUgPFFDb2xvcj4K'))
        Name = 'Include QColor in video writer'
    },
    [pscustomobject]@{
        Path = 'src/importexport/videoexport/internal/videowriter.cpp'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIGNmZy52aWV3TW9kZSA9IGNvbmZpZ3VyYXRpb24oKS0+dmlld01vZGUoKTsKCiAgICByZXR1cm4gY2ZnOwo='))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIGNmZy52aWV3TW9kZSA9IGNvbmZpZ3VyYXRpb24oKS0+dmlld01vZGUoKTsKICAgIGNmZy5wYWdlQmFja2dyb3VuZENvbG9yID0gY29uZmlndXJhdGlvbigpLT5wYWdlQmFja2dyb3VuZENvbG9yKCk7CgogICAgcmV0dXJuIGNmZzsK'))
        Name = 'Copy page color into video config'
    },
    [pscustomobject]@{
        Path = 'src/importexport/videoexport/internal/videowriter.cpp'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIGNvbnN0IENvbG9yIENVUlNPUl9DT0xPUiA9IENvbG9yKDIsIDEwOSwgMjAzLCAxMjcpOwoKICAgIFBsYXliYWNrQ3Vyc29yIGN1cnNvcihpb2NDb250ZXh0KCkpOwo='))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIGNvbnN0IENvbG9yIENVUlNPUl9DT0xPUiA9IENvbG9yKDIsIDEwOSwgMjAzLCAxMjcpOwoKICAgIFFDb2xvciBwYXJzZWRQYWdlQ29sb3IoUVN0cmluZzo6ZnJvbVN0ZFN0cmluZyhjb25maWcucGFnZUJhY2tncm91bmRDb2xvcikpOwogICAgaWYgKCFwYXJzZWRQYWdlQ29sb3IuaXNWYWxpZCgpKSB7CiAgICAgICAgcGFyc2VkUGFnZUNvbG9yID0gUUNvbG9yKFF0Ojp3aGl0ZSk7CiAgICB9CiAgICBjb25zdCBDb2xvciBwYWdlQmFja2dyb3VuZENvbG9yKHBhcnNlZFBhZ2VDb2xvci5yZWQoKSwgcGFyc2VkUGFnZUNvbG9yLmdyZWVuKCksIHBhcnNlZFBhZ2VDb2xvci5ibHVlKCksIDI1NSk7CgogICAgUGxheWJhY2tDdXJzb3IgY3Vyc29yKGlvY0NvbnRleHQoKSk7Cg=='))
        Name = 'Parse selected page color'
    },
    [pscustomobject]@{
        Path = 'src/importexport/videoexport/internal/videowriter.cpp'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgICAgICBvcHQudG9QYWdlID0gb3B0LmZyb21QYWdlOwogICAgICAgIG9wdC5kZXZpY2VEcGkgPSBjb25maWcuY2FudmFzRHBpOwoKICAgICAgICBwYWludGVyLmZpbGxSZWN0KGZyYW1lUmVjdCwgQ29sb3I6OkJMQUNLKTsK'))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgICAgICBvcHQudG9QYWdlID0gb3B0LmZyb21QYWdlOwogICAgICAgIG9wdC5kZXZpY2VEcGkgPSBjb25maWcuY2FudmFzRHBpOwogICAgICAgIG9wdC5wcmludFBhZ2VCYWNrZ3JvdW5kQ29sb3IgPSBwYWdlQmFja2dyb3VuZENvbG9yOwoKICAgICAgICBwYWludGVyLmZpbGxSZWN0KGZyYW1lUmVjdCwgQ29sb3I6OkJMQUNLKTsK'))
        Name = 'Pass page color to each exported score frame'
    },
    [pscustomobject]@{
        Path = 'src/project/qml/MuseScore/Project/internal/Export/exportdialogmodel.h'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIFFfUFJPUEVSVFkoUVN0cmluZyB2aWRlb1Jlc29sdXRpb24gUkVBRCB2aWRlb1Jlc29sdXRpb24gV1JJVEUgc2V0VmlkZW9SZXNvbHV0aW9uIE5PVElGWSB2aWRlb1Jlc29sdXRpb25DaGFuZ2VkKQo='))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIFFfUFJPUEVSVFkoUVN0cmluZyB2aWRlb1Jlc29sdXRpb24gUkVBRCB2aWRlb1Jlc29sdXRpb24gV1JJVEUgc2V0VmlkZW9SZXNvbHV0aW9uIE5PVElGWSB2aWRlb1Jlc29sdXRpb25DaGFuZ2VkKQogICAgUV9QUk9QRVJUWShRU3RyaW5nIHZpZGVvUGFnZUJhY2tncm91bmRDb2xvciBSRUFEIHZpZGVvUGFnZUJhY2tncm91bmRDb2xvciBXUklURSBzZXRWaWRlb1BhZ2VCYWNrZ3JvdW5kQ29sb3IgTk9USUZZIHZpZGVvUGFnZUJhY2tncm91bmRDb2xvckNoYW5nZWQpCg=='))
        Name = 'Expose page color to QML'
    },
    [pscustomobject]@{
        Path = 'src/project/qml/MuseScore/Project/internal/Export/exportdialogmodel.h'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIFFTdHJpbmcgdmlkZW9SZXNvbHV0aW9uKCkgY29uc3Q7CiAgICB2b2lkIHNldFZpZGVvUmVzb2x1dGlvbihjb25zdCBRU3RyaW5nJiByZXNvbHV0aW9uKTsK'))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIFFTdHJpbmcgdmlkZW9SZXNvbHV0aW9uKCkgY29uc3Q7CiAgICB2b2lkIHNldFZpZGVvUmVzb2x1dGlvbihjb25zdCBRU3RyaW5nJiByZXNvbHV0aW9uKTsKICAgIFFTdHJpbmcgdmlkZW9QYWdlQmFja2dyb3VuZENvbG9yKCkgY29uc3Q7CiAgICB2b2lkIHNldFZpZGVvUGFnZUJhY2tncm91bmRDb2xvcihjb25zdCBRU3RyaW5nJiBjb2xvcik7Cg=='))
        Name = 'Declare export model color methods'
    },
    [pscustomobject]@{
        Path = 'src/project/qml/MuseScore/Project/internal/Export/exportdialogmodel.h'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIHZvaWQgdmlkZW9SZXNvbHV0aW9uQ2hhbmdlZChjb25zdCBRU3RyaW5nJiByZXNvbHV0aW9uKTsKICAgIHZvaWQgdmlld01vZGVDaGFuZ2VkKFZpZXdNb2RlIHYpOwo='))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgIHZvaWQgdmlkZW9SZXNvbHV0aW9uQ2hhbmdlZChjb25zdCBRU3RyaW5nJiByZXNvbHV0aW9uKTsKICAgIHZvaWQgdmlkZW9QYWdlQmFja2dyb3VuZENvbG9yQ2hhbmdlZCgpOwogICAgdm9pZCB2aWV3TW9kZUNoYW5nZWQoVmlld01vZGUgdik7Cg=='))
        Name = 'Declare export model color signal'
    },
    [pscustomobject]@{
        Path = 'src/project/qml/MuseScore/Project/internal/Export/exportdialogmodel.cpp'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('I2luY2x1ZGUgPFFJdGVtU2VsZWN0aW9uTW9kZWw+CiNpbmNsdWRlIDxRVGltZXI+Cg=='))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('I2luY2x1ZGUgPFFJdGVtU2VsZWN0aW9uTW9kZWw+CiNpbmNsdWRlIDxRVGltZXI+CiNpbmNsdWRlIDxRQ29sb3I+Cg=='))
        Name = 'Include QColor in export model'
    },
    [pscustomobject]@{
        Path = 'src/project/qml/MuseScore/Project/internal/Export/exportdialogmodel.cpp'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('dm9pZCBFeHBvcnREaWFsb2dNb2RlbDo6c2V0VmlkZW9SZXNvbHV0aW9uKGNvbnN0IFFTdHJpbmcmIHJlc29sdXRpb24pCnsKICAgIGlmIChyZXNvbHV0aW9uID09IHZpZGVvUmVzb2x1dGlvbigpKSB7CiAgICAgICAgcmV0dXJuOwogICAgfQoKICAgIHZpZGVvRXhwb3J0Q29uZmlndXJhdGlvbigpLT5zZXRSZXNvbHV0aW9uKHJlc29sdXRpb24udG9TdGRTdHJpbmcoKSk7CiAgICBlbWl0IHZpZGVvUmVzb2x1dGlvbkNoYW5nZWQocmVzb2x1dGlvbik7Cn0KUVZhcmlhbnRMaXN0IEV4cG9ydERpYWxvZ01vZGVsOjphdmFpbGFibGVWaWV3TW9kZXMoKSBjb25zdAo='))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('dm9pZCBFeHBvcnREaWFsb2dNb2RlbDo6c2V0VmlkZW9SZXNvbHV0aW9uKGNvbnN0IFFTdHJpbmcmIHJlc29sdXRpb24pCnsKICAgIGlmIChyZXNvbHV0aW9uID09IHZpZGVvUmVzb2x1dGlvbigpKSB7CiAgICAgICAgcmV0dXJuOwogICAgfQoKICAgIHZpZGVvRXhwb3J0Q29uZmlndXJhdGlvbigpLT5zZXRSZXNvbHV0aW9uKHJlc29sdXRpb24udG9TdGRTdHJpbmcoKSk7CiAgICBlbWl0IHZpZGVvUmVzb2x1dGlvbkNoYW5nZWQocmVzb2x1dGlvbik7Cn0KClFTdHJpbmcgRXhwb3J0RGlhbG9nTW9kZWw6OnZpZGVvUGFnZUJhY2tncm91bmRDb2xvcigpIGNvbnN0CnsKICAgIHJldHVybiBRU3RyaW5nOjpmcm9tU3RkU3RyaW5nKHZpZGVvRXhwb3J0Q29uZmlndXJhdGlvbigpLT5wYWdlQmFja2dyb3VuZENvbG9yKCkpOwp9Cgp2b2lkIEV4cG9ydERpYWxvZ01vZGVsOjpzZXRWaWRlb1BhZ2VCYWNrZ3JvdW5kQ29sb3IoY29uc3QgUVN0cmluZyYgY29sb3IpCnsKICAgIGNvbnN0IFFDb2xvciBwYXJzZWQoY29sb3IudHJpbW1lZCgpKTsKICAgIGlmICghcGFyc2VkLmlzVmFsaWQoKSkgewogICAgICAgIHJldHVybjsKICAgIH0KCiAgICBjb25zdCBRU3RyaW5nIG5vcm1hbGl6ZWQgPSBwYXJzZWQubmFtZShRQ29sb3I6OkhleFJnYikudG9VcHBlcigpOwogICAgaWYgKG5vcm1hbGl6ZWQgPT0gdmlkZW9QYWdlQmFja2dyb3VuZENvbG9yKCkpIHsKICAgICAgICByZXR1cm47CiAgICB9CgogICAgdmlkZW9FeHBvcnRDb25maWd1cmF0aW9uKCktPnNldFBhZ2VCYWNrZ3JvdW5kQ29sb3Iobm9ybWFsaXplZC50b1N0ZFN0cmluZygpKTsKICAgIGVtaXQgdmlkZW9QYWdlQmFja2dyb3VuZENvbG9yQ2hhbmdlZCgpOwp9CgpRVmFyaWFudExpc3QgRXhwb3J0RGlhbG9nTW9kZWw6OmF2YWlsYWJsZVZpZXdNb2RlcygpIGNvbnN0Cg=='))
        Name = 'Implement export model color methods'
    },
    [pscustomobject]@{
        Path = 'src/project/qml/MuseScore/Project/internal/Export/Mp4SettingsPage.qml'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgICAgICAgICAgUmFkaW9CdXR0b25Hcm91cCB7CiAgICAgICAgICAgICAgICBvcmllbnRhdGlvbjogTGlzdFZpZXcuVmVydGljYWw='))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('ICAgICAgICAgICAgRXhwb3J0T3B0aW9uSXRlbSB7CiAgICAgICAgICAgICAgICBpZDogdmlkZW9QYXBlckNvbG9yTGFiZWwKICAgICAgICAgICAgICAgIHRleHQ6IHFzVHJjKCJwcm9qZWN0L2V4cG9ydCIsICJQYXBlciBiYWNrZ3JvdW5kIGNvbG9yIChIRVgpIikKCiAgICAgICAgICAgICAgICBSb3dMYXlvdXQgewogICAgICAgICAgICAgICAgICAgIHNwYWNpbmc6IDgKCiAgICAgICAgICAgICAgICAgICAgUmVjdGFuZ2xlIHsKICAgICAgICAgICAgICAgICAgICAgICAgTGF5b3V0LnByZWZlcnJlZFdpZHRoOiAxMTIKICAgICAgICAgICAgICAgICAgICAgICAgTGF5b3V0LnByZWZlcnJlZEhlaWdodDogMzAKICAgICAgICAgICAgICAgICAgICAgICAgY29sb3I6ICIjRkZGRkZGIgogICAgICAgICAgICAgICAgICAgICAgICBib3JkZXIuY29sb3I6ICIjNzc3Nzc3IgogICAgICAgICAgICAgICAgICAgICAgICByYWRpdXM6IDMKCiAgICAgICAgICAgICAgICAgICAgICAgIFRleHRJbnB1dCB7CiAgICAgICAgICAgICAgICAgICAgICAgICAgICBpZDogdmlkZW9QYXBlckNvbG9ySW5wdXQKICAgICAgICAgICAgICAgICAgICAgICAgICAgIGFuY2hvcnMuZmlsbDogcGFyZW50CiAgICAgICAgICAgICAgICAgICAgICAgICAgICBhbmNob3JzLm1hcmdpbnM6IDcKICAgICAgICAgICAgICAgICAgICAgICAgICAgIHZlcnRpY2FsQWxpZ25tZW50OiBUZXh0SW5wdXQuQWxpZ25WQ2VudGVyCiAgICAgICAgICAgICAgICAgICAgICAgICAgICBjb2xvcjogIiMyMDIwMjAiCiAgICAgICAgICAgICAgICAgICAgICAgICAgICBmb250LnBpeGVsU2l6ZTogMTMKICAgICAgICAgICAgICAgICAgICAgICAgICAgIHRleHQ6IHJvb3QubW9kZWwgPyByb290Lm1vZGVsLnZpZGVvUGFnZUJhY2tncm91bmRDb2xvciA6ICIjRkZGRkZGIgogICAgICAgICAgICAgICAgICAgICAgICAgICAgc2VsZWN0QnlNb3VzZTogdHJ1ZQogICAgICAgICAgICAgICAgICAgICAgICAgICAgb25FZGl0aW5nRmluaXNoZWQ6IHsKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBpZiAocm9vdC5tb2RlbCkgewogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICByb290Lm1vZGVsLnZpZGVvUGFnZUJhY2tncm91bmRDb2xvciA9IHRleHQKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdGV4dCA9IHJvb3QubW9kZWwudmlkZW9QYWdlQmFja2dyb3VuZENvbG9yCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfQogICAgICAgICAgICAgICAgICAgICAgICAgICAgfQoKICAgICAgICAgICAgICAgICAgICAgICAgICAgIG5hdmlnYXRpb24ubmFtZTogIlZpZGVvUGFwZXJCYWNrZ3JvdW5kQ29sb3IiCiAgICAgICAgICAgICAgICAgICAgICAgICAgICBuYXZpZ2F0aW9uLnBhbmVsOiByb290Lm5hdmlnYXRpb25QYW5lbAogICAgICAgICAgICAgICAgICAgICAgICAgICAgbmF2aWdhdGlvbi5yb3c6IHZpZGVvUmVzb2x1dGlvbkRyb3Bkb3duLm5hdmlnYXRpb24ucm93ICsgMQogICAgICAgICAgICAgICAgICAgICAgICAgICAgbmF2aWdhdGlvbi5hY2Nlc3NpYmxlLm5hbWU6IHZpZGVvUGFwZXJDb2xvckxhYmVsLnRleHQgKyAiICIgKyB0ZXh0CiAgICAgICAgICAgICAgICAgICAgICAgIH0KICAgICAgICAgICAgICAgICAgICB9CgogICAgICAgICAgICAgICAgICAgIFJlY3RhbmdsZSB7CiAgICAgICAgICAgICAgICAgICAgICAgIExheW91dC5wcmVmZXJyZWRXaWR0aDogMjgKICAgICAgICAgICAgICAgICAgICAgICAgTGF5b3V0LnByZWZlcnJlZEhlaWdodDogMjgKICAgICAgICAgICAgICAgICAgICAgICAgY29sb3I6IHJvb3QubW9kZWwgPyByb290Lm1vZGVsLnZpZGVvUGFnZUJhY2tncm91bmRDb2xvciA6ICIjRkZGRkZGIgogICAgICAgICAgICAgICAgICAgICAgICBib3JkZXIuY29sb3I6ICIjNzc3Nzc3IgogICAgICAgICAgICAgICAgICAgICAgICByYWRpdXM6IDMKICAgICAgICAgICAgICAgICAgICB9CgogICAgICAgICAgICAgICAgICAgIFN0eWxlZFRleHRMYWJlbCB7CiAgICAgICAgICAgICAgICAgICAgICAgIHRleHQ6IHFzVHJjKCJwcm9qZWN0L2V4cG9ydCIsICJFbnRlciAjUlJHR0JCIikKICAgICAgICAgICAgICAgICAgICB9CiAgICAgICAgICAgICAgICB9CiAgICAgICAgICAgIH0KCiAgICAgICAgICAgIFJhZGlvQnV0dG9uR3JvdXAgewogICAgICAgICAgICAgICAgb3JpZW50YXRpb246IExpc3RWaWV3LlZlcnRpY2Fs'))
        Name = 'Add paper background color editor to MP4 export settings'
    },
    [pscustomobject]@{
        Path = 'src/project/qml/MuseScore/Project/internal/Export/Mp4SettingsPage.qml'
        Old = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('bmF2aWdhdGlvbi5yb3c6IHZpZGVvUmVzb2x1dGlvbkRyb3Bkb3duLm5hdmlnYXRpb24ucm93ICsgMSArIGluZGV4'))
        New = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String('bmF2aWdhdGlvbi5yb3c6IHZpZGVvUmVzb2x1dGlvbkRyb3Bkb3duLm5hdmlnYXRpb24ucm93ICsgMiArIGluZGV4'))
        Name = 'Move view-mode navigation rows below the new color field'
    }
)

# Normalize source files to LF in memory, check every replacement, then write only if all checks pass.
$pending = @{}
foreach ($p in $patches) {
    $fullPath = Join-Path $root $p.Path
    if (-not (Test-Path -LiteralPath $fullPath -PathType Leaf)) {
        throw "Missing source file: $($p.Path). This patch targets MuseScore Studio v4.7.8 (tag v4.7.8, commit f40e076)."
    }
    if (-not $pending.ContainsKey($fullPath)) {
        $original = [System.IO.File]::ReadAllText($fullPath)
        $eol = if ($original.Contains("`r`n")) { "`r`n" } else { "`n" }
        $normalized = $original.Replace("`r`n", "`n").Replace("`r", "`n")
        $pending[$fullPath] = [pscustomobject]@{ Text = $normalized; Eol = $eol; RelativePath = $p.Path }
    }
    $entry = $pending[$fullPath]
    $count = ([regex]::Matches($entry.Text, [regex]::Escape($p.Old))).Count
    if ($count -ne 1) {
        throw "Patch check failed for '$($p.Name)' in $($p.Path): expected exactly 1 matching source block, found $count. No files have been changed. Verify you are using MuseScore v4.7.8 source (commit f40e076)."
    }
    $entry.Text = $entry.Text.Replace($p.Old, $p.New)
}

# Back up all originals before writing any patched files.
foreach ($fullPath in $pending.Keys) {
    $backupPath = "$fullPath.mp4bg-original"
    if (Test-Path -LiteralPath $backupPath) {
        throw "Backup already exists: $backupPath. Restore or rename it before applying the patch again. No files have been changed."
    }
}
foreach ($fullPath in $pending.Keys) {
    $backupPath = "$fullPath.mp4bg-original"
    Copy-Item -LiteralPath $fullPath -Destination $backupPath
}
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
foreach ($fullPath in $pending.Keys) {
    $entry = $pending[$fullPath]
    $output = $entry.Text.Replace("`n", $entry.Eol)
    [System.IO.File]::WriteAllText($fullPath, $output, $utf8NoBom)
}

Write-Host "Patch applied to MuseScore Studio v4.7.8 source (commit f40e076 target)." -ForegroundColor Green
Write-Host "Original files were backed up beside each source file with the suffix .mp4bg-original."
Write-Host "This is source modification only. Build MuseScore using the official Windows build instructions."
