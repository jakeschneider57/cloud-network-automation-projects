# FortiGate VPN: "Down" While the GUI Says "Up"

**Context:** Two client sites, each behind a FortiGate (FortiOS 7.6), connected by an IKEv2 site-to-site tunnel. The customer reported the VPN down; both firewalls' GUIs showed it **Up**.

## Key finding

The GUI status is a summary, not proof. The CLI told a more precise story:

| Evidence | Meaning |
|---|---|
| `diagnose vpn ike gateway list`: tunnel `created` over **9 days** earlier | The tunnel had **not** torn down or flapped |
| IKE/IPsec SA counters matched the scheduled rekey intervals | Rekeys were normal |
| A second management tunnel showed a genuine recent rebuild | A built-in "control case": a real flap looks different |
| `DPD sent/recv: 00000000/00000000` | Dead Peer Detection wasn't probing, so "up" said nothing about whether traffic passed |

## What I did

1. Walked the engineer through a layered CLI diagnosis that separates **tunnel continuity** from **traffic flow**.
2. Worked out which side was initiator and which was responder.
3. Ran `diagnose vpn tunnel list name <tunnel>` on **both** ends and compared per-selector `sentbyte` / `rcvdbyte`. This is the test that tells a one-way black hole (routing or policy gap) from a healthy tunnel.
4. Explained that if bytes are healthy in both directions, the fault is **above the tunnel**: DNS across the tunnel, the application, or **MTU**. All of these look exactly like "the VPN is down" to users.
5. Recommended `set dpd on-idle` so the status reflects real reachability. Scheduled it for later, because editing phase 1 renegotiates the tunnel.

## Outcome

Proved the tunnel hadn't flapped and moved the investigation to the traffic layer, with the exact commands to close it out. The customer's final root cause was **not recorded** in my notes.

## Takeaways

- "Up" on a dashboard is a claim. SA age, rekey counters, and byte counters are evidence.
- Compare **both** ends. One-way traffic is invisible from a single side.

Runbook: [`fortigate-vpn-ladder.md`](../runbooks/fortigate-vpn-ladder.md)
