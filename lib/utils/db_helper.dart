import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static Database? _database;
  static const String cartTableName = 'cart';
  static const String wishlistTableName = 'wishlist';

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'ecommerce.db');
    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('''
          CREATE TABLE $cartTableName (
            id INTEGER PRIMARY KEY,
            productId INTEGER,
            quantity INTEGER
          )
          ''');
      await db.execute('''
          CREATE TABLE $wishlistTableName (
            id INTEGER PRIMARY KEY,
            title TEXT,
            price REAL,
            description TEXT,
            category TEXT,
            image TEXT,
            rating TEXT
          )
          ''');
    });
  }

  Future<void> addToCart(int productId) async {
    final db = await database;
    await db.insert(cartTableName, {'productId': productId, 'quantity': 1},
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> removeFromCart(int productId) async {
    final db = await database;
    await db.delete(cartTableName, where: 'productId = ?', whereArgs: [productId]);
  }

  Future<List<Map<String, dynamic>>> getCartItems() async {
    final db = await database;
    return await db.query(cartTableName);
  }

  Future<void> addToWishlist(Map<String, dynamic> wishlistItem) async {
    final db = await database;
    await db.insert(wishlistTableName, wishlistItem,
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> removeFromWishlist(int id) async {
    final db = await database;
    await db.delete(wishlistTableName, where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getWishlistItems() async {
    final db = await database;
    return await db.query(wishlistTableName);
  }
}
