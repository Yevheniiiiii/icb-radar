#!/usr/bin/env bash
# Read-only helper; specify two already-existing n8n containers.
set -euo pipefail
[[ $# -eq 2 && "$1" != "$2" ]] || { echo 'usage: bash scripts/check-isolation.sh OFFICE_CONTAINER RADAR_CONTAINER'; exit 2; }
docker inspect "$1" "$2" | python3 -c '
import json,sys
a,b=json.load(sys.stdin)
def mounts(d):
    return {m["Source"] for m in d.get("Mounts",[]) if m.get("Source")}
def ports(d):
    return {(p.get("HostIp"),p.get("HostPort")) for v in (d["HostConfig"].get("PortBindings") or {}).values() for p in (v or [])}
def net(d):
    return set(d["NetworkSettings"].get("Networks") or {})
shared_mounts=mounts(a)&mounts(b)
shared_networks=net(a)&net(b)
shared_ports=ports(a)&ports(b)
print("DISTINCT_CONTAINERS",a["Id"]!=b["Id"])
print("SHARED_MOUNTS",len(shared_mounts))
print("SHARED_NETWORKS",len(shared_networks))
print("SHARED_PORT_BINDINGS",len(shared_ports))
print("RADAR_LOOPBACK_ONLY",all(ip in ("127.0.0.1","::1") for ip,_ in ports(b)))
if shared_mounts or shared_networks or shared_ports or not ports(b) or not all(ip in ("127.0.0.1","::1") for ip,_ in ports(b)): raise SystemExit(1)
'
