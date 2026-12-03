# Apple Business Manager + Intune Account-Driven Enrollment

**Context:** A financial-services firm with an iOS fleet, Apple Business Manager (ABM) federated with Entra ID, and Intune as the MDM. Managed Apple IDs couldn't sign in on devices, and Account-Driven Enrollment wasn't working.

## Root causes (several, layered)

1. **Role behavior changed in ABM.**
   - Managed Apple IDs with the **Staff** role now required Account-Driven Enrollment to sign in at all.
   - **Organization Administrator** accounts bypassed that requirement.
2. **Service discovery wasn't being served correctly.** The `/.well-known/com.apple.remotemanagement` JSON file on the company website was mishandled by the site's managed hosting (Nginx in front of WordPress).
3. **Supervised devices.** Devices supervised through Apple Configurator can't use Account-Driven Enrollment, which is a user-enrollment flow.
4. **An Intune-side `400` error** in the enrollment flow.

## What I did

- Fixed the hosting so the service-discovery JSON was served correctly, and kept the version value that Intune expects for this flow.
- Proved through **side-by-side testing** that role was the deciding factor: same device and network, Staff fails, Org Admin succeeds.
- **Workaround:** temporarily raise each user to Organization Administrator for their first managed-Apple-ID sign-in, then return them to Staff. The sign-in persists.
- Verified the federation, the Microsoft Enterprise SSO extension, and Microsoft Authenticator deployed as a required app.
- Captured the Intune `400` with activity IDs for a Microsoft support ticket.
- Wrote a **six-phase ABM + Intune setup guide** and a troubleshooting report with screenshots.

## Outcome

Managed Apple ID sign-in was unblocked through the role workaround, and federation, SSO, and Authenticator were confirmed in place. The proper Account-Driven Enrollment flow was **pending** the Microsoft ticket.

## Takeaways

- When an Apple platform change appears, test by role and by supervision state before blaming the MDM.
- The `.well-known` service-discovery file is web hosting, not MDM, but it breaks enrollment just the same.

Guide: [`abm-intune-ade-guide.md`](../runbooks/abm-intune-ade-guide.md)
