# Windows 11: cliente VPN nativo IKEv2 con certificado de equipo (PowerShell como administrador)
# vpn.example.com es un dominio de documentación: cámbialo por el FQDN de tu FortiGate.

Add-VpnConnection -Name "VPN-Lab" -ServerAddress "vpn.example.com" -TunnelType Ikev2 -AuthenticationMethod MachineCertificate -EncryptionLevel Required -AllUserConnection -Force

Set-VpnConnectionIPsecConfiguration -ConnectionName "VPN-Lab" -AllUserConnection -AuthenticationTransformConstants SHA256128 -CipherTransformConstants AES256 -EncryptionMethod AES256 -IntegrityCheckMethod SHA256 -DHGroup Group14 -PfsGroup None -Force
