# NetCare network diagnostics for Windows. Reads settings and tests connectivity; changes nothing.
$cfg = Get-NetIPConfiguration | Where-Object { $_.IPv4DefaultGateway } | Select-Object -First 1
function Show($name, $ok) { "{0,-22} {1}" -f $name, $(if ($ok) { "PASS" } else { "FAIL" }) }
$report = @("NetCare report $(Get-Date)")
$report += Show "TCP/IP stack" (Test-Connection 127.0.0.1 -Count 2 -Quiet)
if ($cfg) {
  $report += "IPv4 address: $($cfg.IPv4Address.IPAddress)"
  $report += "Gateway: $($cfg.IPv4DefaultGateway.NextHop)"
  $report += "DNS servers: $($cfg.DNSServer.ServerAddresses -join ', ')"
  $report += Show "Gateway (LAN)" (Test-Connection $cfg.IPv4DefaultGateway.NextHop -Count 2 -Quiet)
} else { $report += "No default gateway found. Check cable, Wi-Fi and DHCP." }
$report += Show "Internet (8.8.8.8)" (Test-Connection 8.8.8.8 -Count 2 -Quiet)
$report += Show "DNS (google.com)" ([bool](Resolve-DnsName google.com -ErrorAction SilentlyContinue))
$report
$report | Set-Content "$env:TEMP\netcare-report.txt"
"Saved to $env:TEMP\netcare-report.txt"
