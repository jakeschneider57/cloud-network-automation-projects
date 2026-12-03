# ABM + Intune Account-Driven Enrollment: Six Phases

## Phase 1: Apple Business Manager basics
- Verify the company domain in ABM; plan for **domain capture** deadlines if personal Apple IDs already use it.
- Decide roles: **Staff** for users, **Organization Administrator** for admins only.

## Phase 2: Federation with Entra ID
- ABM → *Preferences → Accounts* → federate with Microsoft Entra ID.
- Managed Apple IDs are created as users sign in with their Entra credentials.

## Phase 3: Intune ↔ Apple
- Apple MDM push certificate in Intune.
- For automated (corporate) enrollment: ABM MDM server + enrollment program token in Intune.

## Phase 4: Service discovery (Account-Driven Enrollment)
- Host `https://<domain>/.well-known/com.apple.remotemanagement` as JSON with the Intune base URL and the version value Intune documents for user enrollment.
- Verify with a browser **and** `curl -i`: status 200, correct content type, no redirect to a login page. Managed WordPress hosting may need a custom rule to serve the file.

## Phase 5: Enrollment profile & apps
- Intune → Apple enrollment → *Account-driven user enrollment* profile assigned to the right users.
- Microsoft Authenticator as a **required** app; the Enterprise SSO extension profile.

## Phase 6: Test & roll out
- Test on an **unsupervised** device (Configurator-supervised devices can't use Account-Driven Enrollment).
- Settings → General → VPN & Device Management → *Sign in to work or school account*.

## Known issue & workaround
- **Staff-role managed Apple IDs can't sign in, Org Admins can.** Temporary workaround: raise the user to Organization Administrator, complete the first sign-in on the device, then return them to Staff. The sign-in persists.
- Intune errors during enrollment: record the activity ID and timestamp for a support ticket.
