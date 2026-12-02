import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbDir = await getDatabasesPath();
    final dbPath = p.join(dbDir, 'siteshinn.db');
    return openDatabase(
      dbPath,
      version: 5,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE accounts (
        id TEXT PRIMARY KEY,
        owner_id TEXT,
        cached_for_uid TEXT,
        name TEXT NOT NULL,
        currency_code TEXT NOT NULL DEFAULT 'MMK',
        account_type TEXT NOT NULL DEFAULT 'group',
        opening_balance REAL NOT NULL DEFAULT 0,
        invite_code TEXT,
        restrict_edit_to_creator INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE members (
        id TEXT PRIMARY KEY,
        account_id TEXT NOT NULL,
        user_id TEXT,
        name TEXT NOT NULL,
        is_active INTEGER NOT NULL DEFAULT 1,
        created_at TEXT NOT NULL,
        FOREIGN KEY (account_id) REFERENCES accounts(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE cycles (
        id TEXT PRIMARY KEY,
        account_id TEXT NOT NULL,
        title TEXT NOT NULL,
        start_date TEXT NOT NULL,
        end_date TEXT,
        is_settled INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (account_id) REFERENCES accounts(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE expenses (
        id TEXT PRIMARY KEY,
        account_id TEXT NOT NULL,
        cycle_id TEXT NOT NULL,
        paid_by_member_id TEXT,
        created_by_user_id TEXT,
        tx_type TEXT NOT NULL DEFAULT 'expense',
        title TEXT NOT NULL,
        category TEXT NOT NULL,
        amount REAL NOT NULL,
        expense_date TEXT NOT NULL,
        created_at TEXT NOT NULL,
        FOREIGN KEY (account_id) REFERENCES accounts(id) ON DELETE CASCADE,
        FOREIGN KEY (cycle_id) REFERENCES cycles(id) ON DELETE CASCADE,
        FOREIGN KEY (paid_by_member_id) REFERENCES members(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE expense_splits (
        id TEXT PRIMARY KEY,
        expense_id TEXT NOT NULL,
        member_id TEXT NOT NULL,
        share_amount REAL NOT NULL,
        FOREIGN KEY (expense_id) REFERENCES expenses(id) ON DELETE CASCADE,
        FOREIGN KEY (member_id) REFERENCES members(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE settlement_transfers (
        id TEXT PRIMARY KEY,
        cycle_id TEXT NOT NULL,
        from_member_id TEXT NOT NULL,
        to_member_id TEXT NOT NULL,
        amount REAL NOT NULL,
        is_paid INTEGER NOT NULL DEFAULT 0,
        paid_at TEXT,
        FOREIGN KEY (cycle_id) REFERENCES cycles(id) ON DELETE CASCADE,
        FOREIGN KEY (from_member_id) REFERENCES members(id),
        FOREIGN KEY (to_member_id) REFERENCES members(id)
      )
    ''');

    await db.execute('''
      CREATE TABLE pending_sync_ops (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        uid_scope TEXT NOT NULL,
        account_id TEXT NOT NULL,
        op_type TEXT NOT NULL,
        entity_id TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');

    await _createIndexes(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('PRAGMA foreign_keys = OFF');
      await db.transaction((txn) async {
        await txn.execute(
          "ALTER TABLE accounts ADD COLUMN account_type TEXT NOT NULL DEFAULT 'group'",
        );
        await txn.execute(
          'ALTER TABLE accounts ADD COLUMN opening_balance REAL NOT NULL DEFAULT 0',
        );

        await txn.execute('''
          CREATE TABLE expenses_v2 (
            id TEXT PRIMARY KEY,
            account_id TEXT NOT NULL,
            cycle_id TEXT NOT NULL,
            paid_by_member_id TEXT,
            tx_type TEXT NOT NULL DEFAULT 'expense',
            title TEXT NOT NULL,
            category TEXT NOT NULL,
            amount REAL NOT NULL,
            expense_date TEXT NOT NULL,
            created_at TEXT NOT NULL,
            FOREIGN KEY (account_id) REFERENCES accounts(id) ON DELETE CASCADE,
            FOREIGN KEY (cycle_id) REFERENCES cycles(id) ON DELETE CASCADE,
            FOREIGN KEY (paid_by_member_id) REFERENCES members(id)
          )
        ''');

        await txn.execute('''
          INSERT INTO expenses_v2 (
            id, account_id, cycle_id, paid_by_member_id, tx_type,
            title, category, amount, expense_date, created_at
          )
          SELECT
            id, account_id, cycle_id, paid_by_member_id, 'expense',
            title, category, amount, expense_date, created_at
          FROM expenses
        ''');

        await txn.execute('DROP TABLE expenses');
        await txn.execute('ALTER TABLE expenses_v2 RENAME TO expenses');
        await txn.execute(
          'CREATE INDEX IF NOT EXISTS idx_expenses_cycle ON expenses(cycle_id, expense_date DESC)',
        );
      });
      await db.execute('PRAGMA foreign_keys = ON');
    }

    if (oldVersion < 3) {
      await db.transaction((txn) async {
        await txn.execute('ALTER TABLE accounts ADD COLUMN owner_id TEXT');
        await txn.execute('ALTER TABLE accounts ADD COLUMN invite_code TEXT');
        await txn.execute('ALTER TABLE members ADD COLUMN user_id TEXT');
        await txn.execute(
          'ALTER TABLE expenses ADD COLUMN created_by_user_id TEXT',
        );
        await txn.execute(
          'ALTER TABLE settlement_transfers ADD COLUMN is_paid INTEGER NOT NULL DEFAULT 0',
        );
        await txn.execute(
          'ALTER TABLE settlement_transfers ADD COLUMN paid_at TEXT',
        );
      });
    }

    if (oldVersion < 4) {
      await db.transaction((txn) async {
        await txn.execute(
          'ALTER TABLE accounts ADD COLUMN cached_for_uid TEXT',
        );
        await txn.execute('''
          CREATE TABLE IF NOT EXISTS pending_sync_ops (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            uid_scope TEXT NOT NULL,
            account_id TEXT NOT NULL,
            op_type TEXT NOT NULL,
            entity_id TEXT NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');
      });
    }

    if (oldVersion < 5) {
      await db.execute(
        'ALTER TABLE accounts ADD COLUMN restrict_edit_to_creator INTEGER NOT NULL DEFAULT 0',
      );
    }
  }

  Future<void> _createIndexes(Database db) async {
    await db.execute(
      'CREATE INDEX idx_members_account ON members(account_id)',
    );
    await db.execute(
      'CREATE INDEX idx_cycles_account ON cycles(account_id, is_settled)',
    );
    await db.execute(
      'CREATE INDEX idx_expenses_cycle ON expenses(cycle_id, expense_date DESC)',
    );
    await db.execute(
      'CREATE INDEX idx_splits_expense ON expense_splits(expense_id)',
    );
  }
}
