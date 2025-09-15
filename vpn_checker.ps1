$ErrorActionPreference = "Stop"

function Get-VPNStatus {
    try {
        # Mock VPN detection - in real scenario, you'd check actual VPN adapters
        $vpnConnections = Get-NetAdapter | Where-Object { $_.InterfaceDescription -like "*VPN*" }
        $isConnected = $vpnConnections.Count -gt 0 -and $vpnConnections[0].Status -eq "Up"
        return $isConnected
    }
    catch {
        Write-Warning "Failed to check VPN status: $_"
        return $false
    }
}

function Test-IntranetConnection {
    param(
        [string]$Target = "intranet.s3.ca"
    )
    
    try {
        $result = Test-Connection -ComputerName $Target -Count 1 -Quiet
        return $result
    }
    catch {
        Write-Warning "Failed to ping target: $_"
        return $false
    }
}

function Get-EncryptionMethod {
    # Mock encryption check - in real scenario, you'd check actual VPN configuration
    return "AES-256"
}

function New-VPNReport {
    # Create reports directory if it doesn't exist
    $reportsPath = ".\reports"
    if (-not (Test-Path -Path $reportsPath)) {
        New-Item -ItemType Directory -Path $reportsPath | Out-Null
    }

    $timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
    $vpnStatus = Get-VPNStatus
    $pingResult = Test-IntranetConnection
    $encryption = Get-EncryptionMethod

    # Generate report data
    $reportData = [PSCustomObject]@{
        Timestamp = $timestamp
        VPNStatus = if ($vpnStatus) { "Connected" } else { "Disconnected" }
        Encryption = $encryption
        PingResult = if ($pingResult) { "Success" } else { "Failed" }
    }

    # Save as CSV
    $csvPath = Join-Path $reportsPath "vpn_report_$timestamp.csv"
    $reportData | Export-Csv -Path $csvPath -NoTypeInformation

    # Save as text
    $textPath = Join-Path $reportsPath "vpn_report_$timestamp.txt"
    $textReport = @"
VPN Security Report
==================
Timestamp: $timestamp
VPN Status: $($reportData.VPNStatus)
Encryption: $($reportData.Encryption)
Ping Result: $($reportData.PingResult)
"@
    $textReport | Out-File -FilePath $textPath

    # Display warnings if needed
    if (-not $vpnStatus) {
        Write-Warning "WARNING: VPN is not connected!"
    }
    if (-not $pingResult) {
        Write-Warning "WARNING: Cannot reach intranet resource!"
    }

    Write-Host "`nReports generated:"
    Write-Host "CSV Report: $csvPath"
    Write-Host "Text Report: $textPath"
}

# Run the report
New-VPNReport
