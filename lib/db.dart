import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:sqflite_app/model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._instance();
  static Database? _database;

  DatabaseHelper._instance();

  Future<Database> get db async {
    _database ??= await initDb();
    return _database!;
  }

  Future<Database> initDb() async {
    String databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'm');

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE tasks (
        id Integer Primary Key,
        description Text,
        task Text
      )
    ''');
  }

  Future<int> insertTask(Model model) async {
    Database db = await instance.db;
    return await db.insert("tasks", model.toMap());
  }

  Future<List<Map<String, dynamic>>> queryAllTasks() async {
    Database db = await instance.db;
    return await db.query('tasks');
  }

  Future<int> updateTask(Model user) async {
    Database db = await instance.db;
    return await db.update(
      'gfg_users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  Future<int> deleteTask(int id) async {
    Database db = await instance.db;
    return await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  Future getTask() async {
    Database db = await instance.db;
    List<Map<String, dynamic>> tasks = await db.query('tasks');
    List<Model> listModel = await tasks.map((e) {
      return Model.fromJson(e);
    }).toList();
    return listModel;
  }
}
