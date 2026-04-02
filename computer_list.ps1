Get-NetComputer | ForEach-Object {
 
    if ($_.dnshostname) {
        $hostname = $_.dnshostname
    } else {
        $hostname = $_.name
    }
 
    $ips = @()
    try {
        $ips = (Resolve-DnsName $hostname -Type A -ErrorAction Stop |
               Where-Object { $_.IPAddress } |
               Select-Object -ExpandProperty IPAddress)
    } catch {
        $ips = "NotResolved"
    }
 
    [PSCustomObject]@{
        Hostname = $hostname
        IPs      = ($ips -join ",")
        OS       = $_.operatingsystem
        Enabled  = $_.useraccountcontrol
    }
 
} | Export-Csv computers.csv -NoTypeInformation
