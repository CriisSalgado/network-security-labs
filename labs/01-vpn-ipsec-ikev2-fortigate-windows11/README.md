# 01 · Acceso remoto IPsec IKEv2 con el cliente nativo de Windows 11

![Esquema del laboratorio](esquema.png)

## Por qué
FortiOS 7.6.3 eliminó el modo túnel de SSL VPN ([guía oficial de Fortinet](https://docs.fortinet.com/document/fortigate/7.6.5/administration-guide/155142)).
Este lab migra el acceso remoto a **IPsec IKEv2 con certificados** usando el cliente VPN que ya
trae Windows 11, sin instalar software adicional.

*Why: FortiOS 7.6.3 removed SSL VPN tunnel mode. This lab moves remote access to IKEv2 with
machine certificates using the built-in Windows 11 VPN client.*

## Diseño
| Elemento | Valor en el lab |
|---|---|
| Cifrado | IKEv2 · AES-256 · SHA-256 · DH 14 · PFS desactivado en fase 2 |
| Autenticación | Certificado de equipo emitido por una CA propia (`CA-LAB`); sin usuario ni contraseña |
| Revocación | Al revocar un certificado, el FortiGate lo rechaza en cuanto descarga la CRL actualizada |
| Túnel | Completo: todo el tráfico del cliente pasa por el FortiGate |
| Pool de clientes | `198.51.100.10`–`198.51.100.250`, DNS `192.0.2.53` |
| FQDN del FortiGate | `vpn.example.com` |

## Configuración
- FortiGate: [`fortigate.conf`](fortigate.conf). Usa el usuario de tipo *peer* `PEER-LAB` y las
  fases 1 (`VPN-WIN11`) y 2 (`VPN-WIN11-P2`).
- Windows 11: [`windows.ps1`](windows.ps1). Crea la conexión para todos los usuarios y fija los
  mismos parámetros criptográficos.

## Lo que me costó horas
- Con **FortiClient instalado**, el cliente nativo falló con el **error 1222**.
- Windows renegocia la fase 2 **sin PFS**: déjalo desactivado en ambos lados.
- **IPv6**: si no lo controlas, el tráfico sale por fuera del túnel.

## Verificación
FortiGate:
```
get vpn ipsec tunnel summary
diagnose vpn ike gateway list
```
Windows (PowerShell):
```
Get-VpnConnection -AllUserConnection
rasdial "VPN-Lab"
```

## Qué no cubre esta versión
Emisión de los certificados (CA, plantillas y despliegue del certificado de equipo), políticas de
firewall del túnel ni control de IPv6. Están fuera de este primer lab.
