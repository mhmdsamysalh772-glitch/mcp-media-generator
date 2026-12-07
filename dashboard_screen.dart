import 'package:flutter/material.dart';
import '../l10n/strings.dart';
import '../models/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'service_screens.dart';

class DashboardScreen extends StatelessWidget {
  final AppState state;
  const DashboardScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final s = S(state.lang);
    final balStr = state.hideBalance ? '•••••••' : fmtMoney(state.balance);

    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: state, title: s.services, showBack: false),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
              children: [
                // Balance Hero Card
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF053A27), Color(0xFF0C6B48), Color(0xFF138F60)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: const [BoxShadow(color: Color(0x3D053A27), blurRadius: 22, offset: Offset(0, 10))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(s.availBalance, style: const TextStyle(color: Color(0xFFB9E2CE), fontSize: 13)),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0x24FFFFFF),
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text('#${state.username}', style: const TextStyle(color: AppTheme.gold200, fontSize: 12)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              '$balStr ${s.sdg}',
                              style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 25,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: state.toggleBalance,
                            style: IconButton.styleFrom(backgroundColor: const Color(0x24FFFFFF)),
                            icon: Icon(
                              state.hideBalance ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.gold500,
                                foregroundColor: Colors.white,
                                minimumSize: const Size.fromHeight(42),
                              ),
                              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => InternalTransferScreen(state: state))),
                              icon: const Icon(Icons.swap_horiz_rounded, size: 19, color: Colors.white),
                              label: Text(s.quickTransfer, style: const TextStyle(fontSize: 13, color: Colors.white)),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: const BorderSide(color: Color(0x45FFFFFF)),
                                minimumSize: const Size.fromHeight(42),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                              ),
                              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ElectricityMenuScreen(state: state))),
                              icon: const Icon(Icons.bolt_rounded, size: 19),
                              label: Text(s.buyElec, style: const TextStyle(fontFamily: 'Cairo', fontSize: 13)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Text(s.mainSections, style: const TextStyle(fontFamily: 'Cairo', fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 1.05,
                  children: [
                    ServiceTile(
                      icon: Icons.swap_horiz_rounded,
                      iconBg: const Color(0x4210B981),
                      iconColor: Colors.white,
                      title: s.transfers,
                      subtitle: s.transfersSub,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TransfersMenuScreen(state: state))),
                    ),
                    ServiceTile(
                      icon: Icons.description_rounded,
                      iconBg: const Color(0x423B82F6),
                      iconColor: Colors.white,
                      title: s.inquiries,
                      subtitle: s.inquiriesSub,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => InquiriesMenuScreen(state: state))),
                    ),
                    ServiceTile(
                      icon: Icons.bolt_rounded,
                      iconBg: const Color(0x47D9A441),
                      iconColor: Colors.white,
                      title: s.publicServices,
                      subtitle: s.publicServicesSub,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PublicServicesMenuScreen(state: state))),
                    ),
                    ServiceTile(
                      icon: Icons.fact_check_rounded,
                      iconBg: const Color(0x428B5CF6),
                      iconColor: Colors.white,
                      title: s.requests,
                      subtitle: s.requestsSub,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RequestsMenuScreen(state: state))),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Card(
                  color: AppTheme.card,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: const BorderSide(color: AppTheme.border),
                  ),
                  child: ListTile(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AccountMgmtScreen(state: state))),
                    leading: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(color: const Color(0x4214B8A6), borderRadius: BorderRadius.circular(14)),
                      child: const Icon(Icons.manage_accounts_rounded, color: Color(0xFF0D7A72)),
                    ),
                    title: Text(s.accountMgmt, style: const TextStyle(fontFamily: 'Cairo', fontSize: 14.5)),
                    subtitle: Text(s.accountMgmtSub, style: const TextStyle(fontSize: 12)),
                    trailing: const Icon(Icons.chevron_right_rounded),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(s.recentOps, style: const TextStyle(fontFamily: 'Cairo', fontSize: 16, fontWeight: FontWeight.bold)),
                    TextButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MiniStatementScreen(state: state))),
                      child: Text(s.seeAll),
                    ),
                  ],
                ),
                Card(
                  color: AppTheme.card,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: const BorderSide(color: AppTheme.border)),
                  child: Column(
                    children: state.transactions.take(3).map((tx) {
                      final isPos = tx.amount > 0;
                      return ListTile(
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isPos ? const Color(0x4210B981) : const Color(0x47D9A441),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            tx.type == 'elec'
                                ? Icons.bolt_rounded
                                : (tx.type == 'tel' ? Icons.cell_tower_rounded : Icons.swap_horiz_rounded),
                            color: Colors.white,
                          ),
                        ),
                        title: Text(tx.title, style: const TextStyle(fontFamily: 'Cairo', fontSize: 13.5)),
                        subtitle: Text('${tx.date} • ${tx.id}', style: const TextStyle(fontSize: 11.5)),
                        trailing: Text(
                          '${isPos ? "+" : ""}${fmtMoney(tx.amount)}',
                          textDirection: TextDirection.ltr,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            color: isPos ? const Color(0xFFA7F3D0) : Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppTheme.emerald600,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: const BorderSide(color: Colors.white, width: 3)),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => QrTransferScreen(state: state))),
        child: const Icon(Icons.qr_code_scanner_rounded),
      ),
      bottomNavigationBar: BottomAppBar(
        color: const Color(0xFF042217),
        notchMargin: 6,
        height: 64,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavBtn(icon: Icons.home_rounded, label: s.home, active: true, onTap: () {}),
            _NavBtn(
              icon: Icons.swap_horiz_rounded,
              label: s.transfers,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TransfersMenuScreen(state: state))),
            ),
            const SizedBox(width: 44),
            _NavBtn(
              icon: Icons.grid_view_rounded,
              label: s.services,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PublicServicesMenuScreen(state: state))),
            ),
            _NavBtn(
              icon: Icons.settings_rounded,
              label: s.accountMgmt,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AccountMgmtScreen(state: state))),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _NavBtn({required this.icon, required this.label, this.active = false, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = active ? Colors.white : AppTheme.textMuted;
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: c, size: 22),
          Text(label, style: TextStyle(color: c, fontSize: 10.5, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
