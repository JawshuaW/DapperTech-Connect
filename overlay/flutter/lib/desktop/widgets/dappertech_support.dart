// DapperTech Connect modifications, 2026. AGPL-3.0.
// Native RustDesk authentication, permissions and connection manager are retained.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

const dtMint = Color(0xFF54E1BA);
const dtTeal = Color(0xFF087F77);
const dtInk = Color(0xFF092329);
const dtSite = 'https://dappertech.org';
const dtSource = 'https://github.com/JawshuaW/DapperTech-Connect';

bool dtDark(BuildContext c) => Theme.of(c).brightness == Brightness.dark;
Color dtAccent(BuildContext c) => dtDark(c) ? dtMint : dtTeal;
Color dtSurface(BuildContext c) => dtDark(c) ? const Color(0xFF142C32) : Colors.white;
Color dtCanvas(BuildContext c) => dtDark(c) ? const Color(0xFF0C2026) : const Color(0xFFF1F6F5);
Color dtBorder(BuildContext c) => dtDark(c) ? const Color(0xFF315159) : const Color(0xFFCFDEDC);
Color dtText(BuildContext c) => dtDark(c) ? const Color(0xFFEAF5F3) : const Color(0xFF162D32);
Color dtMuted(BuildContext c) => dtDark(c) ? const Color(0xFFAFC5C6) : const Color(0xFF526C70);

Future<void> dtOpen(BuildContext context, String url) async {
  try {
    if (await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) return;
  } catch (_) {}
  if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Unable to open the link. Visit dappertech.org in your browser.')));
}

class DtCard extends StatelessWidget {
  const DtCard({super.key, required this.child, this.padding = const EdgeInsets.all(14)});
  final Widget child;
  final EdgeInsets padding;
  @override
  Widget build(BuildContext context) => Container(
    padding: padding,
    decoration: BoxDecoration(color: dtSurface(context), border: Border.all(color: dtBorder(context)), borderRadius: BorderRadius.circular(14)),
    child: child,
  );
}

class DtAction extends StatelessWidget {
  const DtAction({super.key, required this.icon, required this.label, required this.onPressed, this.primary = false, this.onHero = false});
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool primary;
  final bool onHero;
  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    onPressed: onPressed,
    icon: Icon(icon, size: 17), label: Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
    style: OutlinedButton.styleFrom(
      foregroundColor: primary ? dtInk : onHero ? Colors.white : dtAccent(context),
      backgroundColor: primary ? dtMint : onHero ? const Color(0xFF173F43) : dtSurface(context),
      side: BorderSide(color: primary ? dtMint : onHero ? const Color(0xFF52817D) : dtBorder(context)),
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
      minimumSize: const Size(0, 39),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
    ),
  );
}

class DapperTechBrandHeader extends StatelessWidget {
  const DapperTechBrandHeader({super.key});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.fromLTRB(12, 12, 12, 0), padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF09282E), Color(0xFF16574F)]), borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFF347C73))),
    child: Row(children: [
      Container(width: 45, height: 45, padding: const EdgeInsets.all(5), decoration: BoxDecoration(color: const Color(0xFFE5F5F1), borderRadius: BorderRadius.circular(11)), child: Image.asset('assets/dappertech_icon.png')),
      const SizedBox(width: 10),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('DapperTech', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
        SizedBox(height: 3), Text('C O N N E C T', style: TextStyle(color: dtMint, fontSize: 11, fontWeight: FontWeight.w700)),
        SizedBox(height: 2), Text('REMOTE SUPPORT', style: TextStyle(color: Color(0xFFB6D7D1), fontSize: 9, letterSpacing: .8)),
      ])),
    ]),
  );
}

// An original, scalable decoration, not a screenshot or simulated connection.
class _DeviceArt extends StatelessWidget {
  const _DeviceArt();
  @override
  Widget build(BuildContext context) => SizedBox(width: 116, height: 100, child: Stack(alignment: Alignment.center, children: [
    Container(width: 100, height: 100, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [dtMint.withOpacity(.28), dtMint.withOpacity(0)]))),
    Transform.rotate(angle: -.14, child: Container(width: 92, height: 58, decoration: BoxDecoration(color: const Color(0xFF133D41), borderRadius: BorderRadius.circular(7), border: Border.all(color: dtMint.withOpacity(.8), width: 1.5)), padding: const EdgeInsets.all(12), child: Image.asset('assets/dappertech_icon.png'))),
    Positioned(bottom: 13, child: Transform.rotate(angle: -.14, child: Container(width: 104, height: 4, decoration: BoxDecoration(color: dtMint.withOpacity(.75), borderRadius: BorderRadius.circular(4))))),
  ]));
}

class DtHero extends StatelessWidget {
  const DtHero({super.key, required this.technician, this.actions = const [], this.child});
  final bool technician;
  final List<Widget> actions;
  final Widget? child;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF09282F), Color(0xFF104C48), Color(0xFF10323A)]), border: Border.all(color: const Color(0xFF33746D)), borderRadius: BorderRadius.circular(15)),
    child: LayoutBuilder(builder: (context, constraints) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [Icon(technician ? Icons.desktop_windows_outlined : Icons.shield_outlined, color: dtMint, size: 17), const SizedBox(width: 7), Expanded(child: Text(technician ? 'TECHNICIAN WORKSPACE' : 'REMOTE COMPUTER SUPPORT', style: const TextStyle(color: dtMint, fontSize: 10, letterSpacing: 1.1, fontWeight: FontWeight.w700)))]),
          const SizedBox(height: 11),
          Text(technician ? 'Connect to a customer.' : 'Secure remote help,', style: const TextStyle(color: Colors.white, fontSize: 26, height: 1.13, fontWeight: FontWeight.w700)),
          Text(technician ? 'Provide expert support.' : 'made simple.', style: const TextStyle(color: dtMint, fontSize: 26, height: 1.13, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text(technician ? 'Enter the ID of a customer who requested your assistance.' : 'Get help from DapperTech right on your computer. You can end the session at any time.', style: const TextStyle(color: Color(0xFFD1E8E4), fontSize: 13, height: 1.45)),
        ])),
        if (constraints.maxWidth >= 510) ...[const SizedBox(width: 16), const _DeviceArt()],
      ]),
      if (actions.isNotEmpty) ...[const SizedBox(height: 15), Wrap(spacing: 8, runSpacing: 8, children: actions)],
      if (child != null) ...[const SizedBox(height: 14), child!],
    ])),
  );
}

class DtSectionTitle extends StatelessWidget {
  const DtSectionTitle(this.label, {super.key});
  final String label;
  @override
  Widget build(BuildContext context) => Text(label, style: TextStyle(color: dtText(context), fontSize: 17, fontWeight: FontWeight.w700));
}

class _Step extends StatelessWidget {
  const _Step(this.number, this.icon, this.title, this.body);
  final String number;
  final IconData icon;
  final String title, body;
  @override
  Widget build(BuildContext context) => DtCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Row(children: [Container(width: 38, height: 36, alignment: Alignment.center, decoration: BoxDecoration(color: dtAccent(context).withOpacity(.12), borderRadius: BorderRadius.circular(9)), child: Icon(icon, color: dtAccent(context), size: 21)), const Spacer(), Text(number, style: TextStyle(color: dtAccent(context), fontWeight: FontWeight.w700, fontSize: 12))]),
    const SizedBox(height: 10), Text(title, style: TextStyle(color: dtText(context), fontWeight: FontWeight.w700, fontSize: 13)),
    const SizedBox(height: 5), Text(body, style: TextStyle(color: dtMuted(context), fontSize: 12, height: 1.35)),
  ]));
}

class DapperTechSupportPanel extends StatelessWidget {
  const DapperTechSupportPanel({super.key, required this.openAccessSettings, required this.openTechnician, required this.status});
  final VoidCallback openAccessSettings, openTechnician;
  final Widget status;
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(14, 10, 14, 18),
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      DtHero(technician: false, actions: [
        DtAction(icon: Icons.support_agent, label: 'Request support', primary: true, onPressed: () => dtOpen(context, '$dtSite/booking.html')),
        DtAction(icon: Icons.open_in_new, label: 'Website', onHero: true, onPressed: () => dtOpen(context, dtSite)),
        DtAction(icon: Icons.mail_outline, label: 'Email', onHero: true, onPressed: () => dtOpen(context, 'mailto:support@dappertech.org')),
      ]),
      const SizedBox(height: 12),
      DtCard(padding: const EdgeInsets.fromLTRB(14, 10, 14, 4), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [const DtSectionTitle('Connection status'), status])),
      const SizedBox(height: 17), const DtSectionTitle('How a support session works'), const SizedBox(height: 9),
      LayoutBuilder(builder: (context, constraints) {
        final count = constraints.maxWidth >= 680 ? 4 : constraints.maxWidth >= 320 ? 2 : 1;
        final width = (constraints.maxWidth - (count - 1) * 9) / count;
        const steps = [
          _Step('01', Icons.support_agent, 'Request help', 'Arrange your support session through DapperTech.'),
          _Step('02', Icons.copy_outlined, 'Share your ID', 'Give your ID privately to the technician you contacted.'),
          _Step('03', Icons.verified_user_outlined, 'Approve access', 'Use click approval and review the incoming request.'),
          _Step('04', Icons.cancel_outlined, 'End the session', 'Disconnect using the connection manager when finished.'),
        ];
        return Wrap(spacing: 9, runSpacing: 9, children: steps.map((s) => SizedBox(width: width, child: s)).toList());
      }),
      const SizedBox(height: 12),
      DtCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Icon(Icons.gpp_good_outlined, size: 25, color: dtAccent(context)), const SizedBox(width: 10), const Expanded(child: DtSectionTitle('Stay in control'))]),
        const SizedBox(height: 8), Text('Never accept unexpected support requests. For attended help, select Accept sessions via click in Security settings. Avoid permanent passwords and review what the technician can access.', style: TextStyle(color: dtMuted(context), fontSize: 12, height: 1.45)),
        const SizedBox(height: 9), DtAction(icon: Icons.security, label: 'Review access settings', onPressed: openAccessSettings),
      ])),
      const SizedBox(height: 10),
      Wrap(spacing: 7, runSpacing: 7, children: [
        DtAction(icon: Icons.monitor_heart_outlined, label: 'HealthCheck', onPressed: () => dtOpen(context, '$dtSite/healthcheck.html')),
        DtAction(icon: Icons.info_outline, label: 'About & license', onPressed: () => dtAbout(context)),
      ]),
      const SizedBox(height: 7), Text('DapperTech Connect 0.2 • Remote support preview', style: TextStyle(color: dtMuted(context), fontSize: 10)),
    ]),
  );
}

Future<void> dtAbout(BuildContext context) async {
  await showDialog<void>(context: context, builder: (ctx) => AlertDialog(
  title: const Text('DapperTech Connect 0.2'),
  content: const SizedBox(width: 400, child: Text('Public preview • Based on RustDesk 1.5.3 (AGPL-3.0).\n\nUses the configured RustDesk network. DapperTech does not operate a private relay in this build. Customer and technician views do not isolate access permissions. Review Security settings before a session.\n\nPortable Windows use may not allow control of elevated windows. Not an official RustDesk product.')),
  actions: [TextButton(onPressed: () => dtOpen(ctx, dtSource), child: const Text('Modified source & license')), TextButton(onPressed: () => dtOpen(ctx, 'https://github.com/rustdesk/rustdesk'), child: const Text('Upstream source')), TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close'))],
));
}

class DtTechnicianTools extends StatefulWidget {
  const DtTechnicianTools({super.key});
  @override
  State<DtTechnicianTools> createState() => _DtTechnicianToolsState();
}
class _DtTechnicianToolsState extends State<DtTechnicianTools> {
  String _notes = '';
  Future<void> _editNotes() async {
    final controller = TextEditingController(text: _notes);
    final result = await showDialog<String>(context: context, builder: (ctx) => AlertDialog(
      title: const Text('Session notes'),
      content: SizedBox(width: 420, child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Temporary notes only. Not uploaded or saved to disk. Do not enter passwords or sensitive customer information.'),
        const SizedBox(height: 12), TextField(controller: controller, maxLines: 6, decoration: const InputDecoration(hintText: 'Issue, work completed, next steps...')),
      ])),
      actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')), TextButton(onPressed: () async { await Clipboard.setData(ClipboardData(text: controller.text)); }, child: const Text('Copy')), TextButton(onPressed: () => Navigator.of(ctx).pop(controller.text), child: const Text('Keep for this run'))],
    ));
    if (mounted && result != null) setState(() => _notes = result);
    // Wait for the dialog route's exit animation before disposing its controller.
    Future<void>.delayed(const Duration(milliseconds: 350), controller.dispose);
  }
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Wrap(spacing: 7, runSpacing: 7, children: [
      DtAction(icon: Icons.monitor_heart_outlined, label: 'HealthCheck', onPressed: () => dtOpen(context, '$dtSite/healthcheck.html')),
      DtAction(icon: Icons.description_outlined, label: 'Session notes', onPressed: _editNotes),
      DtAction(icon: Icons.open_in_new, label: 'DapperTech website', onPressed: () => dtOpen(context, dtSite)),
    ]),
    const SizedBox(height: 7), Text('Confirm the customer requested help. Request approval, work within granted permissions, and disconnect when done.', style: TextStyle(color: dtMuted(context), fontSize: 11, height: 1.35)),
  ]);
}
