# DapperTech Connect preview 0.2

Modified from RustDesk 1.5.3, upstream commit `95cca3f661f635b3cc85c04935fe8d96d8f432ef`. Modified December 1, 2026.

0.2 builds on 0.1's working Windows portable build. Changes are limited to Flutter desktop presentation, the original native connection actions and status display, theme, Windows default main window geometry, branding assets, product metadata, and the build recipe. The customer dashboard and technician workspace use responsive cards, genuine native device/connection data, password concealment and explicit reveal/copy, links to DapperTech, temporary in-memory session notes, and a native approval-request primary action. The app continues to use upstream authentication, remote connection manager, permissions, and network configuration. No new credential handling, telemetry, silent installation, unattended access mechanism, or authentication bypass has been added.

Click-only incoming approval must still be configured through native Security settings; modes are presentation choices rather than separate security boundaries. The app does not operate a private DapperTech relay. Portable UAC limitations still apply. The native RustDesk service, application identity and configuration remain unchanged. Use a clean test PC/account, do not install alongside or over stock RustDesk, and do not use in-place updater. Verify permissions, rejection, accepted sessions, disconnection, and shutdown before distribution.

AGPL-3.0: see LICENCE and original notices. Preserve source availability for the exact version distributed, including the pinned submodules and build scripts; offer complete corresponding source beside the binary. This is not an official RustDesk product or endorsement.

Modified source and reproducible overlay: https://github.com/JawshuaW/DapperTech-Connect
Upstream: https://github.com/rustdesk/rustdesk
