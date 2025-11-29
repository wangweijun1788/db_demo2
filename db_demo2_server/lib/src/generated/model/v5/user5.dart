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
import '../../model/v5/address5.dart' as _i2;

abstract class User5 implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  User5._({
    this.id,
    required this.addressId,
    this.address,
  });

  factory User5({
    int? id,
    required int addressId,
    _i2.Address5? address,
  }) = _User5Impl;

  factory User5.fromJson(Map<String, dynamic> jsonSerialization) {
    return User5(
      id: jsonSerialization['id'] as int?,
      addressId: jsonSerialization['addressId'] as int,
      address: jsonSerialization['address'] == null
          ? null
          : _i2.Address5.fromJson(
              (jsonSerialization['address'] as Map<String, dynamic>)),
    );
  }

  static final t = User5Table();

  static const db = User5Repository._();

  @override
  int? id;

  int addressId;

  _i2.Address5? address;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [User5]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  User5 copyWith({
    int? id,
    int? addressId,
    _i2.Address5? address,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'addressId': addressId,
      if (address != null) 'address': address?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'addressId': addressId,
      if (address != null) 'address': address?.toJsonForProtocol(),
    };
  }

  static User5Include include({_i2.Address5Include? address}) {
    return User5Include._(address: address);
  }

  static User5IncludeList includeList({
    _i1.WhereExpressionBuilder<User5Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<User5Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<User5Table>? orderByList,
    User5Include? include,
  }) {
    return User5IncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(User5.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(User5.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _User5Impl extends User5 {
  _User5Impl({
    int? id,
    required int addressId,
    _i2.Address5? address,
  }) : super._(
          id: id,
          addressId: addressId,
          address: address,
        );

  /// Returns a shallow copy of this [User5]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  User5 copyWith({
    Object? id = _Undefined,
    int? addressId,
    Object? address = _Undefined,
  }) {
    return User5(
      id: id is int? ? id : this.id,
      addressId: addressId ?? this.addressId,
      address: address is _i2.Address5? ? address : this.address?.copyWith(),
    );
  }
}

class User5Table extends _i1.Table<int?> {
  User5Table({super.tableRelation}) : super(tableName: 'user5') {
    addressId = _i1.ColumnInt(
      'addressId',
      this,
    );
  }

  late final _i1.ColumnInt addressId;

  _i2.Address5Table? _address;

  _i2.Address5Table get address {
    if (_address != null) return _address!;
    _address = _i1.createRelationTable(
      relationFieldName: 'address',
      field: User5.t.addressId,
      foreignField: _i2.Address5.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.Address5Table(tableRelation: foreignTableRelation),
    );
    return _address!;
  }

  @override
  List<_i1.Column> get columns => [
        id,
        addressId,
      ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'address') {
      return address;
    }
    return null;
  }
}

class User5Include extends _i1.IncludeObject {
  User5Include._({_i2.Address5Include? address}) {
    _address = address;
  }

  _i2.Address5Include? _address;

  @override
  Map<String, _i1.Include?> get includes => {'address': _address};

  @override
  _i1.Table<int?> get table => User5.t;
}

class User5IncludeList extends _i1.IncludeList {
  User5IncludeList._({
    _i1.WhereExpressionBuilder<User5Table>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(User5.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => User5.t;
}

class User5Repository {
  const User5Repository._();

  final attachRow = const User5AttachRowRepository._();

  /// Returns a list of [User5]s matching the given query parameters.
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
  Future<List<User5>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<User5Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<User5Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<User5Table>? orderByList,
    _i1.Transaction? transaction,
    User5Include? include,
  }) async {
    return session.db.find<User5>(
      where: where?.call(User5.t),
      orderBy: orderBy?.call(User5.t),
      orderByList: orderByList?.call(User5.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [User5] matching the given query parameters.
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
  Future<User5?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<User5Table>? where,
    int? offset,
    _i1.OrderByBuilder<User5Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<User5Table>? orderByList,
    _i1.Transaction? transaction,
    User5Include? include,
  }) async {
    return session.db.findFirstRow<User5>(
      where: where?.call(User5.t),
      orderBy: orderBy?.call(User5.t),
      orderByList: orderByList?.call(User5.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [User5] by its [id] or null if no such row exists.
  Future<User5?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    User5Include? include,
  }) async {
    return session.db.findById<User5>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [User5]s in the list and returns the inserted rows.
  ///
  /// The returned [User5]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<User5>> insert(
    _i1.Session session,
    List<User5> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<User5>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [User5] and returns the inserted row.
  ///
  /// The returned [User5] will have its `id` field set.
  Future<User5> insertRow(
    _i1.Session session,
    User5 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<User5>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [User5]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<User5>> update(
    _i1.Session session,
    List<User5> rows, {
    _i1.ColumnSelections<User5Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<User5>(
      rows,
      columns: columns?.call(User5.t),
      transaction: transaction,
    );
  }

  /// Updates a single [User5]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<User5> updateRow(
    _i1.Session session,
    User5 row, {
    _i1.ColumnSelections<User5Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<User5>(
      row,
      columns: columns?.call(User5.t),
      transaction: transaction,
    );
  }

  /// Deletes all [User5]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<User5>> delete(
    _i1.Session session,
    List<User5> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<User5>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [User5].
  Future<User5> deleteRow(
    _i1.Session session,
    User5 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<User5>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<User5>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<User5Table> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<User5>(
      where: where(User5.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<User5Table>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<User5>(
      where: where?.call(User5.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class User5AttachRowRepository {
  const User5AttachRowRepository._();

  /// Creates a relation between the given [User5] and [Address5]
  /// by setting the [User5]'s foreign key `addressId` to refer to the [Address5].
  Future<void> address(
    _i1.Session session,
    User5 user5,
    _i2.Address5 address, {
    _i1.Transaction? transaction,
  }) async {
    if (user5.id == null) {
      throw ArgumentError.notNull('user5.id');
    }
    if (address.id == null) {
      throw ArgumentError.notNull('address.id');
    }

    var $user5 = user5.copyWith(addressId: address.id);
    await session.db.updateRow<User5>(
      $user5,
      columns: [User5.t.addressId],
      transaction: transaction,
    );
  }
}
