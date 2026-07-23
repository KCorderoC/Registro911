import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/event.dart';

class DatabaseHelper {
  static Database? database;
  static Future<Database> getDatabase() async {
    if (database != null) {
      return database!;
    }

    database = await openDatabase(
      join(await getDatabasesPath(), 'events.db'),

      version: 1,

      onCreate: createDatabase,
    );

    return database!;
  }

  static Future<void> createDatabase(Database db, int version) async {
    await db.execute('''
    CREATE TABLE events(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT,
      description TEXT,
      date TEXT,
      image TEXT
    )
  ''');
  }

  static Future<int> insertEvent(Event event) async {
    final db = await getDatabase();

    return await db.insert('events', {
      'title': event.title,

      'description': event.description,

      'date': event.date,

      'image': event.image,
    });
  }

  static Future<List<Event>> getEvents() async {
    final db = await getDatabase();

    final List<Map<String, dynamic>> maps = await db.query('events');

    return List.generate(maps.length, (index) {
      return Event(
        id: maps[index]['id'],

        title: maps[index]['title'],

        description: maps[index]['description'],

        date: maps[index]['date'],

        image: maps[index]['image'],
      );
    });
  }

  static Future<int> deleteEvent(int id) async {
    final db = await getDatabase();

    return await db.delete('events', where: 'id = ?', whereArgs: [id]);
  }
}

