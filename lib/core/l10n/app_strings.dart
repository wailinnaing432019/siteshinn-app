import '../../data/models/expense.dart';
import '../../data/models/settlement_cycle.dart';

enum AppLanguage { en, my }

class AppStrings {
  final AppLanguage language;

  const AppStrings(this.language);

  bool get isBurmese => language == AppLanguage.my;

  static AppStrings of(AppLanguage lang) => AppStrings(lang);

  String get appTitle => 'SiteShinn';
  String get appSubtitle =>
      isBurmese ? 'စိုက်ရှင်း • အဖွဲ့လိုက်နှင့် ကိုယ်ပိုင်စာရင်း' : 'စိုက်ရှင်း • Group & Personal Finance';

  // Navigation
  String get navExpenses => isBurmese ? 'စာရင်း' : 'Expenses';
  String get navLedger => isBurmese ? 'ဝင်/ထွက်ငွေ' : 'Ledger';
  String get navSettle => isBurmese ? 'စာရင်းချုပ်' : 'Settle Up';
  String get navSummary => isBurmese ? 'အချုပ်' : 'Summary';
  String get navHistory => isBurmese ? 'မှတ်တမ်း' : 'History';
  String get navAccounts => isBurmese ? 'အကောင့်' : 'Accounts';

  // Common
  String get save => isBurmese ? 'သိမ်းမည်' : 'Save';
  String get cancel => isBurmese ? 'မလုပ်တော့ပါ' : 'Cancel';
  String get delete => isBurmese ? 'ဖျက်မည်' : 'Delete';
  String get edit => isBurmese ? 'ပြင်မည်' : 'Edit';
  String get add => isBurmese ? 'ထည့်မည်' : 'Add';
  String get close => isBurmese ? 'ပိတ်မည်' : 'Close';
  String get confirm => isBurmese ? 'အတည်ပြုမည်' : 'Confirm';
  String get searchHint =>
      isBurmese ? 'ခေါင်းစဉ် သို့မဟုတ် စိုက်သူ ရှာရန်...' : 'Search item or payer...';
  String get personalSearchHint =>
      isBurmese ? 'အကြောင်းအရာ ရှာရန်...' : 'Search transactions...';
  String get all => isBurmese ? 'အားလုံး' : 'All';

  // Account Types & Personal Ledger
  String get accountTypeLabel => isBurmese ? 'အကောင့်အမျိုးအစား' : 'Account Type';
  String get groupAccountType => isBurmese ? 'အဖွဲ့လိုက် (Group Split)' : 'Group Split';
  String get groupAccountDesc => isBurmese
      ? 'အဖွဲ့ဝင်များ စိုက်ထားငွေနှင့် စာရင်းရှင်းရန်'
      : 'Track who paid & settle among members';
  String get personalAccountType =>
      isBurmese ? 'ကိုယ်ပိုင်စာရင်း (Personal)' : 'Personal Wallet';
  String get personalAccountDesc => isBurmese
      ? 'Member မပါဘဲ ဝင်ငွေ/ထွက်ငွေနှင့် လက်ကျန်မှတ်ရန်'
      : 'Income, expense & opening balance (no members)';
  String get openingBalanceLabel =>
      isBurmese ? 'စတင်လက်ကျန်ငွေ (Opening Balance)' : 'Opening Balance';
  String get editOpeningBalance =>
      isBurmese ? 'Opening Balance ပြင်မည်' : 'Edit Opening Balance';
  String get currentBalanceLabel =>
      isBurmese ? 'လက်ရှိလက်ကျန်ငွေ' : 'Current Balance';
  String get incomeLabel => isBurmese ? 'ဝင်ငွေ' : 'Income';
  String get expenseLabel => isBurmese ? 'ထွက်ငွေ' : 'Expense';
  String get totalIncomeLabel => isBurmese ? 'စုစုပေါင်း ဝင်ငွေ' : 'Total Income';
  String get totalExpenseLabel => isBurmese ? 'စုစုပေါင်း ထွက်ငွေ' : 'Total Expense';
  String get addTransaction => isBurmese ? 'စာရင်းထည့်မည်' : 'Add Entry';
  String get editTransaction => isBurmese ? 'စာရင်းပြင်မည်' : 'Edit Entry';
  String get noPersonalTxYet => isBurmese
      ? 'ဝင်ငွေ/ထွက်ငွေ စာရင်း မရှိသေးပါ။\nအောက်ပါ + ခလုတ်ဖြင့် စတင်မှတ်သားပါ။'
      : 'No income or expense entries yet.\nTap + Add Entry to record your first transaction.';
  String get allMonths => isBurmese ? 'အချိန်အားလုံး' : 'All Time';
  String get thisMonth => isBurmese ? 'ယခုလ' : 'This Month';
  String get last30Days => isBurmese ? '၃၀ ရက်အတွင်း' : 'Last 30 Days';
  String get last7Days => isBurmese ? '၇ ရက်အတွင်း' : 'Last 7 Days';
  String get startDateLabel => isBurmese ? 'စတင်ရက်' : 'Start Date';
  String get endDateLabel => isBurmese ? 'ပြီးဆုံးရက်' : 'End Date';
  String get pickDateRange => isBurmese ? 'ရက်စွဲရွေးရန်' : 'Date Range';
  String get personalSummaryTitle =>
      isBurmese ? 'ကိုယ်ပိုင်စာရင်း အချုပ်' : 'Wallet Summary';
  String get categoryBreakdown =>
      isBurmese ? 'အမျိုးအစားအလိုက် အသုံးစရိတ်' : 'Spending by Category';

  // Dashboard / Expenses
  String get currentCycle => isBurmese ? 'လက်ရှိစာရင်းကာလ' : 'Current Cycle';
  String get totalSpent => isBurmese ? 'စုစုပေါင်းသုံးငွေ' : 'Total Spent';
  String get perPerson => isBurmese ? 'တစ်ဦးကျ' : 'Per Person';
  String get expensesCount => isBurmese ? 'အကြိမ်ရေ' : 'Expenses';
  String get addExpense => isBurmese ? 'စာရင်းထည့်မည်' : 'Add Expense';
  String get editExpense => isBurmese ? 'စာရင်းပြင်မည်' : 'Edit Expense';
  String get noExpensesYet => isBurmese
      ? 'လက်ရှိစာရင်းကာလတွင် အသုံးစရိတ် မရှိသေးပါ။\nအောက်ပါ + ခလုတ်ဖြင့် စတင်မှတ်သားပါ။'
      : 'No expenses in this cycle yet.\nTap + Add Expense to record who paid.';
  String get paidByLabel => isBurmese ? 'စိုက်ထားသူ' : 'Paid by';
  String get splitAmongLabel => isBurmese ? 'ခွဲဝေမည့်သူများ' : 'Split among';
  String get selectAllMembers => isBurmese ? 'အားလုံးရွေးမည်' : 'Select All';
  String get amountLabel => isBurmese ? 'ငွေပမာဏ' : 'Amount';
  String get titleLabel =>
      isBurmese ? 'အကြောင်းအရာ (ဥပမာ - ဈေးဖိုး)' : 'Description (e.g. Groceries)';
  String get categoryLabel => isBurmese ? 'အမျိုးအစား' : 'Category';
  String get dateLabel => isBurmese ? 'နေ့စွဲ' : 'Date';
  String get deleteExpenseTitle => isBurmese ? 'စာရင်းဖျက်မည်လား?' : 'Delete Entry?';
  String get deleteExpenseConfirm => isBurmese
      ? 'ဤစာရင်းကို ဖျက်လိုက်ပါက စာရင်းအချုပ် တွက်ချက်မှု ပြောင်းလဲသွားပါမည်။'
      : 'Removing this entry will update the balance and summary.';

  String splitSummary(int count, int totalActive) {
    if (count == totalActive) {
      return isBurmese ? 'အားလုံး ($count ဦး)' : 'All ($count)';
    }
    return isBurmese ? '$count ဦးခွဲ' : 'Split $count';
  }

  // Categories
  String categoryName(ExpenseCategory category) {
    switch (category) {
      case ExpenseCategory.food:
        return isBurmese ? 'အစားအသောက် / ဈေးဖိုး' : 'Food & Groceries';
      case ExpenseCategory.cooking:
        return isBurmese ? 'ချက်ပြုတ် / ဂတ်စ်' : 'Cooking & Gas';
      case ExpenseCategory.utilities:
        return isBurmese ? 'မီး / ရေ / အင်တာနက်' : 'Utilities';
      case ExpenseCategory.household:
        return isBurmese ? 'အိမ်သုံးပစ္စည်း' : 'Household';
      case ExpenseCategory.transport:
        return isBurmese ? 'ခရီးသွား / ကားခ' : 'Transport';
      case ExpenseCategory.shopping:
        return isBurmese ? 'ဈေးဝယ်' : 'Shopping';
      case ExpenseCategory.health:
        return isBurmese ? 'ကျန်းမာရေး' : 'Health';
      case ExpenseCategory.salary:
        return isBurmese ? 'လစာ' : 'Salary';
      case ExpenseCategory.business:
        return isBurmese ? 'လုပ်ငန်း / အပိုဝင်ငွေ' : 'Business / Side Income';
      case ExpenseCategory.gift:
        return isBurmese ? 'လက်ဆောင် / ဘောနပ်စ်' : 'Gift / Bonus';
      case ExpenseCategory.refund:
        return isBurmese ? 'ပြန်အမ်းငွေ' : 'Refund';
      case ExpenseCategory.otherIncome:
        return isBurmese ? 'အခြားဝင်ငွေ' : 'Other Income';
      case ExpenseCategory.other:
        return isBurmese ? 'အခြား' : 'Other';
    }
  }

  // Settlement
  String get settlementTitle => isBurmese ? 'စာရင်းချုပ် / ရှင်းတမ်း' : 'Cycle Settlement';
  String get whoPaysWhom =>
      isBurmese ? 'ဘယ်သူက ဘယ်သူ့ကို ဘယ်လောက်ပေးရမလဲ' : 'Who Pays Whom';
  String get memberBalances => isBurmese ? 'အဖွဲ့ဝင်တစ်ဦးချင်း စာရင်း' : 'Member Breakdown';
  String get totalPaid => isBurmese ? 'စိုက်ထားငွေ' : 'Paid';
  String get fairShare => isBurmese ? 'ကျသင့်ငွေ' : 'Share';
  String get netBalance => isBurmese ? 'လက်ကျန်' : 'Net';
  String get allSettledMsg => isBurmese
      ? 'အားလုံး စာရင်းညီမျှနေပါပြီ (ပေးစရာ/ရစရာ မရှိပါ)။'
      : 'All balances are even! No transfers needed.';
  String get closeCycleBtn => isBurmese ? 'စာရင်းရှင်းပြီးကြောင်း မှတ်မည်' : 'Settle & Close Cycle';
  String get closeCycleTitle => isBurmese ? 'စာရင်းကာလ ပိတ်မည်လား?' : 'Close & Settle This Cycle?';
  String get closeCycleBody => isBurmese
      ? 'ဤစာရင်းရှင်းမှတ်တမ်းအတွက် အမည်ပေးပါ။ မှတ်တမ်းထဲသို့ သိမ်းဆည်းပြီး စာရင်းကာလအသစ် စတင်ပါမည်။'
      : 'Enter a name for this settlement. It will be saved to History and a fresh cycle will start.';
  String get cycleNameLabel =>
      isBurmese ? 'စာရင်းရှင်း ခေါင်းစဉ် / အမည်' : 'Settlement / Cycle Name';
  String get cycleNameHint => isBurmese
      ? 'ဥပမာ - ပထမအပတ် (Nov 18 - Nov 25)'
      : 'e.g. Week 1 (Nov 18 - Nov 25)';
  String displayCycleTitle(SettlementCycle cycle) =>
      cycle.title.trim().isEmpty ? currentCycle : cycle.title;
  String get cycleSettledToast => isBurmese
      ? 'စာရင်းရှင်းပြီး မှတ်တမ်းသိမ်းဆည်းပြီးပါပြီ။'
      : 'Cycle settled and archived to History.';
  String get receivesLabel => isBurmese ? 'ရရန်' : 'Gets back';
  String get owesLabel => isBurmese ? 'ပေးရန်' : 'Owes';
  String get evenLabel => isBurmese ? 'ညီမျှ' : 'Settled';

  // Export
  String get exportPdf => isBurmese ? 'PDF ထုတ်မည်' : 'Export PDF';
  String get exportExcel => isBurmese ? 'Excel ထုတ်မည်' : 'Export Excel';
  String get exporting => isBurmese ? 'ဖိုင်ထုတ်နေပါသည်...' : 'Generating file...';
  String get exportFailed => isBurmese ? 'ဖိုင်ထုတ်ယူမှု မအောင်မြင်ပါ' : 'Export failed';
  String get chooseExportAction => isBurmese ? 'လုပ်ဆောင်ချက် ရွေးချယ်ပါ' : 'Export Options';
  String get shareFile => isBurmese ? 'တိုက်ရိုက် Share မည်' : 'Share File';
  String get shareFileSubtitle => isBurmese
      ? 'Viber, Messenger, Telegram စသည်ဖြင့် ပို့ရန်'
      : 'Send directly via Viber, Messenger, Telegram, etc.';
  String get saveToDevice =>
      isBurmese ? 'Save To Device (ဖုန်းထဲသိမ်းမည်)' : 'Save to Device';
  String get saveToDeviceSubtitle => isBurmese
      ? 'Downloads သို့မဟုတ် နှစ်သက်ရာ folder တွင် သိမ်းရန်'
      : 'Save file to Downloads or chosen folder';
  String get savedToDeviceToast =>
      isBurmese ? 'ဖုန်းထဲသို့ သိမ်းဆည်းပြီးပါပြီ။' : 'Saved to device successfully.';

  // History
  String get historyTitle => isBurmese ? 'စာရင်းရှင်းပြီး မှတ်တမ်းများ' : 'Settlement History';
  String get noHistoryYet => isBurmese
      ? 'စာရင်းရှင်းပြီးသား မှတ်တမ်း မရှိသေးပါ။\nစာရင်းချုပ် စာမျက်နှာမှ "စာရင်းရှင်းပြီးကြောင်း မှတ်မည်" ကို နှိပ်၍ သိမ်းနိုင်ပါသည်။'
      : 'No settled cycles yet.\nOnce you settle a cycle, its full report will appear here.';
  String get settledBadge => isBurmese ? 'ရှင်းပြီး' : 'Settled';

  // Accounts & Members
  String get accountsTitle => isBurmese ? 'အကောင့်နှင့် ဆက်တင်များ' : 'Accounts & Settings';
  String get switchAccount => isBurmese ? 'အကောင့်ရွေးရန်' : 'Switch Account';
  String get createAccount => isBurmese ? 'အကောင့်အသစ် ဖန်တီးမည်' : 'Create New Account';
  String get editAccount => isBurmese ? 'အကောင့်အမည် ပြင်မည်' : 'Edit Account';
  String get accountNameLabel => isBurmese ? 'အကောင့် / အဖွဲ့အမည်' : 'Account / Group Name';
  String get currencyLabel => isBurmese ? 'ငွေကြေး' : 'Currency';
  String get membersSection => isBurmese ? 'အဖွဲ့ဝင်များ' : 'Members';
  String get addMember => isBurmese ? 'အဖွဲ့ဝင် ထည့်မည်' : 'Add Member';
  String get memberNameLabel => isBurmese ? 'အဖွဲ့ဝင် အမည်' : 'Member Name';
  String get deactivateMember => isBurmese ? 'နုတ်ထွက် / ပိတ်မည်' : 'Deactivate';
  String get reactivateMember => isBurmese ? 'ပြန်ဖွင့်မည်' : 'Reactivate';
  String get inactiveBadge => isBurmese ? 'ပိတ်ထား' : 'Inactive';
  String get settingsSection => isBurmese ? 'ဆက်တင်များ' : 'App Settings';
  String get languageLabel => isBurmese ? 'ဘာသာစကား' : 'Language';
  String get themeLabel => isBurmese ? 'အရောင်ပုံစံ' : 'Appearance';
  String get themeSystem => isBurmese ? 'စနစ်အတိုင်း' : 'System';
  String get themeLight => isBurmese ? 'အလင်း' : 'Light';
  String get themeDark => isBurmese ? 'အမှောင်' : 'Dark';

  // Daily Reminder & China ROM Alarm
  String get reminderSection =>
      isBurmese ? 'နေ့စဉ်သတိပေးချက် (Reminder / Alarm)' : 'Daily Reminder & Alarm';
  String get reminderToggle => isBurmese ? 'နေ့စဉ်သတိပေးမည်' : 'Enable Daily Reminder';
  String get addAlarmBtn => isBurmese ? 'Alarm ထည့်မည်' : 'Add Alarm';
  String get noAlarmsYet => isBurmese
      ? 'Alarm မရှိသေးပါ။ Add Alarm နှိပ်ပြီး ထည့်နိုင်ပါသည်။'
      : 'No alarms yet. Tap Add Alarm to create one.';
  String get reminderTimeLabel => isBurmese ? 'သတိပေးမည့် အချိန်' : 'Reminder Time';
  String get alarmModeToggle =>
      isBurmese ? 'Alarm Mode (China ROM အတွက်)' : 'Alarm Mode (China ROM)';
  String get alarmModeDesc => isBurmese
      ? 'Xiaomi/OPPO/Vivo တို့တွင် notification မပျောက်စေရန် Alarm Clock စနစ်ဖြင့် နှိုးပေးမည်'
      : 'Uses Android AlarmClock trigger & alarm sound so China ROMs do not kill it';
  String get testReminderBtn => isBurmese ? 'စမ်းသပ်ကြည့်မည်' : 'Test Sound Now';
  String get stopSoundBtn => isBurmese ? 'အသံပိတ်' : 'Stop';
  String get stopAlarmNotifLabel => isBurmese ? 'Alarm ပိတ်မည်' : 'Stop Alarm';
  String get alarmSoundLabel => isBurmese ? 'Alarm အသံ / သီချင်း' : 'Alarm Sound';
  String get defaultAlarmSound =>
      isBurmese ? 'ဖုန်း Alarm အသံ (Default)' : 'Default System Alarm';
  String get pickAlarmSongBtn => isBurmese ? 'သီချင်းရွေးမည်' : 'Choose Song';
  String get resetAlarmSongBtn => isBurmese ? 'Default ပြန်ထား' : 'Use Default';
  String get songSavedToast =>
      isBurmese ? 'Alarm သီချင်း သတ်မှတ်ပြီးပါပြီ။' : 'Custom alarm song saved.';
  String get batterySettingsBtn =>
      isBurmese ? 'Battery / Autostart ဖွင့်ရန်' : 'Battery & Autostart Setup';
  String get notifSettingsBtn =>
      isBurmese ? 'Notification ဆက်တင်' : 'Notification Settings';
  String get notifBlockedWarn => isBurmese
      ? 'Notification ခွင့်ပြုချက် ပိတ်ထားပါသည်။ ဖွင့်ရန် "Notification Settings" ကို နှိပ်ပါ။'
      : 'Notifications are blocked by the system. Tap Settings to enable them.';
  String get appInfoBtn => isBurmese ? 'App Info ဖွင့်မည်' : 'Open App Info';
  String get chinaRomTip => isBurmese
      ? 'China ROM ဖုန်းများ (Xiaomi/OPPO/Vivo) တွင် ညနေတိုင်း မပျက်မကွက်မြည်စေရန် App Info > Battery ကို "No restrictions" ထားပြီး "Autostart" ဖွင့်ပေးပါ။'
      : 'For China ROM phones (Xiaomi/OPPO/Vivo), set Battery to "No restrictions" and enable "Autostart" in App Info for 100% reliable daily alarms.';
  String get reminderScheduledToast =>
      isBurmese ? 'နေ့စဉ်သတိပေးချက် သတ်မှတ်ပြီးပါပြီ။' : 'Daily reminder updated.';
  String get reminderNotifTitle =>
      isBurmese ? 'စိုက်ရှင်း (SiteShinn) • စာရင်းမှတ်ချိန်' : 'SiteShinn • Daily Log Reminder';
  String get reminderNotifBody => isBurmese
      ? 'ယနေ့ ဝင်ငွေ/ထွက်ငွေများကို မှတ်သားဖို့ မမေ့ပါနဲ့နော်!'
      : 'Don\'t forget to record today\'s income & expenses!';
  String get notifChannelName =>
      isBurmese ? 'နေ့စဉ် သတိပေးချက်' : 'Daily Expense Reminder';
  String get notifChannelDesc =>
      isBurmese ? 'နေ့စဉ် ဝင်ငွေ/ထွက်ငွေ မှတ်သားရန် သတိပေးချက်' : 'Daily reminder to log income & expenses';
  String get alarmChannelName =>
      isBurmese ? 'နေ့စဉ် Alarm သတိပေးချက်' : 'Daily Alarm Reminder';
  String get alarmChannelDesc =>
      isBurmese ? 'China ROM ဖုန်းများအတွက် Alarm အသံဖြင့် သတိပေးချက်' : 'Alarm-priority daily reminder for China ROM devices';

  // Onboarding
  String get welcomeTitle =>
      isBurmese ? 'စိုက်ရှင်း (SiteShinn) မှ ကြိုဆိုပါတယ်' : 'Welcome to SiteShinn (စိုက်ရှင်း)';
  String get welcomeSubtitle => isBurmese
      ? 'အဖွဲ့လိုက် စိုက်ရှင်းစာရင်း (သို့မဟုတ်) ကိုယ်ပိုင် ဝင်/ထွက်ငွေစာရင်းကို ၁၀၀% offline ဖြင့် မှတ်သားနိုင်ပါပြီ။'
      : 'Track group roommate splits or personal income & expenses — 100% offline.';
  String get setupAccountBtn => isBurmese ? 'အကောင့်တည်ဆောက်ပြီး စတင်မည်' : 'Create Account & Start';
  String get initialMembersHint => isBurmese
      ? 'အဖွဲ့ဝင်အမည်များ ထည့်ပါ (ဥပမာ - ၅ ဦး)'
      : 'Add members in your group (e.g. 5 roommates)';

  // Validation
  String get requiredField => isBurmese ? 'ဖြည့်စွက်ရန် လိုအပ်ပါသည်' : 'Required';
  String get invalidAmount => isBurmese ? 'မှန်ကန်သော ငွေပမာဏ ထည့်ပါ' : 'Enter a valid amount > 0';
  String get invalidOpeningBalance =>
      isBurmese ? 'မှန်ကန်သော ငွေပမာဏ ထည့်ပါ (>= 0)' : 'Enter a valid balance (>= 0)';
  String get needOneMember => isBurmese ? 'အနည်းဆုံး အဖွဲ့ဝင် ၁ ဦး လိုအပ်ပါသည်' : 'Select at least 1 member';
  String get needTwoMembers =>
      isBurmese ? 'အနည်းဆုံး အဖွဲ့ဝင် ၂ ဦး ထည့်ပါ' : 'Add at least 2 members to share expenses';

  // Version 2: Auth & Cloud Sync
  String get signInTitle => isBurmese ? 'အကောင့်ဝင်မည်' : 'Sign In';
  String get signUpTitle => isBurmese ? 'အကောင့်အသစ် ဖွင့်မည်' : 'Create Account';
  String get emailLabel => isBurmese ? 'အီးမေးလ် (Email)' : 'Email';
  String get passwordLabel => isBurmese ? 'စကားဝှက် (Password)' : 'Password';
  String get displayNameLabel => isBurmese ? 'သင့်အမည်' : 'Your Name';
  String get continueWithGoogle =>
      isBurmese ? 'Google ဖြင့် ဝင်မည်' : 'Continue with Google';
  String get forgotPassword =>
      isBurmese ? 'စကားဝှက် မေ့နေပါသလား?' : 'Forgot Password?';
  String get resetPasswordSent => isBurmese
      ? 'စကားဝှက် ပြန်လည်သတ်မှတ်ရန် link ကို အီးမေးလ်ထဲ ပို့ပြီးပါပြီ။'
      : 'Password reset link sent to your email.';
  String get checkEmailConfirm => isBurmese
      ? 'အကောင့်အတည်ပြုရန် သင့်အီးမေးလ်ကို စစ်ဆေးပါ (သို့) Login ဝင်ကြည့်ပါ။'
      : 'Please check your email to confirm your account, or sign in if confirmation is disabled.';
  String get useOfflineBtn =>
      isBurmese ? 'အင်တာနက်မသုံးဘဲ Offline အဖြစ်သုံးမည်' : 'Continue Offline (Local Only)';
  String get signInToSyncBtn =>
      isBurmese ? 'Cloud Sync သုံးရန် Login ဝင်မည်' : 'Sign In for Cloud Sync';
  String get logoutBtn => isBurmese ? 'အကောင့်ထွက်မည် (Logout)' : 'Log Out';
  String get logoutConfirm =>
      isBurmese ? 'အကောင့်မှ ထွက်လိုပါသလား?' : 'Are you sure you want to log out?';
  String get keepOfflineOnLogout => isBurmese
      ? 'Offline တွင် ဆက်သုံးနိုင်ရန် စာရင်းများ စက်ထဲတွင် သိမ်းထားမည်'
      : 'Keep a local copy on this device for offline mode';
  String get cloudSyncedBadge => isBurmese ? 'Cloud Sync ချိတ်ထားသည်' : 'Cloud Synced';
  String get offlineModeBadge => isBurmese ? 'Offline Local' : 'Offline Mode';

  // Group Invite & Join
  String get joinGroupBtn => isBurmese ? 'Group ထဲ Join မည်' : 'Join Group';
  String get inviteCodeLabel => isBurmese ? 'Invite Code (၆ လုံး)' : 'Invite Code';
  String get inviteCodeCopied =>
      isBurmese ? 'Invite Code ကို Copy ကူးပြီးပါပြီ။' : 'Invite code copied.';
  String get shareInviteLabel => isBurmese ? 'Invite Code' : 'Group Invite Code';
  String get findGroupBtn => isBurmese ? 'Group ရှာမည်' : 'Find Group';
  String get invalidInviteCode =>
      isBurmese ? 'Invite Code မှားယွင်းနေပါသည်။' : 'Group not found for that invite code.';
  String get claimNameHint => isBurmese
      ? 'Group ထဲရှိ သင့်အမည်ကို ရွေးပါ (သို့) အမည်အသစ်ဖြင့် ဝင်ပါ'
      : 'Select your name in this group, or join as a new member';
  String get joinAsNewMember =>
      isBurmese ? 'အဖွဲ့ဝင်အသစ်အဖြစ် ဝင်မည်' : 'Join as new member';
  String get joinedGroupToast =>
      isBurmese ? 'Group ထဲသို့ ဝင်ရောက်ပြီးပါပြီ။' : 'Joined group successfully!';
  String get youBadge => isBurmese ? 'သင်' : 'You';

  // Migration & Transfer Paid
  String get migrateV1Title =>
      isBurmese ? 'V1 Local စာရင်းဟောင်းများကို Cloud တင်မည်' : 'Upload Local V1 Data to Cloud';
  String migrateV1Body(int count) => isBurmese
      ? 'ဖုန်းထဲတွင် သိမ်းထားသော အကောင့် $count ခု တွေ့ရှိပါသည်။ Cloud ထဲသို့ တစ်ခါတည်း ရွှေ့သိမ်းမည်လား?'
      : 'Found $count local account(s) on this device. Upload them to your cloud account?';
  String get migrateNowBtn => isBurmese ? 'Cloud ထဲတင်မည်' : 'Upload Now';
  String get migratedToast =>
      isBurmese ? 'Local စာရင်းများ Cloud ထဲသို့ တင်ပြီးပါပြီ။' : 'Local data uploaded to cloud!';
  String get markPaidLabel => isBurmese ? 'ပေးပြီး' : 'Paid';
  String get markAsPaidHint => isBurmese ? 'ပေးပြီးကြောင်း မှတ်ရန်' : 'Tap to mark paid';

  // Offline & Friendly Error Messages
  String get offlineNetworkError => isBurmese
      ? 'အင်တာနက် ချိတ်ဆက်မှု မရှိပါ (Offline ဖြစ်နေပါသည်)။'
      : 'You are offline. Please check your internet connection.';
  String get serverUnreachableError => isBurmese
      ? 'ဆာဗာ (Google/Firebase) သို့ ချိတ်ဆက်၍ မရပါ။ လက်ရှိ Wi-Fi တွင် VPN ဖွင့်ပြီး ထပ်စမ်းကြည့်ပါ (သို့) Offline ဖြင့် သုံးနိုင်ပါသည်။'
      : 'Cannot reach Google/Firebase on this network. Please try enabling a VPN or switching networks.';
  String get offlineBannerText => isBurmese
      ? 'အင်တာနက် မရှိသဖြင့် Offline Local Mode ဖြင့် အလုပ်လုပ်နေပါသည်'
      : 'Offline detected — running in local offline mode.';
  String get retryOnlineBtn => isBurmese ? 'Online ပြန်စမ်းမည်' : 'Retry Online';
  String get retryBtn => isBurmese ? 'ထပ်စမ်းမည်' : 'Retry';
  String get signInCancelled => isBurmese
      ? 'Google Login ကို ပယ်ဖျက်လိုက်ပါသည်။'
      : 'Google Sign-In was cancelled.';
  String get openBtn => isBurmese ? 'ဖွင့်မည်' : 'Open';
  String get noAppToOpenFile => isBurmese
      ? 'ဤဖိုင်ကို ဖွင့်နိုင်သော App မတွေ့ပါ။ Share မှတစ်ဆင့် ဖွင့်ကြည့်ပါ။'
      : 'No app found to open this file. Try Share instead.';

  // User Guide & In-App Update
  String get userGuideTitle => isBurmese ? 'အသုံးပြုနည်း (User Guide)' : 'User Guide';
  String get userGuideSubtitle => isBurmese
      ? 'Group စာရင်းခွဲနည်း၊ Personal Wallet၊ Sync နှင့် Export လမ်းညွှန်'
      : 'How to use group splits, personal wallet, sync, exports & alarms';
  String get checkUpdateBtn => isBurmese ? 'Update စစ်ဆေးမည်' : 'Check for Updates';
  String get checkingUpdates => isBurmese ? 'Update စစ်ဆေးနေသည်...' : 'Checking for updates...';
  String get upToDateToast =>
      isBurmese ? 'နောက်ဆုံး Version ဖြစ်နေပါပြီ။' : 'You are using the latest version.';
  String get updateAvailableTitle =>
      isBurmese ? 'App Update အသစ် ရှိပါသည်' : 'App Update Available';
  String updateVersionRow(String current, String latest) => isBurmese
      ? 'လက်ရှိ: v$current  →  အသစ်: v$latest'
      : 'Current: v$current  →  Latest: v$latest';
  String get releaseNotesLabel => isBurmese ? 'အသစ်ပါဝင်ချက်များ' : "What's New";
  String get updateNowBtn => isBurmese ? 'Update တင်မည်' : 'Update Now';
  String get laterBtn => isBurmese ? 'နောက်မှ' : 'Later';
  String get downloadingUpdate => isBurmese ? 'APK Download ဆွဲနေသည်...' : 'Downloading APK...';
  String get allowInstallUnknownApps => isBurmese
      ? 'App တင်ခွင့်ပြုရန် "Allow from this source" ကို ဖွင့်ပေးပြီး App ထဲသို့ ပြန်ဝင်လာပါက အလိုအလျောက် ဆက်လုပ်ပေးပါမည်။'
      : 'Enable "Allow from this source" in Settings, then return here to continue automatically.';
  String get updateFailed => isBurmese
      ? 'Update Download မအောင်မြင်ပါ။ အင်တာနက်စစ်ဆေးပြီး ထပ်စမ်းကြည့်ပါ။'
      : 'Update download failed. Please check your connection and try again.';

  // Analytics & Charts
  String get settlementTabLabel => isBurmese ? 'ရှင်းတမ်း' : 'Settlement';
  String get chartsTabLabel => isBurmese ? 'ဂရပ်များ' : 'Charts';
  String get paidVsShareChartTitle =>
      isBurmese ? 'စိုက်ငွေ နှင့် ဝေစု နှိုင်းယှဉ်ချက်' : 'Paid vs Fair Share';
  String get dailySpendingTrendTitle =>
      isBurmese ? 'နေ့စဉ် အသုံးစရိတ် လမ်းကြောင်း' : 'Daily Spending Trend';
  String get incomeVsExpenseTitle =>
      isBurmese ? 'ဝင်ငွေ နှင့် ထွက်ငွေ' : 'Income vs Expense';
  String get cycleTrendTitle =>
      isBurmese ? 'Cycle အလိုက် ကုန်ကျစရိတ်' : 'Spending Across Cycles';
  String get noChartData =>
      isBurmese ? 'ဂရပ်ပြရန် စာရင်းမရှိသေးပါ။' : 'Not enough data to plot yet.';
  String get tapSliceHint => isBurmese
      ? 'အသေးစိတ်ကြည့်ရန် ဂရပ်အပိုင်း/တိုင်များကို ထိကြည့်ပါ'
      : 'Tap chart bars or slices for details';

  // Member Advance / Pre-payment
  String get advanceLabel => isBurmese ? 'ကြိုပေးငွေ' : 'Advance';
  String get addAdvance => isBurmese ? 'ကြိုပေးငွေ မှတ်မည်' : 'Record Advance';
  String get editAdvance => isBurmese ? 'ကြိုပေးငွေ ပြင်ဆင်မည်' : 'Edit Advance';
  String get fromMemberLabel => isBurmese ? 'ပေးသူ (From)' : 'From (Giver)';
  String get toMemberLabel => isBurmese ? 'လက်ခံသူ (To)' : 'To (Receiver)';
  String get sameMemberAdvanceError => isBurmese
      ? 'ပေးသူနှင့် လက်ခံသူ တူနေ၍ မရပါ။'
      : 'Giver and receiver must be different members.';
  String get advanceDefaultTitle => isBurmese ? 'ကြိုပေးငွေ' : 'Member Advance';
  String get advanceNetLabel => isBurmese ? 'ကြိုပေး/ရ' : 'Advance';
  String get advancesCountLabel => isBurmese ? 'ကြိုပေးငွေ' : 'Advances';
  String get advanceInfoNote => isBurmese
      ? 'ကြိုပေးငွေသည် စုစုပေါင်းအသုံးစရိတ်ထဲ မပေါင်းဘဲ ရှင်းတမ်း (Settle Up) တွက်ချက်ရာတွင်သာ ချိန်ညှိပေးပါမည်။'
      : 'Advances adjust member balances at Settle Up without adding to total group spending.';

  // Group Edit Permissions
  String get groupPermissionsLabel =>
      isBurmese ? 'Group ပြင်ဆင်ခွင့် (Permissions)' : 'Group Edit Permissions';
  String get restrictEditTitle => isBurmese
      ? 'ထည့်သူနှင့် Group Owner သာ ပြင်/ဖျက်ခွင့်ပြုမည်'
      : 'Only creator & owner can edit';
  String get restrictEditSubtitle => isBurmese
      ? 'ဖွင့်ထားပါက မိမိကိုယ်တိုင် (သို့) ဖုန်းမရှိသူအတွက် ကိုယ်စားထည့်ပေးထားသော စာရင်းကိုသာ ပြင်/ဖျက်နိုင်ပါမည်။'
      : 'When enabled, members can only edit or delete entries they added (including entries logged for teammates without phones).';
  String get creatorOnlyBadge =>
      isBurmese ? 'ထည့်သူသာ ပြင်နိုင်' : 'Creator only';
  String addedByLabel(String name) =>
      isBurmese ? 'ထည့်သူ: $name' : 'Added by $name';
}
