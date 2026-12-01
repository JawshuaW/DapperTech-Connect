# DapperTech Connect preview 0.1

Modified from RustDesk 1.5.3, upstream commit `95cca3f661f635b3cc85c04935fe8d96d8f432ef`. Modified December 1, 2026.

Changes: Windows home customer/technician views, original live ID and password display, copy ID action, support links, brand header, teal theme, icons and Windows resource product description. Native connection manager, permission prompts, transport, authentication and server settings remain upstream. Customer view is a UI choice, not a security boundary. No silent installs, new credentials, telemetry or access bypasses added.

AGPL-3.0: see LICENCE and original notices. Before distribution, host complete corresponding source (including changes, pinned submodules and build scripts), offer a clear corresponding-source link with binaries, and review third-party notices. This preview is not an official RustDesk product.

The upstream app identity, internal executable name, service and configuration remain RustDesk for interoperability. Test on a separate clean Windows account or VM; do not run alongside an installed copy, and do not install or update over it. The source archive omits the Git submodule and generated bridge; use the supplied build kit to restore the exact revision.
