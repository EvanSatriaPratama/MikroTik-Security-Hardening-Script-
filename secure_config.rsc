# Skrip Pengamanan Dasar MikroTik
/ip service
set telnet disabled=yes
set ftp disabled=yes
set www disabled=yes
set api disabled=yes
set winbox port=8291

# Firewall Drop Invalid Connections
/ip firewall filter
add action=drop chain=input connection-state=invalid comment="Drop Invalid connections"
add action=accept chain=input connection-state=established,related comment="Allow Established"
add action=drop chain=input in-interface-list=!LAN comment="Drop everything else from WAN"
