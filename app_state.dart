import 'dart:math';
import 'package:flutter/foundation.dart';

class MeterItem {
  final String id;
  final String label;
  final String number;
  MeterItem({required this.id, required this.label, required this.number});
}

class BeneficiaryItem {
  final String id;
  final String name;
  final String account;
  BeneficiaryItem({required this.id, required this.name, required this.account});
}

class TxItem {
  final String id;
  final String title;
  final double amount;
  final String date;
  final String type;
  TxItem({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.type,
  });
}

class BankRequestItem {
  final String id;
  final String title;
  final bool ready;
  final String date;
  BankRequestItem({
    required this.id,
    required this.title,
    required this.ready,
    required this.date,
  });
}

class AppState extends ChangeNotifier {
  String lang = 'ar';
  bool loggedIn = false;
  bool saveUsername = true;
  bool hideBalance = false;
  String username = '1441306';
  String fullName = 'محمد سامي صالح';
  double balance = 2485600.00;
  String pin = '1234';

  final List<MeterItem> meters = [
    MeterItem(id: 'm1', label: 'عداد المنزل - أم درمان', number: '04218893102'),
    MeterItem(id: 'm2', label: 'عداد المزرعة - الشمالية', number: '04219904511'),
  ];

  final List<BeneficiaryItem> beneficiaries = [
    BeneficiaryItem(id: 'b1', name: 'عثمان الطيب إبراهيم', account: '1449208'),
    BeneficiaryItem(id: 'b2', name: 'مؤسسة سنبلة للمعدات الزراعية', account: '2084412'),
    BeneficiaryItem(id: 'b3', name: 'سارة محمد الأمين', account: '1105832'),
  ];

  final List<TxItem> transactions = [
    TxItem(id: 'TX-90841', title: 'شراء كهرباء - عداد المنزل', amount: -15000, date: 'اليوم 08:30 ص', type: 'elec'),
    TxItem(id: 'TX-90832', title: 'حوالة واردة - حصاد موسمي', amount: 450000, date: 'أمس 04:15 م', type: 'in'),
    TxItem(id: 'TX-90819', title: 'شحن رصيد Zain SDN', amount: -6500, date: 'أمس 11:20 ص', type: 'tel'),
    TxItem(id: 'TX-90790', title: 'تحويل إلى مؤسسة سنبلة', amount: -120000, date: '05/12/2026', type: 'tr'),
  ];

  final List<BankRequestItem> requests = [
    BankRequestItem(id: 'REQ-401', title: 'تجديد بطاقة الصراف الآلي', ready: true, date: '02/12/2026'),
    BankRequestItem(id: 'REQ-418', title: 'طلب تمويل مدخلات زراعية', ready: false, date: '06/12/2026'),
  ];

  void toggleLang() {
    lang = lang == 'ar' ? 'en' : 'ar';
    notifyListeners();
  }

  void toggleBalance() {
    hideBalance = !hideBalance;
    notifyListeners();
  }

  void login(String acct, bool remember) {
    username = acct.trim().isEmpty ? '1441306' : acct.trim();
    saveUsername = remember;
    loggedIn = true;
    notifyListeners();
  }

  void logout() {
    loggedIn = false;
    notifyListeners();
  }

  String? executeDebit(String title, double amount, String type) {
    if (amount <= 0 || amount > balance) return null;
    balance = ((balance - amount) * 100).round() / 100;
    final txId = 'TX-${10000 + Random().nextInt(89999)}';
    transactions.insert(
      0,
      TxItem(
        id: txId,
        title: title,
        amount: -amount,
        date: lang == 'ar' ? 'الآن' : 'Just now',
        type: type,
      ),
    );
    notifyListeners();
    return txId;
  }

  void addMeter(String label, String number) {
    meters.add(MeterItem(id: 'm${DateTime.now().millisecondsSinceEpoch}', label: label, number: number));
    notifyListeners();
  }

  void deleteMeter(String id) {
    meters.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  void addBeneficiary(String name, String account) {
    beneficiaries.add(BeneficiaryItem(id: 'b${DateTime.now().millisecondsSinceEpoch}', name: name, account: account));
    notifyListeners();
  }

  void deleteBeneficiary(String id) {
    beneficiaries.removeWhere((b) => b.id == id);
    notifyListeners();
  }

  void addRequest(String title) {
    requests.insert(
      0,
      BankRequestItem(
        id: 'REQ-${500 + Random().nextInt(499)}',
        title: title,
        ready: false,
        date: lang == 'ar' ? 'الآن' : 'Just now',
      ),
    );
    notifyListeners();
  }

  void setPin(String newPin) {
    pin = newPin;
    notifyListeners();
  }
}
