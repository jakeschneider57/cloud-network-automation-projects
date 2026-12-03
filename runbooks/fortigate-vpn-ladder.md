# FortiGate: "Tunnel Shows Up, Users Say It's Down"

Run each step on **both** firewalls.

## 1. Is the tunnel stable?
```
diagnose vpn ike gateway list name <phase1-name>
```
- `created: <seconds> ago`: a large value means no teardown. Compare with the users' complaint time.
- IKE SA / IPsec SA `established` and rekey counts: should match the lifetimes in the phase 1 / phase 2 config.
- `DPD sent/recv`: zeros mean Dead Peer Detection isn't probing, so status ≠ reachability.

## 2. Is traffic passing, in both directions?
```
diagnose vpn tunnel list name <phase1-name>
```
For each selector (`src` / `dst` pair), compare `sentbyte` / `rcvdbyte` on **both** ends while a user reproduces the problem.

| Pattern | Likely cause |
|---|---|
| Bytes increase both ways on both ends | Tunnel is fine → go to step 3 |
| Sent on side A, not received on side B | Path/ISP or phase 2 selector mismatch |
| Received on B, B sends nothing back | Missing route or firewall policy on B for the return traffic |
| Expected selector missing | Phase 2 selector doesn't include that subnet |

## 3. Above the tunnel
- **MTU / MSS:** large packets fail, small ones work (pings work, file shares or RDP hang). Test with `ping -f -l 1372 <host>` from Windows and lower it until it passes; set `tcp-mss` on the policy.
- **DNS** across the tunnel: does the name resolve to the right internal address?
- **The application** itself: test a different service across the same tunnel.

## 4. Afterwards
- `set dpd on-idle` in phase 1 so the status means something. Schedule it: editing phase 1 renegotiates the tunnel.
