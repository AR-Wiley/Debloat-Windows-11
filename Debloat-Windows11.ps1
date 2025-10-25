function Debloat-Windows11 {

    $apps = @("Spotify",
        "Microsoft.549981C3F5F10", # cortana
        "Microsoft.MicrosoftSolitaireCollection", # microsoft solitaire collection
        "microsoft.windowscommunicationsapps", # mail and calendar
        "Microsoft.WindowsCamera" # camera,
        "Microsoft.BingWeather", # weather
        "windowsmaps", # maps
        "Microsoft.BingNews", # news
        "Clipchamp", #  clipchamp
        "WindowsSoundRecorder", # sound recorder
        "Microsoft.MicrosoftStickyNotes", # sticky notes"
        "Microsoft.Microsoft3DViewer", # 3d viewer
        "Microsoft.Windows.Copilot", # copilot
        "Microsoft.Getstarted", # tips
        "Microsoft.ZuneVideo" # movies and video
      )

 
    $InstalledApps = (Get-AppxPackage -AllUsers).Name

    # Filter only installed apps
    $apps = $apps | Where-Object { $InstalledApps -contains $_ }

    $AppRemovalSuccess = @()
    $AppRemovalFailure = @() 

    foreach ($app in $apps) {
        try {
            Get-AppxPackage -AllUsers -Name $app | Remove-AppxPackage -ErrorAction Stop
            $AppRemovalSuccess += $app
        } catch {
            $AppRemovalFailure += $app
        }
    }

    Write-Host "The following apps have been removed:" -ForegroundColor Green
    $AppRemovalSuccess | ForEach-Object { Write-Host " - $_" }

    if ($AppRemovalFailure.Count -gt 0) {
        Write-Host "The following apps failed to remove:" -ForegroundColor Yellow
        $AppRemovalFailure | ForEach-Object { Write-Host " - $_" }
    }

    return @{
        Removed = $AppRemovalSuccess
        Failed  = $AppRemovalFailure
    }

}

 
function Remove-Microsoft365 {

    $OfficePackages = Get-Package | Where-Object { $_.Name -match "office" }

    $365RemovalSuccess = @()
    $365RemovalFailure = @() 

    foreach ($package in $OfficePackages) {
        try {
            Uninstall-Package -Name $package.Name -Force -ErrorAction Stop
            $365RemovalSuccess += $package.Name
        } catch {
            $365RemovalFailure += $package.Name
        }
    }

    Write-Host "The following Microsoft 365 components have been removed:" -ForegroundColor Green
    $365RemovalSuccess | ForEach-Object { Write-Host " - $_" }

    if ($365RemovalFailure.Count -gt 0) {
        Write-Host "The following failed to remove:" -ForegroundColor Yellow
        $365RemovalFailure | ForEach-Object { Write-Host " - $_" }
    }

    return @{
        Removed = $365RemovalSuccess
        Failed  = $365RemovalFailure
    }

}

 
