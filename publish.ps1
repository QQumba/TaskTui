<#
.SYNOPSIS
Publishes TaskTui as a single executable into the given folder.
.EXAMPLE
.\publish.ps1 C:\tools\tasktui
#>
param(
    [Parameter(Mandatory, Position = 0)]
    [string]$OutputDir
)

$ErrorActionPreference = 'Stop'

dotnet publish "$PSScriptRoot\TaskTui\TaskTui.csproj" -c Release -o $OutputDir
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "Published to $OutputDir"
