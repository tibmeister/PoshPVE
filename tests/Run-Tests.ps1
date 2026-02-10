[CmdletBinding()]
param()

Set-StrictMode -Version Latest

if (-not (Get-Module -ListAvailable -Name Pester)) {
    throw 'Pester is required to run tests. Install it with: Install-Module Pester -Scope CurrentUser'
}

$testRoot = Join-Path -Path $PSScriptRoot -ChildPath '.'
Invoke-Pester -Path $testRoot -Output Detailed
