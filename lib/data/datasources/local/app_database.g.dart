// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $AppDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $AppDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<AppDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorAppDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract databaseBuilder(String name) =>
      _$AppDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$AppDatabaseBuilder(null);
}

class _$AppDatabaseBuilder implements $AppDatabaseBuilderContract {
  _$AppDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $AppDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<AppDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$AppDatabase();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$AppDatabase extends AppDatabase {
  _$AppDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  OrderDao? _orderDaoInstance;

  OrderItemDao? _ordeItemrDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
            database, startVersion, endVersion, migrations);

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `order_data` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `orderId` TEXT NOT NULL, `userId` INTEGER NOT NULL, `description` TEXT NOT NULL, `totalPrice` TEXT NOT NULL, `orderDate` TEXT NOT NULL, `status` TEXT NOT NULL)');
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `order_item` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `orderId` TEXT NOT NULL, `productId` INTEGER NOT NULL, `productDescription` TEXT NOT NULL, `productImageUrl` TEXT NOT NULL, `quantity` INTEGER NOT NULL, `price` TEXT NOT NULL, `totalPrice` TEXT NOT NULL)');

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  OrderDao get orderDao {
    return _orderDaoInstance ??= _$OrderDao(database, changeListener);
  }

  @override
  OrderItemDao get ordeItemrDao {
    return _ordeItemrDaoInstance ??= _$OrderItemDao(database, changeListener);
  }
}

class _$OrderDao extends OrderDao {
  _$OrderDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _orderFloorEntityInsertionAdapter = InsertionAdapter(
            database,
            'order_data',
            (OrderFloorEntity item) => <String, Object?>{
                  'id': item.id,
                  'orderId': item.orderId,
                  'userId': item.userId,
                  'description': item.description,
                  'totalPrice': item.totalPrice,
                  'orderDate': item.orderDate,
                  'status': item.status
                }),
        _orderFloorEntityUpdateAdapter = UpdateAdapter(
            database,
            'order_data',
            ['id'],
            (OrderFloorEntity item) => <String, Object?>{
                  'id': item.id,
                  'orderId': item.orderId,
                  'userId': item.userId,
                  'description': item.description,
                  'totalPrice': item.totalPrice,
                  'orderDate': item.orderDate,
                  'status': item.status
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<OrderFloorEntity> _orderFloorEntityInsertionAdapter;

  final UpdateAdapter<OrderFloorEntity> _orderFloorEntityUpdateAdapter;

  @override
  Future<List<OrderFloorEntity>> getAllOrders() async {
    return _queryAdapter.queryList('SELECT * FROM order_data',
        mapper: (Map<String, Object?> row) => OrderFloorEntity(
            row['id'] as int?,
            row['orderId'] as String,
            row['userId'] as int,
            row['description'] as String,
            row['totalPrice'] as String,
            row['orderDate'] as String,
            row['status'] as String));
  }

  @override
  Future<OrderFloorEntity?> getById(int id) async {
    return _queryAdapter.query('SELECT * FROM order_data WHERE id = ?1',
        mapper: (Map<String, Object?> row) => OrderFloorEntity(
            row['id'] as int?,
            row['orderId'] as String,
            row['userId'] as int,
            row['description'] as String,
            row['totalPrice'] as String,
            row['orderDate'] as String,
            row['status'] as String),
        arguments: [id]);
  }

  @override
  Future<OrderFloorEntity?> getByOrderId(String id) async {
    return _queryAdapter.query('SELECT * FROM order_data WHERE orderId = ?1',
        mapper: (Map<String, Object?> row) => OrderFloorEntity(
            row['id'] as int?,
            row['orderId'] as String,
            row['userId'] as int,
            row['description'] as String,
            row['totalPrice'] as String,
            row['orderDate'] as String,
            row['status'] as String),
        arguments: [id]);
  }

  @override
  Future<void> insertOrder(OrderFloorEntity order) async {
    await _orderFloorEntityInsertionAdapter.insert(
        order, OnConflictStrategy.abort);
  }

  @override
  Future<void> updatetOrder(OrderFloorEntity order) async {
    await _orderFloorEntityUpdateAdapter.update(
        order, OnConflictStrategy.abort);
  }
}

class _$OrderItemDao extends OrderItemDao {
  _$OrderItemDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _orderItemFloorEntityInsertionAdapter = InsertionAdapter(
            database,
            'order_item',
            (OrderItemFloorEntity item) => <String, Object?>{
                  'id': item.id,
                  'orderId': item.orderId,
                  'productId': item.productId,
                  'productDescription': item.productDescription,
                  'productImageUrl': item.productImageUrl,
                  'quantity': item.quantity,
                  'price': item.price,
                  'totalPrice': item.totalPrice
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<OrderItemFloorEntity>
      _orderItemFloorEntityInsertionAdapter;

  @override
  Future<List<OrderItemFloorEntity>> getAllOrderItems() async {
    return _queryAdapter.queryList('SELECT * FROM order_item',
        mapper: (Map<String, Object?> row) => OrderItemFloorEntity(
            row['id'] as int?,
            row['orderId'] as String,
            row['productId'] as int,
            row['productDescription'] as String,
            row['productImageUrl'] as String,
            row['quantity'] as int,
            row['price'] as String,
            row['totalPrice'] as String));
  }

  @override
  Future<OrderItemFloorEntity?> getById(int id) async {
    return _queryAdapter.query('SELECT * FROM order_item WHERE id = ?1',
        mapper: (Map<String, Object?> row) => OrderItemFloorEntity(
            row['id'] as int?,
            row['orderId'] as String,
            row['productId'] as int,
            row['productDescription'] as String,
            row['productImageUrl'] as String,
            row['quantity'] as int,
            row['price'] as String,
            row['totalPrice'] as String),
        arguments: [id]);
  }

  @override
  Future<List<OrderItemFloorEntity>> getAllByOrderId(String id) async {
    return _queryAdapter.queryList(
        'SELECT * FROM order_item WHERE orderId = ?1',
        mapper: (Map<String, Object?> row) => OrderItemFloorEntity(
            row['id'] as int?,
            row['orderId'] as String,
            row['productId'] as int,
            row['productDescription'] as String,
            row['productImageUrl'] as String,
            row['quantity'] as int,
            row['price'] as String,
            row['totalPrice'] as String),
        arguments: [id]);
  }

  @override
  Future<void> insertOrderItem(OrderItemFloorEntity item) async {
    await _orderItemFloorEntityInsertionAdapter.insert(
        item, OnConflictStrategy.abort);
  }
}
