# =====================================
# TP4 - Regles de firewall
# Auteur : Sihem Barghouda
# =====================================

# Autoriser les connexions deja etablies
/ip firewall filter
add chain=input connection-state=established,related action=accept comment="Allow established and related"

# Autoriser les connexions ICMP (Ping)
/ip firewall filter
add chain=input protocol=icmp action=accept comment="Allow ICMP"

# Bloquer les connexions entrantes invalides
/ip firewall filter
add chain=input connection-state=invalid action=drop comment="Drop invalid connections"

# Bloquer les connexions entrantes non autorisees
/ip firewall filter
add chain=input in-interface=ether1 action=drop comment="Drop unauthorized WAN input"
