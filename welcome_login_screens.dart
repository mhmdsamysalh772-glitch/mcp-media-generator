import 'package:flutter/material.dart';
import '../l10n/strings.dart';
import '../models/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class WelcomeScreen extends StatelessWidget {
  final AppState state;
  const WelcomeScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final s = S(state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: state, title: s.home, showBack: false),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: AppTheme.headerGradient,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: const [BoxShadow(color: Color(0x3D053A27), blurRadius: 20, offset: Offset(0, 10))],
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset('assets/icons/icon-192.png', width: 78, height: 78),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        s.appName,
                        style: const TextStyle(fontFamily: 'Cairo', fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        s.isAr
                            ? 'تجربة مصرفية سودانية عصرية وسريعة لإدارة حسابك وخدماتك في أي وقت.'
                            : 'Modern Sudanese digital banking for your daily finances.',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 13, color: Color(0xFFCBE6D7)),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: AppTheme.goldGradient,
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen(state: state))),
                        icon: const Icon(Icons.login_rounded, color: Colors.white),
                        label: Text(s.login, style: const TextStyle(color: Colors.white)),
                      ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 1.08,
                  children: [
                    ServiceTile(
                      icon: Icons.login_rounded,
                      iconBg: const Color(0x4210B981),
                      iconColor: Colors.white,
                      title: s.login,
                      subtitle: s.enterAcct,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen(state: state))),
                    ),
                    ServiceTile(
                      icon: Icons.local_atm_rounded,
                      iconBg: const Color(0x47D9A441),
                      iconColor: Colors.white,
                      title: s.atms,
                      subtitle: s.isAr ? 'أقرب صراف آلي' : 'Nearest ATM',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DirectoryScreen(state: state, mode: 'atm'))),
                    ),
                    ServiceTile(
                      icon: Icons.location_on_rounded,
                      iconBg: const Color(0x4214B8A6),
                      iconColor: Colors.white,
                      title: s.branches,
                      subtitle: s.isAr ? 'مواقع الفروع' : 'Branches',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DirectoryScreen(state: state, mode: 'branch'))),
                    ),
                    ServiceTile(
                      icon: Icons.support_agent_rounded,
                      iconBg: const Color(0x423B82F6),
                      iconColor: Colors.white,
                      title: s.contactUs,
                      subtitle: s.isAr ? 'الدعم وخدمة العملاء' : '24/7 Support',
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DirectoryScreen(state: state, mode: 'contact'))),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  final AppState state;
  const LoginScreen({super.key, required this.state});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController _userCtrl;
  final TextEditingController _passCtrl = TextEditingController(text: '1234');
  late bool _remember;
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    _remember = widget.state.saveUsername;
    _userCtrl = TextEditingController(text: _remember ? widget.state.username : '');
  }

  @override
  Widget build(BuildContext context) {
    final s = S(widget.state.lang);
    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: widget.state, title: s.login),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppTheme.card,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppTheme.border),
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(22),
                        child: Image.asset('assets/icons/icon-192.png', width: 82, height: 82),
                      ),
                      const SizedBox(height: 10),
                      Text(s.appName, style: const TextStyle(fontFamily: 'Cairo', fontSize: 22, color: Colors.white)),
                      Text(s.appSub, style: const TextStyle(fontSize: 12.5, color: AppTheme.textMuted)),
                      const SizedBox(height: 18),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(s.acctNumber, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                      ),
                      const SizedBox(height: 6),
                      TextField(controller: _userCtrl, decoration: const InputDecoration(hintText: '1441306')),
                      const SizedBox(height: 14),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(s.password, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _passCtrl,
                        obscureText: _obscure,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            icon: Icon(_obscure ? Icons.visibility_rounded : Icons.visibility_off_rounded),
                            onPressed: () => setState(() => _obscure = !_obscure),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(s.saveUser, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold)),
                        value: _remember,
                        activeColor: AppTheme.emerald600,
                        onChanged: (v) => setState(() => _remember = v),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        onPressed: () {
                          if (_passCtrl.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.invalidInput)));
                            return;
                          }
                          widget.state.login(_userCtrl.text, _remember);
                          Navigator.of(context).popUntil((r) => r.isFirst);
                        },
                        icon: const Icon(Icons.login_rounded),
                        label: Text(s.login),
                      ),
                    ],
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

class DirectoryScreen extends StatelessWidget {
  final AppState state;
  final String mode;
  const DirectoryScreen({super.key, required this.state, required this.mode});

  @override
  Widget build(BuildContext context) {
    final s = S(state.lang);
    final title = mode == 'atm' ? s.atms : (mode == 'branch' ? s.branches : s.contactUs);
    final items = mode == 'atm'
        ? [
            ('صراف شارع الجامعة - الخرطوم', 'متاح 24 ساعة'),
            ('صراف سوق أم درمان الكبير', 'متاح 24 ساعة'),
            ('صراف بحري المؤسسة', 'متاح'),
            ('صراف ود مدني - السوق الجديد', 'تغذية نقدية'),
            ('صراف بورتسودان الرئيسي', 'متاح 24 ساعة'),
          ]
        : mode == 'branch'
            ? [
                ('الفرع الرئيسي — الخرطوم', '8:00 ص - 3:00 م'),
                ('فرع أم درمان', '8:00 ص - 2:30 م'),
                ('فرع عطبرة الزراعي', '8:00 ص - 2:30 م'),
                ('فرع بورتسودان', '8:00 ص - 3:00 م'),
              ]
            : [
                ('الخط الساخن الموحد', '+249 183 000 000'),
                ('البريد الإلكتروني', 'care@zarai-zol.example'),
                ('الدعم الفني والشكاوى', 'متاح على مدار الساعة'),
              ];

    return Scaffold(
      body: Column(
        children: [
          ZaraiHeader(state: state, title: title),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  color: AppTheme.card,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  child: Column(
                    children: items
                        .map((it) => ListTile(
                              leading: CircleAvatar(
                                backgroundColor: AppTheme.emerald100,
                                child: Icon(
                                  mode == 'atm'
                                      ? Icons.local_atm_rounded
                                      : (mode == 'branch' ? Icons.location_on_rounded : Icons.call_rounded),
                                  color: Colors.white,
                                ),
                              ),
                              title: Text(it.$1, style: const TextStyle(fontFamily: 'Cairo', fontSize: 14)),
                              subtitle: Text(it.$2),
                            ))
                        .toList(),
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
