# Site-to-Site VPN: Adding Subnets (Checklist)

Written for a Cisco ASA active/standby pair; the same logic applies to any vendor.

## Before
- [ ] Confirm the **active** unit and its management address (`show failover`).
- [ ] Back up the running config of both peers.
- [ ] Get the exact new subnets from the client in writing; check they don't overlap anything on the far side.
- [ ] Write the rollback steps.
- [ ] Get change approval and a window.

## Change (both ends must match)
- [ ] Network objects / object-groups for the new subnets.
- [ ] **Crypto ACL / encryption domain**: add the new local↔remote pairs on **this** peer.
- [ ] **Same pairs, mirrored**, on the **other** peer.
- [ ] **NAT exemption** (identity NAT) so the traffic isn't translated before it enters the tunnel.
- [ ] Routes, if the new subnets aren't covered by existing ones.
- [ ] Firewall access rules, if the interface policy doesn't already allow it.

## After
- [ ] `show crypto ipsec sa peer <peer>`: a new SA for each new subnet pair, encaps/decaps counters rising.
- [ ] Test from a host in each new subnet, both directions.
- [ ] `write memory` and confirm it synced to the standby.
- [ ] Update the network documentation.

## ASDM access notes
- With WebVPN on the same interface, use `https://<address>/admin`.
- Test with TCP (`Test-NetConnection <ip> -Port 443`), not ping.
