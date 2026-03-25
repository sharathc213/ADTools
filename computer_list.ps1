Get-NetComputer | ForEach-Object {
    $hostname = $_.dnshostname ?? $_.name

    $ips = try {
        (Resolve-DnsName $hostname -Type A -ErrorAction Stop).IPAddress -join ","
    } catch {
        "NotResolved"
    }

    [PSCustomObject]@{
        Hostname = $hostname
        IPs      = $ips
        OS       = $_.operatingsystem
    }
} | Export-Csv computers.csv -NoTypeInformation