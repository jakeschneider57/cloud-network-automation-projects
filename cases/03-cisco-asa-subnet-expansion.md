# Cisco ASA Site-to-Site Subnet Expansion

**Context:** A client's Cisco ASA pair (active/standby failover) carried a site-to-site IPsec tunnel. A new office needed two more subnets added to that tunnel. **Status: in progress.**

## What I established

**Managing an HA pair**
- Make changes on the **active** unit's management address; configuration replicates to the standby.
- Confirm which unit is active before connecting.

**Getting into ASDM**
- When the WebVPN portal shares the outside interface, ASDM is reached at `https://<address>/admin`.
- Test reachability with `Test-NetConnection -Port 443` / `22` instead of ping, since ASA outside interfaces often drop ICMP.
- Keep VPN-portal credentials and ASA admin credentials separate, so a typo on one doesn't lock out the other.

**The change checklist**
- NAT exemption (identity NAT) rules for the new subnets.
- Crypto ACL / encryption domain updated on **both** endpoints. A mismatch means phase 2 won't build for the new networks.
- Routes on each side, if not already covered.
- A risk assessment, a saved configuration backup, written rollback steps, and **client confirmation before touching the config**.

## Outcome

The method and checklist are complete. Changes are waiting on confirmation of the ASA management address before ASDM work starts.

## Takeaways

- Most "new subnet won't pass traffic" problems are a one-sided encryption-domain change or a missing NAT exemption.
- On firewalls, the rollback plan comes before the change, not after.

Checklist: [`s2s-subnet-addition-checklist.md`](../runbooks/s2s-subnet-addition-checklist.md)
