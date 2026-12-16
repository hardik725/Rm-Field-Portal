import 'package:intl/intl.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../data/dummy_data.dart';
import '../models/customer_model.dart';
import 'package:uuid/uuid.dart';

class IdGenerator {
  static const _uuid = Uuid();

  /// Random unique ID, e.g. "3b241101-e2bb-4255-8caf-4136c566a962"
  static String newId() => _uuid.v4();
}

class DatabaseService {
  static final DatabaseService instance =
      DatabaseService._internal();

  static Database? _database;

  DatabaseService._internal();

  Future<Database> get database async {
    if (_database != null && _database!.isOpen) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();

    final path = join(databasePath, 'rm_field_portal.db');

    return await openDatabase(
      path,
      version: 1,

      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },

      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE employees (
            id TEXT PRIMARY KEY,
            password TEXT NOT NULL,
            name TEXT NOT NULL,
            email TEXT,
            phone TEXT,
            designation TEXT,
            role TEXT,
            department TEXT,
            branchId TEXT,
            branchName TEXT,
            region TEXT,
            reportingManagerId TEXT,
            reportingManagerName TEXT,
            joiningDate TEXT,
            monthlyTarget TEXT,
            achievedAmount TEXT,
            totalClients INTEGER,
            activeLeads INTEGER,
            status TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE customers (
            cif TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            segment TEXT,
            status TEXT,
            location TEXT,
            mobile TEXT,
            email TEXT,
            panStatus TEXT,
            currentProduct TEXT,
            eligibleLimit TEXT,
            rmId TEXT,
            rmName TEXT,
            rmAssignedOn TEXT,
            FOREIGN KEY (rmId) REFERENCES employees(id)
          )
        ''');

        await db.execute('''
          CREATE TABLE followups (
            id TEXT PRIMARY KEY,
            employeeId TEXT NOT NULL,
            customerCif TEXT NOT NULL,
            name TEXT,
            created TEXT NOT NULL,
            resolved TEXT,
            taskType TEXT,
            dueDate TEXT,
            dueTime TEXT,
            active INTEGER NOT NULL DEFAULT 1,
            FOREIGN KEY (employeeId) REFERENCES employees(id),
            FOREIGN KEY (customerCif) REFERENCES customers(cif)
          )
        ''');

        await db.execute(
          'CREATE INDEX idx_customers_rmId ON customers(rmId)',
        );

        await db.execute(
          'CREATE INDEX idx_followups_employeeId ON followups(employeeId)',
        );

        await db.execute(
          'CREATE INDEX idx_followups_customerCif ON followups(customerCif)',
        );

        // Import the initial data after creating the tables.
        await _seedInitialData(db);
      },
    );
  }

  Future<void> _seedInitialData(Database db) async {
    final batch = db.batch();

    // Insert employees first.
    for (final employee in dummyEmployees) {
      batch.insert(
        'employees',
        employee.toMap(),
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }

    // Then customers.
    for (final customer in dummyCustomers) {
      batch.insert(
        'customers',
        customer.toMap(),
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }

    // Finally, follow-ups.
    for (final followup in dummyFollowUps) {
      batch.insert(
        'followups',
        {
          ...followup.toMap(),
          'id': IdGenerator.newId(), // placed last, so it overrides any id in toMap()
        },
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
    await batch.commit(noResult: true);
  }

  Future<Map<String, dynamic>?> getEmployeeById(String id) async {
  final db = await database;

  final result = await db.query(
    'employees',
    where: 'id = ?',
    whereArgs: [id],
    limit: 1,
  );

  if (result.isEmpty) return null;

  return result.first;
}
  Future<List<Map<String, dynamic>>> getFollowUpData(String id) async {
    final db = await database;
    final result = await db.query(
      'followups',
      where: 'employeeId = ?',
      whereArgs: [id],
    );
    return result;
  }

  Future<List<Map<String, dynamic>>> getCustomerData(String id) async {
    final db = await database;
    final result = await db.query(
      'customers',
      where: 'rmId = ?',
      whereArgs: [id],
    );
    return result;
  }

  Future<void> updateStatus(String cif, CustomerStatus status) async {
    final db = await database;
    final count = await db.update(
      'customers',
      {'panStatus': status.name},
      where: 'cif = ?',
      whereArgs: [cif],
    );

    if (count == 0) {
      throw StateError('No customer found with cif $cif');
    }
  }

  Future<void>updateFollowUpStatus(String id, String today) async{
    final db = await database;
    await db.update(
      'followups', 
      {'active': 0,
      'resolved': today},
      where: 'id = ?',
      whereArgs: [id]
      );
  }

Future<Map<String, dynamic>> addNewFollowUp(
  String cif,
  String taskType,
  String dueDate,
  String dueTime,
  Map<String, dynamic> rm,
  Map<String, dynamic> cust,
) async {
  final db = await database;

  final followUp = <String, dynamic>{
    'id': IdGenerator.newId(),
    'employeeId': rm['id'],
    'customerCif': cif,
    'name': cust['name'],
    'created': DateFormat('yyyy-MM-dd').format(DateTime.now()),
    'resolved': null,
    'taskType': taskType,
    'dueDate': dueDate,
    'dueTime': dueTime,
    'active': 1,
  };

  // Throws a DatabaseException on failure (foreign key, duplicate id, etc.)
  await db.insert(
    'followups',
    followUp,
    conflictAlgorithm: ConflictAlgorithm.abort,
  );

  return followUp;
}

Future<Map<String,dynamic>> addCustomer(
  String name,
  String segment,
  String status,
  String location,
  String mobile,
  String email,
  String panStatus,
  String rmId,
  String rmName,
) async {
  final db = await database;
  final date = DateFormat('yyyy-MM-dd').format(DateTime.now());
  final tt = await db.query('customers',
  columns: ['cif'],
  orderBy: 'CAST(cif as INTEGER) DESC',
  limit: 1);
  final String cif = tt.isEmpty ? '100000' : (int.parse(tt.first['cif'].toString())+1).toString();
  final customer = <String,dynamic>{
    'cif': cif,
    'name': name,
    'segment': segment,
    'status': status,
    'location': location,
    'mobile': mobile,
    'email': email,
    'panStatus': panStatus,
    'currentProduct': null,
    'eligibleLimit': null,
    'rmId': rmId,
    'rmName': rmName,
    'rmAssignedOn': date
  };
  await db.insert('customers', customer);
  return customer; 
}
/*
    cif: '88492018',
    name: 'Vikram Singh',
    segment: 'Premium',
    status: CustomerStatus.verified,
    location: 'Bandra',
    mobile: '+91 98200 55555',
    email: 'vikram.s@mail.com',
    panStatus: 'Verified',
    currentProduct: 'Savings Plus',
    eligibleLimit: '₹12,00,000',
    rmId: 'EMP10429',
    rmName: 'Rahul Sharma',
    rmAssignedOn: '2021-11-30',
*/
  Future<void> closeDatabase() async {
    if (_database != null && _database!.isOpen) {
      await _database!.close();
      _database = null;
    }
  }
}