import 'expense.dart';

enum AccountType {
  group('group'),
  personal('personal');

  final String key;
  const AccountType(this.key);

  static AccountType fromKey(String? key) {
    return AccountType.values.firstWhere(
      (t) => t.key == key,
      orElse: () => AccountType.group,
    );
  }
}

class Account {
  final String id;
  final String? ownerId;
  final String name;
  final String currencyCode;
  final AccountType accountType;
  final double openingBalance;
  final String? inviteCode;
  final bool restrictEditToCreator;
  final DateTime createdAt;

  const Account({
    required this.id,
    this.ownerId,
    required this.name,
    required this.currencyCode,
    this.accountType = AccountType.group,
    this.openingBalance = 0,
    this.inviteCode,
    this.restrictEditToCreator = false,
    required this.createdAt,
  });

  bool get isPersonal => accountType == AccountType.personal;
  bool get isGroup => accountType == AccountType.group;

  bool isOwnerOrLocal(String? currentUserId) =>
      currentUserId == null || ownerId == null || ownerId == currentUserId;

  /// Returns true when [currentUserId] is allowed to edit/delete [expense].
  ///
  /// In strict team mode ([restrictEditToCreator]), only the entry's creator
  /// (covering entries logged on behalf of members without phones) and the
  /// group owner may edit or delete it.
  bool canModifyExpense(Expense expense, {required String? currentUserId}) {
    if (!isGroup || !restrictEditToCreator) return true;
    if (currentUserId == null || ownerId == null) return true;
    if (ownerId == currentUserId) return true;
    if (expense.createdByUserId == null) return true;
    return expense.createdByUserId == currentUserId;
  }

  Account copyWith({
    String? id,
    String? ownerId,
    String? name,
    String? currencyCode,
    AccountType? accountType,
    double? openingBalance,
    String? inviteCode,
    bool? restrictEditToCreator,
    DateTime? createdAt,
  }) {
    return Account(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      name: name ?? this.name,
      currencyCode: currencyCode ?? this.currencyCode,
      accountType: accountType ?? this.accountType,
      openingBalance: openingBalance ?? this.openingBalance,
      inviteCode: inviteCode ?? this.inviteCode,
      restrictEditToCreator:
          restrictEditToCreator ?? this.restrictEditToCreator,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'owner_id': ownerId,
      'name': name,
      'currency_code': currencyCode,
      'account_type': accountType.key,
      'opening_balance': openingBalance,
      'invite_code': inviteCode,
      'restrict_edit_to_creator': restrictEditToCreator ? 1 : 0,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory Account.fromMap(Map<String, dynamic> map) {
    final rawRestrict = map['restrict_edit_to_creator'];
    final restrictEdit =
        rawRestrict is bool ? rawRestrict : ((rawRestrict as int? ?? 0) == 1);
    return Account(
      id: map['id'] as String,
      ownerId: map['owner_id'] as String?,
      name: map['name'] as String,
      currencyCode: map['currency_code'] as String? ?? 'MMK',
      accountType: AccountType.fromKey(map['account_type'] as String?),
      openingBalance: (map['opening_balance'] as num?)?.toDouble() ?? 0,
      inviteCode: map['invite_code'] as String?,
      restrictEditToCreator: restrictEdit,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}
