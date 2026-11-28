/interface vlan
add name=vlan-guest vlan-id=30 interface=ether2

/ip address
add address=192.168.30.1/24 interface=vlan-guest

/ip pool
add name=pool-guest ranges=192.168.30.100-192.168.30.200
