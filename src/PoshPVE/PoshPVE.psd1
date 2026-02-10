@{
    RootModule        = ''
    ModuleVersion     = '0.3.0'
    GUID              = '40583f67-832c-4777-ad44-e9e48fd41270'
    Author            = 'Jody L. Whitlock'
    CompanyName       = 'PoshPVE Contributors'
    Copyright         = '(c) 2026 Jody L. Whitlock and contributors. All rights reserved.'
    Description       = 'Metadata module for the PoshPVE suite. Declares child module dependencies.'
    PowerShellVersion = '7.2'
    CompatiblePSEditions = @('Core', 'Desktop')
    RequiredModules   = @(
        @{ ModuleName = 'PoshPVE.Core'; ModuleVersion = '0.1.0' },
        @{ ModuleName = 'PoshPVE.Storage'; ModuleVersion = '0.1.0' },
        @{ ModuleName = 'PoshPVE.Networking'; ModuleVersion = '0.1.0' }
    )
    FunctionsToExport = @()
    CmdletsToExport   = @()
    VariablesToExport = @()
    AliasesToExport   = @()
    PrivateData       = @{
        PSData = @{
            LicenseUri = 'https://www.gnu.org/licenses/gpl-3.0.en.html'
            ProjectUri = 'https://github.com/tibmeister/PoshPVE'
            Tags       = @('Proxmox', 'PVE', 'PowerShell', 'MetaModule')
            Prerelease = 'preview1'
        }
    }
}
