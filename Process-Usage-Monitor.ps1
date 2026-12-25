
$durationSeconds = 30
$cpuThreshold    = 30
$ramThreshold    = 500MB

Write-Output "### SIP EVENT BEGINS ###"

$usageLog = @{}
$endTime  = (Get-Date).AddSeconds($durationSeconds)

while ((Get-Date) -lt $endTime) {
    $processes = Get-Process | Where-Object { $_.CPU -ne $null }

    foreach ($proc in $processes) {
        try {
            $pid  = $proc.Id
            $name = $proc.ProcessName
            $cpu  = $proc.CPU
            $ram  = $proc.WorkingSet64

            if (-not $usageLog.ContainsKey($pid)) {
                $usageLog[$pid] = @{
                    Name   = $name
                    MaxCPU = 0
                    MaxRAM = 0
                }
            }

            $usageLog[$pid].MaxCPU = [math]::Max($usageLog[$pid].MaxCPU, $cpu)
            $usageLog[$pid].MaxRAM = [math]::Max($usageLog[$pid].MaxRAM, $ram)
        }
        catch {
            continue
        }
    }

    Start-Sleep -Seconds 1
}

Write-Output "`n--- Apps Using High CPU or RAM ---"

$highUsage = $usageLog.GetEnumerator() | Where-Object {
    ($_.Value.MaxCPU -ge $cpuThreshold) -or ($_.Value.MaxRAM -ge $ramThreshold)
} | Sort-Object { $_.Value.MaxCPU } -Descending

if ($highUsage.Count -eq 0) {
    Write-Output "No apps exceeded usage thresholds in the last $durationSeconds seconds."
}
else {
    foreach ($entry in $highUsage) {
        $name  = $entry.Value.Name
        $cpu   = "{0:N1}" -f $entry.Value.MaxCPU
        $ramMB = [math]::Round($entry.Value.MaxRAM / 1MB, 1)

        Write-Output "[$name] - Max CPU: $cpu%, Max RAM: $ramMB MB"
    }
}

Write-Output "### SIP EVENT ENDS ###"
