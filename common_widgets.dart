import 'package:flutter/material.dart';
import '../l10n/strings.dart';
import '../models/app_state.dart';
import '../theme/app_theme.dart';

String fmtMoney(double v) {
  final parts = v.toStringAsFixed(2).split('.');
  final intPart = parts[0].replaceAllMapped(
    RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
    (m) => '${m[1]},',
  );
  return '$intPart.${parts[1]}';
}

class ZaraiHeader extends StatelessWidget {
  final AppState state;
  final String title;
  final bool showBack;

  const ZaraiHeader({
    super.key,
    required this.state,
    required this.title,
    this.showBack = true,
  });

  @override
  Widget build(BuildContext context) {
    final s = S(state.lang);
    return Container(
      decoration: const BoxDecoration(
        gradient: AppTheme.headerGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
        boxShadow: [
          BoxShadow(color: Color(0x33064730), blurRadius: 18, offset: Offset(0, 6)),
        ],
      ),
      padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 10, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(11),
                child: Image.asset('assets/icons/icon-192.png', width: 38, height: 38),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.appName,
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      s.appSub,
                      style: const TextStyle(fontSize: 11, color: AppTheme.gold200),
                    ),
                  ],
                ),
              ),
              _HeaderChipBtn(
                icon: Icons.language_rounded,
                label: state.lang == 'ar' ? 'EN' : 'عربي',
                onTap: state.toggleLang,
              ),
              if (state.loggedIn) ...[
                const SizedBox(width: 6),
                _HeaderChipBtn(
                  icon: Icons.logout_rounded,
                  label: s.logout,
                  onTap: () {
                    state.logout();
                    Navigator.of(context).popUntil((r) => r.isFirst);
                  },
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              if (showBack)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: InkWell(
                    onTap: () => Navigator.of(context).maybePop(),
                    borderRadius: BorderRadius.circular(11),
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: const Color(0x2EFFFFFF),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 17),
                    ),
                  ),
                ),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 19,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeaderChipBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _HeaderChipBtn({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(11),
      child: Container(
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: const Color(0x24FFFFFF),
          borderRadius: BorderRadius.circular(11),
          border: Border.all(color: const Color(0x30FFFFFF)),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 16),
            const SizedBox(width: 5),
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class ServiceTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const ServiceTile({
    super.key,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.card,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppTheme.border),
            boxShadow: const [
              BoxShadow(color: Color(0x0D064730), blurRadius: 8, offset: Offset(0, 3)),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(16)),
                child: Icon(icon, color: iconColor, size: 28),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13.5,
                  color: AppTheme.textDark,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (subtitle != null && subtitle!.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11, color: AppTheme.textMuted),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> showReceiptDialog(
  BuildContext context, {
  required AppState state,
  required String title,
  required double amount,
  required String txId,
  String? token,
}) {
  final s = S(state.lang);
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(color: AppTheme.emerald100, borderRadius: BorderRadius.circular(20)),
            child: const Icon(Icons.check_circle_rounded, color: AppTheme.emerald700, size: 36),
          ),
          const SizedBox(height: 12),
          Text(s.successOp, style: const TextStyle(fontFamily: 'Cairo', fontSize: 18, color: Colors.white)),
          const SizedBox(height: 6),
          Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, color: AppTheme.textMuted)),
          const SizedBox(height: 8),
          Text('-${fmtMoney(amount)} ${s.sdg}',
              style: const TextStyle(fontFamily: 'Cairo', fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          if (token != null) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF04281B),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFF4C452)),
              ),
              child: SelectableText(
                token,
                textAlign: TextAlign.center,
                textDirection: TextDirection.ltr,
                style: const TextStyle(fontFamily: 'Cairo', fontSize: 16, letterSpacing: 1.4, color: Colors.white),
              ),
            ),
          ],
          const SizedBox(height: 10),
          Text('Ref: $txId', style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
          const SizedBox(height: 14),
          ElevatedButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(s.isAr ? 'تم' : 'Done')),
        ],
      ),
    ),
  );
}
