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

abstract class User2 implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  User2._({
    this.id,
    required this.addressId,
    this.address,
  });

  factory User2({
    int? id,
    required int addressId,
    _i2.Address? address,
  }) = _User2Impl;

  factory User2.fromJson(Map<String, dynamic> jsonSerialization) {
    return User2(
      id: jsonSerialization['id'] as int?,
      addressId: jsonSerialization['addressId'] as int,
      address: jsonSerialization['address'] == null
          ? null
          : _i2.Address.fromJson(
              (jsonSerialization['address'] as Map<String, dynamic>)),
    );
  }

  static final t = User2Table();

  static const db = User2Repository._();

  @override
  int? id;

  int addressId;

  _i2.Address? address;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [User2]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  User2 copyWith({
    int? id,
    int? addressId,
    _i2.Address? address,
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

  static User2Include include({_i2.AddressInclude? address}) {
    return User2Include._(address: address);
  }

  static User2IncludeList includeList({
    _i1.WhereExpressionBuilder<User2Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<User2Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<User2Table>? orderByList,
    User2Include? include,
  }) {
    return User2IncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(User2.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(User2.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _User2Impl extends User2 {
  _User2Impl({
    int? id,
    required int addressId,
    _i2.Address? address,
  }) : super._(
          id: id,
          addressId: addressId,
          address: address,
        );

  /// Returns a shallow copy of this [User2]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  User2 copyWith({
    Object? id = _Undefined,
    int? addressId,
    Object? address = _Undefined,
  }) {
    return User2(
      id: id is int? ? id : this.id,
      addressId: addressId ?? this.addressId,
      address: address is _i2.Address? ? address : this.address?.copyWith(),
    );
  }
}

class User2Table extends _i1.Table<int?> {
  User2Table({super.tableRelation}) : super(tableName: 'user2') {
    addressId = _i1.ColumnInt(
      'addressId',
      this,
    );
  }

  late final _i1.ColumnInt addressId;

  _i2.AddressTable? _address;

  _i2.AddressTable get address {
    if (_address != null) return _address!;
    _address = _i1.createRelationTable(
      relationFieldName: 'address',
      field: User2.t.addressId,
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

class User2Include extends _i1.IncludeObject {
  User2Include._({_i2.AddressInclude? address}) {
    _address = address;
  }

  _i2.AddressInclude? _address;

  @override
  Map<String, _i1.Include?> get includes => {'address': _address};

  @override
  _i1.Table<int?> get table => User2.t;
}

class User2IncludeList extends _i1.IncludeList {
  User2IncludeList._({
    _i1.WhereExpressionBuilder<User2Table>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(User2.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => User2.t;
}

class User2Repository {
  const User2Repository._();

  final attachRow = const User2AttachRowRepository._();

  /// Returns a list of [User2]s matching the given query parameters.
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
  Future<List<User2>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<User2Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<User2Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<User2Table>? orderByList,
    _i1.Transaction? transaction,
    User2Include? include,
  }) async {
    return session.db.find<User2>(
      where: where?.call(User2.t),
      orderBy: orderBy?.call(User2.t),
      orderByList: orderByList?.call(User2.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [User2] matching the given query parameters.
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
  Future<User2?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<User2Table>? where,
    int? offset,
    _i1.OrderByBuilder<User2Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<User2Table>? orderByList,
    _i1.Transaction? transaction,
    User2Include? include,
  }) async {
    return session.db.findFirstRow<User2>(
      where: where?.call(User2.t),
      orderBy: orderBy?.call(User2.t),
      orderByList: orderByList?.call(User2.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [User2] by its [id] or null if no such row exists.
  Future<User2?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    User2Include? include,
  }) async {
    return session.db.findById<User2>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [User2]s in the list and returns the inserted rows.
  ///
  /// The returned [User2]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<User2>> insert(
    _i1.Session session,
    List<User2> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<User2>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [User2] and returns the inserted row.
  ///
  /// The returned [User2] will have its `id` field set.
  Future<User2> insertRow(
    _i1.Session session,
    User2 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<User2>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [User2]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<User2>> update(
    _i1.Session session,
    List<User2> rows, {
    _i1.ColumnSelections<User2Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<User2>(
      rows,
      columns: columns?.call(User2.t),
      transaction: transaction,
    );
  }

  /// Updates a single [User2]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<User2> updateRow(
    _i1.Session session,
    User2 row, {
    _i1.ColumnSelections<User2Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<User2>(
      row,
      columns: columns?.call(User2.t),
      transaction: transaction,
    );
  }

  /// Deletes all [User2]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<User2>> delete(
    _i1.Session session,
    List<User2> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<User2>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [User2].
  Future<User2> deleteRow(
    _i1.Session session,
    User2 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<User2>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<User2>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<User2Table> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<User2>(
      where: where(User2.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<User2Table>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<User2>(
      where: where?.call(User2.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class User2AttachRowRepository {
  const User2AttachRowRepository._();

  /// Creates a relation between the given [User2] and [Address]
  /// by setting the [User2]'s foreign key `addressId` to refer to the [Address].
  Future<void> address(
    _i1.Session session,
    User2 user2,
    _i2.Address address, {
    _i1.Transaction? transaction,
  }) async {
    if (user2.id == null) {
      throw ArgumentError.notNull('user2.id');
    }
    if (address.id == null) {
      throw ArgumentError.notNull('address.id');
    }

    var $user2 = user2.copyWith(addressId: address.id);
    await session.db.updateRow<User2>(
      $user2,
      columns: [User2.t.addressId],
      transaction: transaction,
    );
  }
}
