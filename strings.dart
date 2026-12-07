class S {
  final String lang;
  const S(this.lang);

  bool get isAr => lang == 'ar';

  String get appName => isAr ? 'زراعي لي أي زول' : 'Zarai Li Ay Zol';
  String get appSub => isAr ? 'الخدمات المصرفية للجميع' : 'Digital Banking For Everyone';
  String get home => isAr ? 'الرئيسية' : 'Home';
  String get services => isAr ? 'الخدمات' : 'Services';
  String get login => isAr ? 'تسجيل الدخول' : 'Sign In';
  String get enterAcct => isAr ? 'دخول لحسابي' : 'Login to Account';
  String get logout => isAr ? 'خروج' : 'Logout';
  String get atms => isAr ? 'الصرافات' : 'ATMs';
  String get branches => isAr ? 'الفروع' : 'Branches';
  String get contactUs => isAr ? 'للاتصال بنا' : 'Contact Us';
  String get acctNumber => isAr ? 'رقم الحساب / اسم المستخدم' : 'Account / Username';
  String get password => isAr ? 'كلمة المرور' : 'Password';
  String get saveUser => isAr ? 'حفظ اسم المستخدم' : 'Remember Username';
  String get availBalance => isAr ? 'الرصيد المتاح' : 'Available Balance';
  String get sdg => isAr ? 'ج.س' : 'SDG';
  String get quickTransfer => isAr ? 'تحويل سريع' : 'Quick Transfer';
  String get buyElec => isAr ? 'شراء الكهرباء' : 'Buy Electricity';
  String get mainSections => isAr ? 'الأقسام الرئيسية' : 'Main Services';
  String get transfers => isAr ? 'التحاويل' : 'Transfers';
  String get transfersSub => isAr ? 'QR، قوائم، داخلي، تبرعات' : 'QR, List, Internal, Donations';
  String get inquiries => isAr ? 'الاستعلامات' : 'Inquiries';
  String get inquiriesSub => isAr ? 'الرصيد، الكشف المصغر، العملات' : 'Balance, Mini Stmt, FX';
  String get publicServices => isAr ? 'الخدمات العامة' : 'Public Services';
  String get publicServicesSub => isAr ? 'الكهرباء، كاشي، الاتصالات' : 'Electricity, Cashi, Telecom';
  String get requests => isAr ? 'الطلبات' : 'Requests';
  String get requestsSub => isAr ? 'حالة طلب، طلب خدمة' : 'Status & New Request';
  String get accountMgmt => isAr ? 'إدارة الحساب' : 'Account Settings';
  String get accountMgmtSub => isAr ? 'العدادات، التحاويل، اللغة، الرقم السري' : 'Meters, Beneficiaries, Language, PIN';
  String get recentOps => isAr ? 'آخر العمليات' : 'Recent Activity';
  String get seeAll => isAr ? 'عرض الكل' : 'See All';

  String get qrTransfer => isAr ? 'تحويل كيو آر' : 'QR Transfer';
  String get listTransfer => isAr ? 'التحويل قوائم' : 'Saved List Transfer';
  String get internalTransfer => isAr ? 'تحويل داخلي برقم حساب' : 'Internal Account Transfer';
  String get donations => isAr ? 'التبرعات' : 'Donations';

  String get miniStmt => isAr ? 'كشف الحساب المصغر' : 'Mini Statement';
  String get balanceInq => isAr ? 'الاستعلام عن الرصيد' : 'Balance Inquiry';
  String get currencyRates => isAr ? 'أسعار العملات' : 'Exchange Rates';

  String get elecMyMeters => isAr ? 'عداداتي' : 'My Meters';
  String get elecOtherMeters => isAr ? 'عدادات أخرى' : 'Other Meters';
  String get cashi => isAr ? 'خدمات كاشي' : 'Cashi Services';
  String get telecom => isAr ? 'خدمات الاتصالات' : 'Telecom Services';

  String get reqStatus => isAr ? 'حالة طلب' : 'Request Status';
  String get reqService => isAr ? 'طلب خدمة' : 'Request Service';

  String get changeLang => isAr ? 'تغيير لغة النظام' : 'System Language';
  String get addMeter => isAr ? 'إضافة رقم عداد' : 'Add Meter Number';
  String get delMeter => isAr ? 'حذف رقم عداد' : 'Delete Meter Number';
  String get addBenef => isAr ? 'إضافة حساب تحاويل' : 'Add Transfer Account';
  String get delBenef => isAr ? 'حذف حساب تحاويل' : 'Delete Transfer Account';
  String get changePin => isAr ? 'تغيير الرقم السري' : 'Change Security PIN';

  String get amount => isAr ? 'المبلغ (ج.س)' : 'Amount (SDG)';
  String get confirm => isAr ? 'تأكيد التنفيذ' : 'Confirm';
  String get successOp => isAr ? 'تمت العملية بنجاح!' : 'Operation completed!';
  String get insufficient => isAr ? 'الرصيد غير كافٍ.' : 'Insufficient balance.';
  String get invalidInput => isAr ? 'تحقق من البيانات المدخلة.' : 'Invalid input.';
}
