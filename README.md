# NetCare

IT troubleshooting resource for computer, software and network problems.

## Files
- index.html: guided troubleshooter, IP address checker, escalation note
- NetCare-Diagnostics.ps1: Windows checks for TCP/IP, gateway, internet and DNS

## Run locally
- Web app: double-click index.html.
- Script (PowerShell, in this folder): powershell -ExecutionPolicy Bypass -File .\NetCare-Diagnostics.ps1

## Deploy on Render
1. Upload these files to a GitHub repository.
2. Render: New > Static Site, connect the repository.
3. Build Command: empty. Publish Directory: .
4. Deploy.

## Troubleshooting order
Computer (ping 127.0.0.1), router (ping gateway), internet (ping 8.8.8.8), names (nslookup google.com).
A 169.254.x.x address means no DHCP lease. Some firewalls block ping, so a FAIL is a clue, not proof.
