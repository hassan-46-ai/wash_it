import 'package:flutter/material.dart';
import '../../core/glass.dart';
import '../../core/theme.dart';
import '../../core/utils.dart';
import '../../models/models.dart';
import '../../state/app_state.dart';
import '../auth.dart';
import 'home_tab.dart';
import 'orders_tab.dart';

class CustomerShell extends StatefulWidget {
  const CustomerShell({super.key});
  @override
  State<CustomerShell> createState() => _CustomerShellState();
}

class _CustomerShellState extends State<CustomerShell> {
  int tab = 0;
  @override
  Widget build(BuildContext context) => GlassScaffold(
        body: IndexedStack(index: tab, children: const [HomeTab(), OrdersTab(), ProfileTab()]),
        bottom: GlassNav(index: tab, onChanged: (i) => setState(() => tab = i), items: const [
          (Icons.home_rounded, 'Home'),
          (Icons.receipt_long_rounded, 'Orders'),
          (Icons.person_rounded, 'Profile'),
        ]),
      );
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});
  Widget _row(IconData i, String t) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(children: [Icon(i, color: kAccent), const SizedBox(width: 12), Expanded(child: Text(t))]));

  @override
  Widget build(BuildContext context) {
    final p = AppScope.of(context).profile;
    return ListView(padding: const EdgeInsets.fromLTRB(16, 24, 16, 110), children: [
      Center(child: Avatar(p.name, r: 44)),
      const SizedBox(height: 10),
      Center(child: Text(p.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800))),
      const SizedBox(height: 20),
      GlassCard(
        child: Column(children: [
          _row(Icons.phone, p.phone),
          _row(Icons.directions_car, p.car),
          _row(Icons.location_on, p.address),
          if (p.source.isNotEmpty) _row(Icons.campaign, 'Found us via ${p.source}'),
        ]),
      ),
      PrimaryButton('Log out', icon: Icons.logout, onTap: () {
        AppScope.of(context).signOut();
        goTo(context, const AuthScreen());
      }),
    ]);
  }
}
