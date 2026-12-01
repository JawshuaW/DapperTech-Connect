// DapperTech Connect modifications, 2026. Distributed under AGPL-3.0.
// Uses the original RustDesk connection model and consent controls.
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const _brand = Color(0xFF087F77);
const _mint = Color(0xFF54D6B3);

class DapperTechBrandHeader extends StatelessWidget {
  const DapperTechBrandHeader({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 14, 14, 0),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF102A30),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF24564F)),
      ),
      child: Row(children: [
        Container(
          width: 44, height: 44,
          decoration: BoxDecoration(color: const Color(0xFFE4F4F0), borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.all(4),
          child: Image.asset('assets/dappertech_icon.png'),
        ),
        const SizedBox(width: 12),
        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('DapperTech', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
          Text('CONNECT  /  REMOTE SUPPORT', style: TextStyle(color: _mint, fontSize: 9, letterSpacing: .7, fontWeight: FontWeight.w600)),
        ])),
      ]),
    );
  }
}

class DapperTechSupportPanel extends StatelessWidget {
  const DapperTechSupportPanel({super.key, required this.openAccessSettings, required this.openTechnician, required this.status});
  final VoidCallback openAccessSettings;
  final VoidCallback openTechnician;
  final Widget status;

  Future<void> _open(BuildContext context, String url) async {
    try {
      if (await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) return;
    } catch (_) { /* show a usable error rather than silently failing */ }
    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not open the website. Visit dappertech.org in your browser.')));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final surface = dark ? const Color(0xFF1B2B32) : Colors.white;
    final outline = dark ? const Color(0xFF30484C) : const Color(0xFFD8E5E3);
    final accent = dark ? _mint : _brand;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Container(
          padding: const EdgeInsets.all(19),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF102A30), Color(0xFF17463F)]),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Row(children: [Icon(Icons.shield_outlined, color: _mint, size: 19), SizedBox(width: 7), Expanded(child: Text('ATTENDED REMOTE ASSISTANCE', style: TextStyle(color: _mint, fontSize: 10, letterSpacing: .8, fontWeight: FontWeight.w700)))]),
            const SizedBox(height: 12),
            const Text('Get back to what matters.', style: TextStyle(color: Colors.white, fontSize: 23, height: 1.15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            const Text('Connect with the technician you requested. You can end the session from the connection manager.', style: TextStyle(color: Color(0xFFC4DED8), fontSize: 13, height: 1.4)),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Color(0xFF7BBEAF))),
              onPressed: () => _open(context, 'https://dappertech.org'),
              icon: const Icon(Icons.open_in_new, size: 15),
              label: const Text('Visit DapperTech'),
            ),
          ]),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: outline)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Padding(padding: const EdgeInsets.fromLTRB(13, 12, 13, 0), child: Text('Connection status', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700))),
            status,
          ]),
        ),
        const SizedBox(height: 14),
        Text('Start a support session', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        _step(context, accent, '01', 'Request help', 'Arrange a session through DapperTech first.'),
        _step(context, accent, '02', 'Share your ID privately', 'Use the connection ID on the left. Never post it or your password publicly.'),
        _step(context, accent, '03', 'Approve the request', 'Review access settings first. Use click approval for attended sessions. Only accept the technician you contacted.'),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(10), border: Border.all(color: outline)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [Icon(Icons.lock_outline, color: accent, size: 19), const SizedBox(width: 8), Expanded(child: Text('Stay in control', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)))]),
            const SizedBox(height: 6),
            Text('Do not accept unsolicited support requests. Check permissions, avoid permanent passwords for one-time support, and disconnect when finished.', style: theme.textTheme.bodySmall),
            const SizedBox(height: 5),
            TextButton.icon(onPressed: openAccessSettings, icon: const Icon(Icons.settings_outlined, size: 16), label: const Text('Review access settings')),
          ]),
        ),
        const SizedBox(height: 8),
        Wrap(spacing: 5, runSpacing: 2, children: [
          TextButton.icon(onPressed: () => _open(context, 'https://dappertech.org/healthcheck.html'), icon: const Icon(Icons.monitor_heart_outlined, size: 16), label: const Text('HealthCheck')),
          TextButton.icon(onPressed: () => _open(context, 'mailto:support@dappertech.org'), icon: const Icon(Icons.mail_outline, size: 16), label: const Text('Email support')),
          TextButton(onPressed: openTechnician, child: const Text('Technician workspace')),
        ]),
        const Divider(),
        Text('DapperTech Connect • Preview 0.1  |  Based on RustDesk 1.5.3 (AGPL-3.0).', style: theme.textTheme.bodySmall),
        const SizedBox(height: 4),
        Text('Uses the configured RustDesk network. The customer view does not lock or change existing access permissions.', style: theme.textTheme.bodySmall),
        TextButton(onPressed: () => _open(context, 'https://github.com/rustdesk/rustdesk'), child: const Align(alignment: Alignment.centerLeft, child: Text('Upstream source and license'))),
      ]),
    );
  }

  Widget _step(BuildContext context, Color accent, String number, String title, String body) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: 32, height: 32, alignment: Alignment.center,
          decoration: BoxDecoration(color: accent.withOpacity(.12), borderRadius: BorderRadius.circular(8)),
          child: Text(number, style: TextStyle(color: accent, fontWeight: FontWeight.w700))),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 3),
          Text(body, style: theme.textTheme.bodySmall),
        ])),
      ]),
    );
  }
}
