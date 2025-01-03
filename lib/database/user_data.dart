import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/users.dart';

class DatabaseHelper {
  final String databaseName = "userDetails.db";

  // SQL statement for creating the users table
  final String usersTable = "CREATE TABLE users("
      "usrId INTEGER PRIMARY KEY AUTOINCREMENT, "
      "usrName TEXT UNIQUE, "
      "usrPassword TEXT, "
      "email TEXT, "
      "phoneNumber TEXT, "
      "firstName TEXT, "
      "surname TEXT)"; // Include new fields

  // Initialize the database and create the table if it doesn't exist
  Future<Database> initDB() async {
    final String databasePath = await getDatabasesPath();
    final String path = join(databasePath, databaseName);
    return openDatabase(
      path,
      version: 1, // Increment the version for changes
      onCreate: (db, version) async {
        await db.execute(usersTable);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        // Handle database upgrades by dropping and recreating the table
        await db.execute("DROP TABLE IF EXISTS users");
        await db.execute(usersTable);
      },
    );
  }

  // Method to log in a user
  Future<Users?> login(Users user) async {
    final Database db = await initDB();
    var result = await db.rawQuery(
      "SELECT * FROM users WHERE usrName = ? AND usrPassword = ?",
      [user.usrName, user.usrPassword],
    );

    if (kDebugMode) {
      print('Login query result: $result'); // Debugging line
    }

    if (result.isNotEmpty) {
      return Users.fromMap(result.first);
    } else {
      return null; // No user found
    }
  }

  // Method to sign up a new user
  Future<int> signup(Users user) async {
    final Database db = await initDB();
    return db.insert('users', user.toMap());
  }

  // Check if a username is already taken
  Future<bool> isUsernameTaken(String username) async {
    final Database db = await initDB();
    var result = await db.rawQuery("SELECT * FROM users WHERE usrName = ?", [username]);
    return result.isNotEmpty;
  }

  // Check if an email is already taken
  Future<bool> isEmailTaken(String email) async {
    final Database db = await initDB();
    var result = await db.rawQuery("SELECT * FROM users WHERE email = ?", [email]);
    return result.isNotEmpty;
  }
}