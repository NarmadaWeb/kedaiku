import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('kedaiku.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const integerType = 'INTEGER NOT NULL';
    const realType = 'REAL NOT NULL';

    // Users Table
    await db.execute('''
CREATE TABLE users ( 
  id $idType, 
  name $textType,
  email $textType,
  password $textType,
  phone $textType,
  address $textType
  )
''');

    // Products Table
    await db.execute('''
CREATE TABLE products ( 
  id $idType, 
  name $textType,
  description $textType,
  price $realType,
  imageUrl $textType,
  category $textType
  )
''');

    // Cart Table
    await db.execute('''
CREATE TABLE cart ( 
  id $idType, 
  userId $integerType,
  productId $integerType,
  quantity $integerType,
  FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE,
  FOREIGN KEY (productId) REFERENCES products (id) ON DELETE CASCADE
  )
''');

    // Orders Table
    await db.execute('''
CREATE TABLE orders ( 
  id $idType, 
  userId $integerType,
  totalPrice $realType,
  status $textType,
  createdAt $textType,
  FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
  )
''');

    // Order Items Table
    await db.execute('''
CREATE TABLE order_items ( 
  id $idType, 
  orderId $integerType,
  productId $integerType,
  quantity $integerType,
  priceAtPurchase $realType,
  FOREIGN KEY (orderId) REFERENCES orders (id) ON DELETE CASCADE,
  FOREIGN KEY (productId) REFERENCES products (id) ON DELETE NO ACTION
  )
''');

    // Seed Initial Data
    await _seedProducts(db);
  }

  Future<void> _seedProducts(Database db) async {
    final List<Map<String, dynamic>> initialProducts = [
      {
        'name': 'Espresso',
        'description': 'Kopi hitam pekat dengan aroma kuat.',
        'price': 18000.0,
        'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBbuyjcXPMH3z_G1WEfCmNwtmlvjDvG6F5Ni-Qy0_Oc_DTIb0pRD2cjlWp9KneQ18eSvFaHh017bYbALKyu8nGW_jbshBy4wya8IFMxVNdgBOo3vroJvDZbA-rD-ezSljJsctkII6KFFxaKmsFvi61wwn6TYG_1GY709k2K7mK7wTMpivWJYoxRla211jB-sFDm9rM9taRUQECkNGPrrI7Ax_Jw5YT-hEuxngbok_8PNh7vQjfmmkRMyiz77Qnw-uLOz0m53xnithw',
        'category': 'Kopi'
      },
      {
        'name': 'Croissant Coklat',
        'description': 'Roti sabit dengan isian coklat lumer.',
        'price': 22000.0,
        'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAbymTv4IxR8EykUrmXULtIb1TGVhEJhgzBr3SZb0O3V-VOif596wAcsbPzlC3XK8xCsWWR13wq78vEnkNFZCTWRLCN4PwJ6XJuQ6EpfqGz9z92GziLhl8l-Uar81QhwmDiS2m946ZLT65__hPaA4jxKY1orQHFeUUd-c64OpLkw4E3jhKm0kgbMEE9FRngUs2Nb34Aq6fBke1kpMESEXK5_iBFUBYXsG2mDmunop4efeTArS_x3tKoFGyRUeeuNYUO4cD9yotNtIk',
        'category': 'Roti & Kue'
      },
      {
        'name': 'Es Teh Leci',
        'description': 'Teh segar dengan rasa leci manis.',
        'price': 20000.0,
        'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCZ3ORCVfhGVXcjU6wdllQS5CxeWYcSeKNLTkrTfakItpfCokFcJDZkiB3RUGGk-eYttnzCpLdGbk7cc6VrbShGvqjjKMlokGprqn0VLbU9gGNN0jqq1I21qol6piDUokGjGpeuFSEgTLuNUQU_0M1tpHmmBMcn3QpJeulgimq1nEHimKDQU3-MTMixMKPsNQMPZxPXcq1x3qxc8xhnDSLbS_sUfyu6gscqxMLg7ZuSXOqfxSrJ-tVa-lc9zjjHgfIaXrhWHANHtfE',
        'category': 'Teh'
      },
      {
        'name': 'Cappuccino',
        'description': 'Espresso dengan susu steamed dan foam tebal.',
        'price': 25000.0,
        'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBoQ7GTLP6bw1INJVkl8W6ag8u18K62EptOqtw7V82GYr6nTOixkNSuYl3VKpbbPaRPPMbl92aegQP3KrDras9i3WllkeglsRcOOtJW7QBz6ipuulLKB2-RLuw_rwnjWFMFrJiIqKW0Tk1lR4G1gbyjtmhGRJAbZiur3nwAXvK8nJy6-vCNicqixtkkGIYlc2aQ3vFpVcW4T6yiW-H_qmHLV6-JAJiBqZet3kaL39u4hcg7CsupIQBCzrAeB5Bdn0TXXOTkIvemKUI',
        'category': 'Kopi'
      },
      {
        'name': 'Kentang Goreng',
        'description': 'Kentang goreng renyah dengan bumbu spesial.',
        'price': 15000.0,
        'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBUbBg4EgdKLTN6M89k-RtC5ZbhAIp6L3Kbnv8CwcFTWXLDw35REJ_khlgx6LkzZFo42lmyEp_sBMDC9WcbD5hO4usgdNglN6bUVqVs0jC8vF1tFey5UrG76qe6TwRM09N4EqHLyGZ-n9epsErzy6rCajSgPAYjfMDuCXXvBHqle6zlnsJrLSZFFw4QrnCX6HqsIESenGh2cmViJQ3YsfRc7LU4wmy_-J9c-XomsgBq4mjdPedLe7VCxLBlR37cO4rRPxiZsLEJPHg',
        'category': 'Snack'
      },
      {
        'name': 'Red Velvet Cake',
        'description': 'Kue red velvet lembut dengan cream cheese.',
        'price': 30000.0,
        'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCv0jjj5rej-tEkLpODpVbhI1NC9Xjs0_fBgswp_dMCPqk3n85ctk56BilNwFqxSDtxHJPN_AeYn3PDn2oG5LVGlM1FUjBY02yrTxI5wHcOmODGM2L9KAJudVgTcRch-BM7PhPKjtlKpRFDqtj8EDHDwmWu2Aum6AUijm1nhGAbtoXUT9Zd8QGFuNI7JDz_4kcWl0QsnRh_ML7ZIiYFuXp7zlVtHDfHuahOIOlYB1xLK0vuU3DIDFXuLn9ix3wC_ETjH5y4jnd-oM0',
        'category': 'Roti & Kue'
      },
      {
        'name': 'Nasi Goreng Spesial',
        'description': 'Nasi goreng dengan telur, ayam, dan udang.',
        'price': 25000.0,
        'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDawwk63G1qZc_81KOjqdZaBjk03Z-odH-ehdVHl6nU67A6q-R8nv2l4HNmlaklbG62aPDccjpW-ui11cBh1ff6gKmB3TYHyV5Grgvd_aR71Eha7eie390RJsXlNlEQumSZEI4FSCVVWBGgdyuve982VqmFFfbBbCkc9hOl1865k_-iUuu5hrGq8EZqQpnOuLmrMzlFuhTYPSYQDk3v13m_PiJ2Bo3OgOTLUvGsJdjFhxRt4vf8uZvhGWxuTFG8vHkqRgkmAAS-if4',
        'category': 'Makanan'
      },
       {
        'name': 'Soto Ayam Lamongan',
        'description': 'Sup ayam bening kaya rempah.',
        'price': 18000.0,
        'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCTp021Imy9X_ZjZWO2BNGI-sd5dIP2V6dnFGLv-qcht22cvM8molNRkeS3TGU86pxwoSpyfEZN3sG1Z1h9PV18N5mC4jmeGzVGpDfRO_T0YxFdTjWf_-q_OPjgP3VcWvbESbuxJ6IRedoNTsiCChH911MFebP0S06qUJnj1Oo5CrYExe3gdEeIXbWi7pIdivEtWxovWCs2-whFxezfy8PUkU7feGTGZe5mwP_K_7HZlUmWTnqVaCHuC9lUrEqfEbXKMGdjpLBhADs',
        'category': 'Makanan'
      },
       {
        'name': 'Pizza Margherita',
        'description': 'Pizza klasik dengan saus tomat dan keju.',
        'price': 65000.0,
        'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDieuB6lNLB5RAn0AN451FRyL_fpbxtnwCpM5QBTNXembAn187UoCngfz8rb_rc1z4QqbeG6gW1AuuLPl2Y06cVPNzPJR0tT5xINvYG3fy8R2hr40FiingMqXhzknhelT9DisTFYrRGX5jpdePHekZHEZepx0eL62NHspCxZRIasI_gBX07RYwpgtjASczn_yEmFh0-uZpa9-qRolEJFINZIm9v9bpZHVGbyuiEQBiMpE_LEGj8IiRmpmTKcwC-UWAu8KRRPpu72zw',
        'category': 'Makanan'
      },
       {
        'name': 'Sate Sapi',
        'description': 'Sate daging sapi dengan bumbu kacang.',
        'price': 30000.0,
        'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAKMPYGDRPCdsxIaw1JG98nBOb_resT9vtfznLuEj5JJIJo2IHTIrhziO3zpyyow2Taa8XaZyO0wPvuZDMc_smljDhPudF1HCsyL9ZY8KvlLKak35ZG5ZPHw2OVd3fOSOBo0Zp40DZMWdxZENEojklsGV5DnFQ44HPG9C_puhnvBHiDoDTgpwC7h8SZyEbqHfPR6zVhpGisnHH6feeYIjCVvr8RS5xGcTnH12A6Vhcz-X47-KWFspBTVOQfGshnJ3og55aqKIB_O5Q',
        'category': 'Makanan'
      },
    ];

    for (var product in initialProducts) {
      await db.insert('products', product);
    }
  }

  // User Methods
  Future<User?> register(User user) async {
    final db = await instance.database;
    // Check if email exists
    final result = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [user.email],
    );

    if (result.isNotEmpty) {
      throw Exception('Email already exists');
    }

    final id = await db.insert('users', user.toJson());
    return user.copy(id: id);
  }

  Future<User?> login(String email, String password) async {
    final db = await instance.database;
    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (result.isNotEmpty) {
      return User.fromJson(result.first);
    } else {
      return null;
    }
  }

  // Product Methods
  Future<List<Product>> getAllProducts() async {
    final db = await instance.database;
    final result = await db.query('products');
    return result.map((json) => Product.fromJson(json)).toList();
  }
  
  Future<List<Product>> getProductsByCategory(String category) async {
    final db = await instance.database;
    final result = await db.query(
      'products',
      where: 'category = ?',
      whereArgs: [category],
    );
    return result.map((json) => Product.fromJson(json)).toList();
  }

  // Cart Methods
  Future<void> addToCart(int userId, int productId) async {
    final db = await instance.database;
    
    // Check if item already in cart
    final result = await db.query(
      'cart',
      where: 'userId = ? AND productId = ?',
      whereArgs: [userId, productId],
    );

    if (result.isNotEmpty) {
      // Update quantity
      int currentQty = result.first['quantity'] as int;
      await db.update(
        'cart',
        {'quantity': currentQty + 1},
        where: 'userId = ? AND productId = ?',
        whereArgs: [userId, productId],
      );
    } else {
      // Insert new
      await db.insert('cart', {
        'userId': userId,
        'productId': productId,
        'quantity': 1,
      });
    }
  }

  Future<List<CartItem>> getCartItems(int userId) async {
    final db = await instance.database;
    final result = await db.rawQuery('''
      SELECT c.id, c.quantity, p.id as productId, p.name, p.description, p.price, p.imageUrl, p.category 
      FROM cart c
      JOIN products p ON c.productId = p.id
      WHERE c.userId = ?
    ''', [userId]);

    return result.map((json) => CartItem.fromJson(json)).toList();
  }
  
  Future<void> updateCartItemQuantity(int cartId, int quantity) async {
    final db = await instance.database;
    if (quantity <= 0) {
      await db.delete('cart', where: 'id = ?', whereArgs: [cartId]);
    } else {
      await db.update('cart', {'quantity': quantity}, where: 'id = ?', whereArgs: [cartId]);
    }
  }

  Future<void> clearCart(int userId) async {
    final db = await instance.database;
    await db.delete('cart', where: 'userId = ?', whereArgs: [userId]);
  }
  
  // Order Methods
  Future<int> createOrder(int userId, double totalPrice, List<CartItem> items) async {
     final db = await instance.database;
     final batch = db.batch();
     
     // Create Order
     final orderId = await db.insert('orders', {
       'userId': userId,
       'totalPrice': totalPrice,
       'status': 'Pending',
       'createdAt': DateTime.now().toIso8601String(),
     });
     
     // Add items
     for (var item in items) {
       batch.insert('order_items', {
         'orderId': orderId,
         'productId': item.product.id,
         'quantity': item.quantity,
         'priceAtPurchase': item.product.price,
       });
     }
     
     await batch.commit();
     return orderId;
  }
}
