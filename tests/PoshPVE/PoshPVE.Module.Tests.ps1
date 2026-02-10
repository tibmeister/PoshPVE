Describe 'PoshPVE metadata module' {
    It 'declares required child modules in the manifest' {
        $manifestPath = Join-Path -Path $PSScriptRoot -ChildPath '../../src/PoshPVE/PoshPVE.psd1'
        $manifest = Test-ModuleManifest -Path $manifestPath

        $requiredNames = $manifest.RequiredModules | ForEach-Object { $_.Name }

        $requiredNames | Should -Contain 'PoshPVE.Core'
        $requiredNames | Should -Contain 'PoshPVE.Storage'
        $requiredNames | Should -Contain 'PoshPVE.Networking'
    }

    It 'exports no functions' {
        $manifestPath = Join-Path -Path $PSScriptRoot -ChildPath '../../src/PoshPVE/PoshPVE.psd1'
        $manifest = Test-ModuleManifest -Path $manifestPath

        @($manifest.ExportedFunctions.Keys).Count | Should -Be 0
    }
}
