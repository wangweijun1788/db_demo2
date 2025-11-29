/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;
import '../../model/v1/address.dart' as _i2;

abstract class User4 implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  User4._({
    this.id,
    required this.customIdField,
    this.address,
  });

  factory User4({
    int? id,
    required int customIdField,
    _i2.Address? address,
  }) = _User4Impl;

  factory User4.fromJson(Map<String, dynamic> jsonSerialization) {
    return User4(
      id: jsonSerialization['id'] as int?,
      customIdField: jsonSerialization['customIdField'] as int,
      address: jsonSerialization['address'] == null
          ? null
          : _i2.Address.fromJson(
              (jsonSerialization['address'] as Map<String, dynamic>)),
    );
  }

  static final t = User4Table();

  static const db = User4Repository._();

  @override
  int? id;

  int customIdField;

  _i2.Address? address;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [User4]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  User4 copyWith({
    int? id,
    int? customIdField,
    _i2.Address? address,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'customIdField': customIdField,
      if (address != null) 'address': address?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'customIdField': customIdField,
      if (address != null) 'address': address?.toJsonForProtocol(),
    };
  }

  static User4Include include({_i2.AddressInclude? address}) {
    return User4Include._(address: address);
  }

  static User4IncludeList includeList({
    _i1.WhereExpressionBuilder<User4Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<User4Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<User4Table>? orderByList,
    User4Include? include,
  }) {
    return User4IncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(User4.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(User4.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _User4Impl extends User4 {
  _User4Impl({
    int? id,
    required int customIdField,
    _i2.Address? address,
  }) : super._(
          id: id,
          customIdField: customIdField,
          address: address,
        );

  /// Returns a shallow copy of this [User4]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  User4 copyWith({
    Object? id = _Undefined,
    int? customIdField,
    Object? address = _Undefined,
  }) {
    return User4(
      id: id is int? ? id : this.id,
      customIdField: customIdField ?? this.customIdField,
      address: address is _i2.Address? ? address : this.address?.copyWith(),
    );
  }
}

class User4Table extends _i1.Table<int?> {
  User4Table({super.tableRelation}) : super(tableName: 'user4') {
    customIdField = _i1.ColumnInt(
      'customIdField',
      this,
    );
  }

  late final _i1.ColumnInt customIdField;

  _i2.AddressTable? _address;

  _i2.AddressTable get address {
    if (_address != null) return _address!;
    _address = _i1.createRelationTable(
      relationFieldName: 'address',
      field: User4.t.customIdField,
      foreignField: _i2.Address.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.AddressTable(tableRelation: foreignTableRelation),
    );
    return _address!;
  }

  @override
  List<_i1.Column> get columns => [
        id,
        customIdField,
      ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'address') {
      return address;
    }
    return null;
  }
}

class User4Include extends _i1.IncludeObject {
  User4Include._({_i2.AddressInclude? address}) {
    _address = address;
  }

  _i2.AddressInclude? _address;

  @override
  Map<String, _i1.Include?> get includes => {'address': _address};

  @override
  _i1.Table<int?> get table => User4.t;
}

class User4IncludeList extends _i1.IncludeList {
  User4IncludeList._({
    _i1.WhereExpressionBuilder<User4Table>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(User4.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => User4.t;
}

class User4Repository {
  const User4Repository._();

  final attachRow = const User4AttachRowRepository._();

  /// Returns a list of [User4]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<User4>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<User4Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<User4Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<User4Table>? orderByList,
    _i1.Transaction? transaction,
    User4Include? include,
  }) async {
    return session.db.find<User4>(
      where: where?.call(User4.t),
      orderBy: orderBy?.call(User4.t),
      orderByList: orderByList?.call(User4.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [User4] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<User4?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<User4Table>? where,
    int? offset,
    _i1.OrderByBuilder<User4Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<User4Table>? orderByList,
    _i1.Transaction? transaction,
    User4Include? include,
  }) async {
    return session.db.findFirstRow<User4>(
      where: where?.call(User4.t),
      orderBy: orderBy?.call(User4.t),
      orderByList: orderByList?.call(User4.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [User4] by its [id] or null if no such row exists.
  Future<User4?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    User4Include? include,
  }) async {
    return session.db.findById<User4>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [User4]s in the list and returns the inserted rows.
  ///
  /// The returned [User4]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<User4>> insert(
    _i1.Session session,
    List<User4> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<User4>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [User4] and returns the inserted row.
  ///
  /// The returned [User4] will have its `id` field set.
  Future<User4> insertRow(
    _i1.Session session,
    User4 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<User4>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [User4]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<User4>> update(
    _i1.Session session,
    List<User4> rows, {
    _i1.ColumnSelections<User4Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<User4>(
      rows,
      columns: columns?.call(User4.t),
      transaction: transaction,
    );
  }

  /// Updates a single [User4]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<User4> updateRow(
    _i1.Session session,
    User4 row, {
    _i1.ColumnSelections<User4Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<User4>(
      row,
      columns: columns?.call(User4.t),
      transaction: transaction,
    );
  }

  /// Deletes all [User4]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<User4>> delete(
    _i1.Session session,
    List<User4> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<User4>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [User4].
  Future<User4> deleteRow(
    _i1.Session session,
    User4 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<User4>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<User4>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<User4Table> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<User4>(
      where: where(User4.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<User4Table>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<User4>(
      where: where?.call(User4.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class User4AttachRowRepository {
  const User4AttachRowRepository._();

  /// Creates a relation between the given [User4] and [Address]
  /// by setting the [User4]'s foreign key `customIdField` to refer to the [Address].
  Future<void> address(
    _i1.Session session,
    User4 user4,
    _i2.Address address, {
    _i1.Transaction? transaction,
  }) async {
    if (user4.id == null) {
      throw ArgumentError.notNull('user4.id');
    }
    if (address.id == null) {
      throw ArgumentError.notNull('address.id');
    }

    var $user4 = user4.copyWith(customIdField: address.id);
    await session.db.updateRow<User4>(
      $user4,
      columns: [User4.t.customIdField],
      transaction: transaction,
    );
  }
}
