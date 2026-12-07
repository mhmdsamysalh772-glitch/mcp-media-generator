import 'dart:math';
import 'package:flutter/material.dart';
import '../l10n/strings.dart';
import '../models/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

// 1. TRANSFERS
class TransfersMenuScreen extends StatelessWidget {
  final AppState state;
  const TransfersMenuScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final s = S(state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: state, title: s.transfers),
          Expanded(
            child: GridView.count(
              padding: const EdgeInsets.all(16),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                ServiceTile(
                  icon: Icons.qr_code_2_rounded,
                  iconBg: const Color(0x4210B981),
                  iconColor: Colors.white,
                  title: s.qrTransfer,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => QrTransferScreen(state: state))),
                ),
                ServiceTile(
                  icon: Icons.people_alt_rounded,
                  iconBg: const Color(0x4214B8A6),
                  iconColor: Colors.white,
                  title: s.listTransfer,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ListTransferScreen(state: state))),
                ),
                ServiceTile(
                  icon: Icons.account_balance_rounded,
                  iconBg: const Color(0x423B82F6),
                  iconColor: Colors.white,
                  title: s.internalTransfer,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => InternalTransferScreen(state: state))),
                ),
                ServiceTile(
                  icon: Icons.volunteer_activism_rounded,
                  iconBg: const Color(0x47F43F5E),
                  iconColor: Colors.white,
                  title: s.donations,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DonationScreen(state: state))),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class QrTransferScreen extends StatefulWidget {
  final AppState state;
  const QrTransferScreen({super.key, required this.state});

  @override
  State<QrTransferScreen> createState() => _QrTransferScreenState();
}

class _QrTransferScreenState extends State<QrTransferScreen> {
  final _targetCtrl = TextEditingController(text: 'MRCH-77102');
  final _amtCtrl = TextEditingController(text: '12500');

  @override
  Widget build(BuildContext context) {
    final s = S(widget.state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: widget.state, title: s.qrTransfer),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  color: AppTheme.card,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text('#${widget.state.username} • ${widget.state.fullName}', style: const TextStyle(fontFamily: 'Cairo')),
                        const SizedBox(height: 12),
                        Container(
                          color: Colors.white,
                          width: 156,
                          height: 156,
                          decoration: BoxDecoration(
                            border: Border.all(color: AppTheme.border, width: 2),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: CustomPaint(painter: _SimpleQrPainter(widget.state.username)),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Card(
                  color: AppTheme.card,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        TextField(controller: _targetCtrl, decoration: InputDecoration(labelText: s.isAr ? 'رمز التاجر' : 'Merchant QR')),
                        const SizedBox(height: 12),
                        TextField(controller: _amtCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.amount)),
                        const SizedBox(height: 14),
                        ElevatedButton(
                          onPressed: () {
                            final amt = double.tryParse(_amtCtrl.text) ?? 0;
                            final tx = widget.state.executeDebit('دفع QR: ${_targetCtrl.text}', amt, 'tr');
                            if (tx == null) {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.insufficient)));
                              return;
                            }
                            showReceiptDialog(context, state: widget.state, title: _targetCtrl.text, amount: amt, txId: tx);
                          },
                          child: Text(s.confirm),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SimpleQrPainter extends CustomPainter {
  final String seedText;
  _SimpleQrPainter(this.seedText);

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = AppTheme.emerald950;
    const n = 15;
    final cell = size.width / n;
    var hash = seedText.hashCode;
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        final corner = (r < 4 && c < 4) || (r < 4 && c >= n - 4) || (r >= n - 4 && c < 4);
        hash = (hash * 1103515245 + 12345) & 0x7fffffff;
        if (corner || (hash % 3 == 0)) {
          canvas.drawRect(Rect.fromLTWH(c * cell + 2, r * cell + 2, cell - 2, cell - 2), p);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ListTransferScreen extends StatefulWidget {
  final AppState state;
  const ListTransferScreen({super.key, required this.state});
  @override
  State<ListTransferScreen> createState() => _ListTransferScreenState();
}

class _ListTransferScreenState extends State<ListTransferScreen> {
  String? _selectedId;
  final _amtCtrl = TextEditingController(text: '25000');

  @override
  void initState() {
    super.initState();
    if (widget.state.beneficiaries.isNotEmpty) _selectedId = widget.state.beneficiaries.first.id;
  }

  @override
  Widget build(BuildContext context) {
    final s = S(widget.state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: widget.state, title: s.listTransfer),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (widget.state.beneficiaries.isEmpty)
                  Text(s.isAr ? 'لا توجد حسابات محفوظة.' : 'No saved accounts.')
                else
                  Card(
                    color: AppTheme.card,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          DropdownButtonFormField<String>(
                            value: _selectedId,
                            items: widget.state.beneficiaries
                                .map((b) => DropdownMenuItem(value: b.id, child: Text('${b.name} (${b.account})')))
                                .toList(),
                            onChanged: (v) => setState(() => _selectedId = v),
                          ),
                          const SizedBox(height: 12),
                          TextField(controller: _amtCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.amount)),
                          const SizedBox(height: 14),
                          ElevatedButton(
                            onPressed: () {
                              final ben = widget.state.beneficiaries.firstWhere((b) => b.id == _selectedId);
                              final amt = double.tryParse(_amtCtrl.text) ?? 0;
                              final tx = widget.state.executeDebit('تحويل إلى ${ben.name}', amt, 'tr');
                              if (tx == null) {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.insufficient)));
                                return;
                              }
                              showReceiptDialog(context, state: widget.state, title: ben.name, amount: amt, txId: tx);
                            },
                            child: Text(s.confirm),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class InternalTransferScreen extends StatefulWidget {
  final AppState state;
  const InternalTransferScreen({super.key, required this.state});
  @override
  State<InternalTransferScreen> createState() => _InternalTransferScreenState();
}

class _InternalTransferScreenState extends State<InternalTransferScreen> {
  final _acctCtrl = TextEditingController();
  final _amtCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final s = S(widget.state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: widget.state, title: s.internalTransfer),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  color: AppTheme.card,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        TextField(controller: _acctCtrl, decoration: InputDecoration(labelText: s.isAr ? 'رقم حساب المستلم' : 'Recipient Account')),
                        const SizedBox(height: 12),
                        TextField(controller: _amtCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.amount)),
                        const SizedBox(height: 14),
                        ElevatedButton(
                          onPressed: () {
                            final amt = double.tryParse(_amtCtrl.text) ?? 0;
                            if (_acctCtrl.text.trim().isEmpty || amt <= 0) {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.invalidInput)));
                              return;
                            }
                            final tx = widget.state.executeDebit('تحويل داخلي #${_acctCtrl.text}', amt, 'tr');
                            if (tx == null) {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.insufficient)));
                              return;
                            }
                            showReceiptDialog(context, state: widget.state, title: '#${_acctCtrl.text}', amount: amt, txId: tx);
                          },
                          child: Text(s.confirm),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DonationScreen extends StatefulWidget {
  final AppState state;
  const DonationScreen({super.key, required this.state});
  @override
  State<DonationScreen> createState() => _DonationScreenState();
}

class _DonationScreenState extends State<DonationScreen> {
  String _org = 'دعم صغار المزارعين';
  final _amtCtrl = TextEditingController(text: '5000');

  @override
  Widget build(BuildContext context) {
    final s = S(widget.state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: widget.state, title: s.donations),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  color: AppTheme.card,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        DropdownButtonFormField<String>(
                          value: _org,
                          items: const [
                            DropdownMenuItem(value: 'دعم صغار المزارعين', child: Text('دعم صغار المزارعين')),
                            DropdownMenuItem(value: 'مبادرة سُقيا الماء والريف', child: Text('مبادرة سُقيا الماء والريف')),
                            DropdownMenuItem(value: 'دعم المستشفيات والمراكز الصحية', child: Text('دعم المستشفيات والمراكز الصحية')),
                          ],
                          onChanged: (v) => setState(() => _org = v!),
                        ),
                        const SizedBox(height: 12),
                        TextField(controller: _amtCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.amount)),
                        const SizedBox(height: 14),
                        ElevatedButton(
                          onPressed: () {
                            final amt = double.tryParse(_amtCtrl.text) ?? 0;
                            final tx = widget.state.executeDebit('تبرع: $_org', amt, 'tr');
                            if (tx == null) return;
                            showReceiptDialog(context, state: widget.state, title: _org, amount: amt, txId: tx);
                          },
                          child: Text(s.confirm),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 2. INQUIRIES
class InquiriesMenuScreen extends StatelessWidget {
  final AppState state;
  const InquiriesMenuScreen({super.key, required this.state});
  @override
  Widget build(BuildContext context) {
    final s = S(state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: state, title: s.inquiries),
          Expanded(
            child: GridView.count(
              padding: const EdgeInsets.all(16),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                ServiceTile(
                  icon: Icons.receipt_long_rounded,
                  iconBg: const Color(0x4210B981),
                  iconColor: Colors.white,
                  title: s.miniStmt,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MiniStatementScreen(state: state))),
                ),
                ServiceTile(
                  icon: Icons.account_balance_wallet_rounded,
                  iconBg: const Color(0x47D9A441),
                  iconColor: Colors.white,
                  title: s.balanceInq,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BalanceInquiryScreen(state: state))),
                ),
                ServiceTile(
                  icon: Icons.currency_exchange_rounded,
                  iconBg: const Color(0x4214B8A6),
                  iconColor: Colors.white,
                  title: s.currencyRates,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CurrencyRatesScreen(state: state))),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MiniStatementScreen extends StatelessWidget {
  final AppState state;
  const MiniStatementScreen({super.key, required this.state});
  @override
  Widget build(BuildContext context) {
    final s = S(state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: state, title: s.miniStmt),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.transactions.length,
              itemBuilder: (_, i) {
                final tx = state.transactions[i];
                final isPos = tx.amount > 0;
                return Card(
                  color: AppTheme.card,
                  child: ListTile(
                    title: Text(tx.title, style: const TextStyle(fontFamily: 'Cairo', fontSize: 14)),
                    subtitle: Text('${tx.date} • ${tx.id}'),
                    trailing: Text(
                      '${isPos ? "+" : ""}${fmtMoney(tx.amount)} ${s.sdg}',
                      textDirection: TextDirection.ltr,
                      style: TextStyle(fontFamily: 'Cairo', color: isPos ? const Color(0xFFA7F3D0) : Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class BalanceInquiryScreen extends StatelessWidget {
  final AppState state;
  const BalanceInquiryScreen({super.key, required this.state});
  @override
  Widget build(BuildContext context) {
    final s = S(state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: state, title: s.balanceInq),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(gradient: AppTheme.headerGradient, borderRadius: BorderRadius.circular(22)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${state.fullName} (#${state.username})', style: const TextStyle(color: AppTheme.gold200)),
                  const SizedBox(height: 10),
                  Text('${fmtMoney(state.balance)} ${s.sdg}',
                      style: const TextStyle(fontFamily: 'Cairo', fontSize: 26, color: Colors.white, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CurrencyRatesScreen extends StatelessWidget {
  final AppState state;
  const CurrencyRatesScreen({super.key, required this.state});
  @override
  Widget build(BuildContext context) {
    final s = S(state.lang);
    const rates = [
      ('USD - دولار أمريكي', '1980', '2015'),
      ('SAR - ريال سعودي', '528', '538'),
      ('AED - درهم إماراتي', '539', '549'),
      ('EUR - يورو', '2130', '2170'),
    ];
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: state, title: s.currencyRates),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: rates
                  .map((r) => Card(
                        color: AppTheme.card,
                        child: ListTile(
                          title: Text(r.$1, style: const TextStyle(fontFamily: 'Cairo')),
                          trailing: Text('${s.isAr ? "شراء" : "Buy"}: ${r.$2} | ${s.isAr ? "بيع" : "Sell"}: ${r.$3}'),
                        ),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

// 3. PUBLIC SERVICES & ELECTRICITY
class PublicServicesMenuScreen extends StatelessWidget {
  final AppState state;
  const PublicServicesMenuScreen({super.key, required this.state});
  @override
  Widget build(BuildContext context) {
    final s = S(state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: state, title: s.publicServices),
          Expanded(
            child: GridView.count(
              padding: const EdgeInsets.all(16),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                ServiceTile(
                  icon: Icons.bolt_rounded,
                  iconBg: const Color(0x47D9A441),
                  iconColor: Colors.white,
                  title: s.buyElec,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ElectricityMenuScreen(state: state))),
                ),
                ServiceTile(
                  icon: Icons.shopping_cart_checkout_rounded,
                  iconBg: const Color(0x4214B8A6),
                  iconColor: Colors.white,
                  title: s.cashi,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SimplePayScreen(state: state, title: s.cashi, type: 'cashi'))),
                ),
                ServiceTile(
                  icon: Icons.cell_tower_rounded,
                  iconBg: const Color(0x423B82F6),
                  iconColor: Colors.white,
                  title: s.telecom,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SimplePayScreen(state: state, title: s.telecom, type: 'tel'))),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ElectricityMenuScreen extends StatelessWidget {
  final AppState state;
  const ElectricityMenuScreen({super.key, required this.state});
  @override
  Widget build(BuildContext context) {
    final s = S(state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: state, title: s.buyElec),
          Expanded(
            child: GridView.count(
              padding: const EdgeInsets.all(16),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                ServiceTile(
                  icon: Icons.bolt_rounded,
                  iconBg: const Color(0x4210B981),
                  iconColor: Colors.white,
                  title: s.elecMyMeters,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BuyElectricityScreen(state: state, mine: true))),
                ),
                ServiceTile(
                  icon: Icons.add_circle_outline_rounded,
                  iconBg: const Color(0x47D9A441),
                  iconColor: Colors.white,
                  title: s.elecOtherMeters,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BuyElectricityScreen(state: state, mine: false))),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BuyElectricityScreen extends StatefulWidget {
  final AppState state;
  final bool mine;
  const BuyElectricityScreen({super.key, required this.state, required this.mine});
  @override
  State<BuyElectricityScreen> createState() => _BuyElectricityScreenState();
}

class _BuyElectricityScreenState extends State<BuyElectricityScreen> {
  String? _meterNum;
  final _customMeterCtrl = TextEditingController();
  final _amtCtrl = TextEditingController(text: '10000');

  @override
  void initState() {
    super.initState();
    if (widget.mine && widget.state.meters.isNotEmpty) _meterNum = widget.state.meters.first.number;
  }

  @override
  Widget build(BuildContext context) {
    final s = S(widget.state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: widget.state, title: widget.mine ? s.elecMyMeters : s.elecOtherMeters),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              color: AppTheme.card,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    if (widget.mine)
                      DropdownButtonFormField<String>(
                        value: _meterNum,
                        items: widget.state.meters
                            .map((m) => DropdownMenuItem(value: m.number, child: Text('${m.label} (${m.number})')))
                            .toList(),
                        onChanged: (v) => setState(() => _meterNum = v),
                      )
                    else
                      TextField(controller: _customMeterCtrl, decoration: InputDecoration(labelText: s.isAr ? 'رقم العداد' : 'Meter Number')),
                    const SizedBox(height: 12),
                    TextField(controller: _amtCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.amount)),
                    const SizedBox(height: 14),
                    ElevatedButton(
                      onPressed: () {
                        final meter = widget.mine ? (_meterNum ?? '') : _customMeterCtrl.text.trim();
                        final amt = double.tryParse(_amtCtrl.text) ?? 0;
                        if (meter.isEmpty || amt <= 0) return;
                        final tx = widget.state.executeDebit('كهرباء عداد $meter', amt, 'elec');
                        if (tx == null) return;
                        final rng = Random();
                        String g4() => (1000 + rng.nextInt(8999)).toString();
                        final tok = '${g4()} ${g4()} ${g4()} ${g4()} ${g4()}';
                        showReceiptDialog(context, state: widget.state, title: meter, amount: amt, txId: tx, token: tok);
                      },
                      child: Text(s.confirm),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SimplePayScreen extends StatefulWidget {
  final AppState state;
  final String title;
  final String type;
  const SimplePayScreen({super.key, required this.state, required this.title, required this.type});
  @override
  State<SimplePayScreen> createState() => _SimplePayScreenState();
}

class _SimplePayScreenState extends State<SimplePayScreen> {
  String _carrier = 'Zain SDN';
  final _refCtrl = TextEditingController();
  final _amtCtrl = TextEditingController(text: '3000');

  @override
  Widget build(BuildContext context) {
    final s = S(widget.state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: widget.state, title: widget.title),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              color: AppTheme.card,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    if (widget.type == 'tel') ...[
                      DropdownButtonFormField<String>(
                        value: _carrier,
                        items: const [
                          DropdownMenuItem(value: 'Zain SDN', child: Text('Zain SDN')),
                          DropdownMenuItem(value: 'Sudani', child: Text('Sudani')),
                          DropdownMenuItem(value: 'MTN Sudan', child: Text('MTN Sudan')),
                        ],
                        onChanged: (v) => setState(() => _carrier = v!),
                      ),
                      const SizedBox(height: 12),
                    ],
                    TextField(
                      controller: _refCtrl,
                      decoration: InputDecoration(labelText: widget.type == 'tel' ? (s.isAr ? 'رقم الهاتف' : 'Phone') : 'ID'),
                    ),
                    const SizedBox(height: 12),
                    TextField(controller: _amtCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s.amount)),
                    const SizedBox(height: 14),
                    ElevatedButton(
                      onPressed: () {
                        final amt = double.tryParse(_amtCtrl.text) ?? 0;
                        final label = widget.type == 'tel' ? 'شحن $_carrier (${_refCtrl.text})' : 'كاشي #${_refCtrl.text}';
                        final tx = widget.state.executeDebit(label, amt, widget.type);
                        if (tx == null) return;
                        showReceiptDialog(context, state: widget.state, title: label, amount: amt, txId: tx);
                      },
                      child: Text(s.confirm),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 4. REQUESTS & 5. ACCOUNT MANAGEMENT
class RequestsMenuScreen extends StatelessWidget {
  final AppState state;
  const RequestsMenuScreen({super.key, required this.state});
  @override
  Widget build(BuildContext context) {
    final s = S(state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: state, title: s.requests),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...state.requests.map((r) => Card(
                      color: Colors.white,
                      child: ListTile(
                        title: Text(r.title, style: const TextStyle(fontFamily: 'Cairo', fontSize: 14)),
                        subtitle: Text('${r.id} • ${r.date}'),
                        trailing: Chip(label: Text(r.ready ? (s.isAr ? 'جاهز' : 'Ready') : (s.isAr ? 'مراجعة' : 'Review'))),
                      ),
                    )),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () {
                    state.addRequest('طلب شهادة رصيد إلكترونية');
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.successOp)));
                  },
                  icon: const Icon(Icons.add_circle_outline_rounded),
                  label: Text(s.reqService),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AccountMgmtScreen extends StatelessWidget {
  final AppState state;
  const AccountMgmtScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final s = S(state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: state, title: s.accountMgmt),
          Expanded(
            child: GridView.count(
              padding: const EdgeInsets.all(16),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                ServiceTile(
                  icon: Icons.language_rounded,
                  iconBg: const Color(0x423B82F6),
                  iconColor: Colors.white,
                  title: s.changeLang,
                  subtitle: state.lang == 'ar' ? 'العربية' : 'English',
                  onTap: state.toggleLang,
                ),
                ServiceTile(
                  icon: Icons.add_box_rounded,
                  iconBg: const Color(0x4210B981),
                  iconColor: Colors.white,
                  title: s.addMeter,
                  onTap: () => _promptAddMeter(context, s),
                ),
                ServiceTile(
                  icon: Icons.delete_outline_rounded,
                  iconBg: const Color(0x47F43F5E),
                  iconColor: Colors.white,
                  title: s.delMeter,
                  onTap: () => _promptDelMeter(context, s),
                ),
                ServiceTile(
                  icon: Icons.person_add_alt_1_rounded,
                  iconBg: const Color(0x4214B8A6),
                  iconColor: Colors.white,
                  title: s.addBenef,
                  onTap: () => _promptAddBenef(context, s),
                ),
                ServiceTile(
                  icon: Icons.person_remove_rounded,
                  iconBg: const Color(0x47F43F5E),
                  iconColor: Colors.white,
                  title: s.delBenef,
                  onTap: () => _promptDelBenef(context, s),
                ),
                ServiceTile(
                  icon: Icons.lock_reset_rounded,
                  iconBg: const Color(0x47D9A441),
                  iconColor: Colors.white,
                  title: s.changePin,
                  onTap: () => _promptPin(context, s),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _promptAddMeter(BuildContext context, S s) {
    final l = TextEditingController();
    final n = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.addMeter),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: l, decoration: InputDecoration(labelText: s.isAr ? 'الوصف' : 'Label')),
          const SizedBox(height: 8),
          TextField(controller: n, decoration: InputDecoration(labelText: s.isAr ? 'رقم العداد' : 'Number')),
        ]),
        actions: [
          ElevatedButton(
            onPressed: () {
              if (l.text.isNotEmpty && n.text.isNotEmpty) {
                state.addMeter(l.text.trim(), n.text.trim());
                Navigator.pop(ctx);
              }
            },
            child: Text(s.confirm),
          ),
        ],
      ),
    );
  }

  void _promptDelMeter(BuildContext context, S s) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.delMeter),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: state.meters
              .map((m) => ListTile(
                    title: Text(m.label),
                    subtitle: Text(m.number),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_rounded, color: AppTheme.danger),
                      onPressed: () {
                        state.deleteMeter(m.id);
                        Navigator.pop(ctx);
                      },
                    ),
                  ))
              .toList(),
        ),
      ),
    );
  }

  void _promptAddBenef(BuildContext context, S s) {
    final l = TextEditingController();
    final n = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.addBenef),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: l, decoration: InputDecoration(labelText: s.isAr ? 'الاسم' : 'Name')),
          const SizedBox(height: 8),
          TextField(controller: n, decoration: InputDecoration(labelText: s.isAr ? 'رقم الحساب' : 'Account')),
        ]),
        actions: [
          ElevatedButton(
            onPressed: () {
              if (l.text.isNotEmpty && n.text.isNotEmpty) {
                state.addBeneficiary(l.text.trim(), n.text.trim());
                Navigator.pop(ctx);
              }
            },
            child: Text(s.confirm),
          ),
        ],
      ),
    );
  }

  void _promptDelBenef(BuildContext context, S s) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.delBenef),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: state.beneficiaries
              .map((b) => ListTile(
                    title: Text(b.name),
                    subtitle: Text(b.account),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_rounded, color: AppTheme.danger),
                      onPressed: () {
                        state.deleteBeneficiary(b.id);
                        Navigator.pop(ctx);
                      },
                    ),
                  ))
              .toList(),
        ),
      ),
    );
  }

  void _promptPin(BuildContext context, S s) {
    final p = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.changePin),
        content: TextField(controller: p, obscureText: true, decoration: InputDecoration(labelText: s.password)),
        actions: [
          ElevatedButton(
            onPressed: () {
              if (p.text.trim().length >= 4) {
                state.setPin(p.text.trim());
                Navigator.pop(ctx);
              }
            },
            child: Text(s.confirm),
          ),
        ],
      ),
    );
  }
}
