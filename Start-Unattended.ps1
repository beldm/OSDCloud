# ============================================
# OSDCloud Unattended Deployment - OSDCloud Beldm
# Windows 11 24H2 Enterprise nl-nl
# ============================================
 
$ErrorActionPreference = "Stop"
 
Write-Host "Starten van onbeheerde Windows installatie..." -ForegroundColor Cyan
 
# Importeer OSD module
Import-Module OSD -Force
 
# Uitgebreide deployment configuratie
$Global:MyOSDCloud = [ordered]@{
    # Herstart & afsluiten
    Restart               = [bool]$true
    ShutdownSetupComplete = [bool]$true
 
    # Schijf
    ClearDiskConfirm      = [bool]$false
    RecoveryPartition     = [bool]$true
 
    # Activatie & tijdzone
    OEMActivation         = [bool]$false
    SetTimeZone           = [bool]$true
 
    # Updates
    WindowsUpdate         = [bool]$true
    WindowsUpdateDrivers  = [bool]$false
    WindowsDefenderUpdate = [bool]$true
    SyncMSUpCatDriverUSB  = [bool]$false
    CheckSHA1             = [bool]$true
 
    # HP specifiek
    HPIADrivers           = [bool]$true
    HPIAFirmware          = [bool]$true
    HPIASoftware          = [bool]$false
    HPTPMUpdate           = [bool]$false
    HPBIOSUpdate          = [bool]$false
}
 
# Start volledig onbeheerde installatie
Start-OSDCloud `
    -OSName       "Windows 11 24H2 x64" `
    -OSEdition    "Enterprise" `
    -OSLanguage   "nl-nl" `
    -OSActivation "Volume" `
    -ZTI
