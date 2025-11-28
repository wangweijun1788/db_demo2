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

abstract class User3 implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  User3._({
    this.id,
    this.addressId,
    this.address,
  });

  factory User3({
    int? id,
    int? addressId,
    _i2.Address? address,
  }) = _User3Impl;

  factory User3.fromJson(Map<String, dynamic> jsonSerialization) {
    return User3(
      id: jsonSerialization['id'] as int?,
      addressId: jsonSerialization['addressId'] as int?,
      address: jsonSerialization['address'] == null
          ? null
          : _i2.Address.fromJson(
              (jsonSerialization['address'] as Map<String, dynamic>)),
    );
  }

  static final t = User3Table();

  static const db = User3Repository._();

  @override
  int? id;

  int? addressId;

  _i2.Address? address;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [User3]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  User3 copyWith({
    int? id,
    int? addressId,
    _i2.Address? address,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      if (addressId != null) 'addressId': addressId,
      if (address != null) 'address': address?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      if (addressId != null) 'addressId': addressId,
      if (address != null) 'address': address?.toJsonForProtocol(),
    };
  }

  static User3Include include({_i2.AddressInclude? address}) {
    return User3Include._(address: address);
  }

  static User3IncludeList includeList({
    _i1.WhereExpressionBuilder<User3Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<User3Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<User3Table>? orderByList,
    User3Include? include,
  }) {
    return User3IncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(User3.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(User3.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _User3Impl extends User3 {
  _User3Impl({
    int? id,
    int? addressId,
    _i2.Address? address,
  }) : super._(
          id: id,
          addressId: addressId,
          address: address,
        );

  /// Returns a shallow copy of this [User3]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  User3 copyWith({
    Object? id = _Undefined,
    Object? addressId = _Undefined,
    Object? address = _Undefined,
  }) {
    return User3(
      id: id is int? ? id : this.id,
      addressId: addressId is int? ? addressId : this.addressId,
      address: address is _i2.Address? ? address : this.address?.copyWith(),
    );
  }
}

class User3Table extends _i1.Table<int?> {
  User3Table({super.tableRelation}) : super(tableName: 'user3') {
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
      field: User3.t.addressId,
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

class User3Include extends _i1.IncludeObject {
  User3Include._({_i2.AddressInclude? address}) {
    _address = address;
  }

  _i2.AddressInclude? _address;

  @override
  Map<String, _i1.Include?> get includes => {'address': _address};

  @override
  _i1.Table<int?> get table => User3.t;
}

class User3IncludeList extends _i1.IncludeList {
  User3IncludeList._({
    _i1.WhereExpressionBuilder<User3Table>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(User3.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => User3.t;
}

class User3Repository {
  const User3Repository._();

  final attachRow = const User3AttachRowRepository._();

  final detachRow = const User3DetachRowRepository._();

  /// Returns a list of [User3]s matching the given query parameters.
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
  Future<List<User3>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<User3Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<User3Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<User3Table>? orderByList,
    _i1.Transaction? transaction,
    User3Include? include,
  }) async {
    return session.db.find<User3>(
      where: where?.call(User3.t),
      orderBy: orderBy?.call(User3.t),
      orderByList: orderByList?.call(User3.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [User3] matching the given query parameters.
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
  Future<User3?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<User3Table>? where,
    int? offset,
    _i1.OrderByBuilder<User3Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<User3Table>? orderByList,
    _i1.Transaction? transaction,
    User3Include? include,
  }) async {
    return session.db.findFirstRow<User3>(
      where: where?.call(User3.t),
      orderBy: orderBy?.call(User3.t),
      orderByList: orderByList?.call(User3.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [User3] by its [id] or null if no such row exists.
  Future<User3?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    User3Include? include,
  }) async {
    return session.db.findById<User3>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [User3]s in the list and returns the inserted rows.
  ///
  /// The returned [User3]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<User3>> insert(
    _i1.Session session,
    List<User3> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<User3>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [User3] and returns the inserted row.
  ///
  /// The returned [User3] will have its `id` field set.
  Future<User3> insertRow(
    _i1.Session session,
    User3 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<User3>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [User3]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<User3>> update(
    _i1.Session session,
    List<User3> rows, {
    _i1.ColumnSelections<User3Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<User3>(
      rows,
      columns: columns?.call(User3.t),
      transaction: transaction,
    );
  }

  /// Updates a single [User3]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<User3> updateRow(
    _i1.Session session,
    User3 row, {
    _i1.ColumnSelections<User3Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<User3>(
      row,
      columns: columns?.call(User3.t),
      transaction: transaction,
    );
  }

  /// Deletes all [User3]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<User3>> delete(
    _i1.Session session,
    List<User3> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<User3>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [User3].
  Future<User3> deleteRow(
    _i1.Session session,
    User3 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<User3>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<User3>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<User3Table> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<User3>(
      where: where(User3.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<User3Table>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<User3>(
      where: where?.call(User3.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class User3AttachRowRepository {
  const User3AttachRowRepository._();

  /// Creates a relation between the given [User3] and [Address]
  /// by setting the [User3]'s foreign key `addressId` to refer to the [Address].
  Future<void> address(
    _i1.Session session,
    User3 user3,
    _i2.Address address, {
    _i1.Transaction? transaction,
  }) async {
    if (user3.id == null) {
      throw ArgumentError.notNull('user3.id');
    }
    if (address.id == null) {
      throw ArgumentError.notNull('address.id');
    }

    var $user3 = user3.copyWith(addressId: address.id);
    await session.db.updateRow<User3>(
      $user3,
      columns: [User3.t.addressId],
      transaction: transaction,
    );
  }
}

class User3DetachRowRepository {
  const User3DetachRowRepository._();

  /// Detaches the relation between this [User3] and the [Address] set in `address`
  /// by setting the [User3]'s foreign key `addressId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> address(
    _i1.Session session,
    User3 user3, {
    _i1.Transaction? transaction,
  }) async {
    if (user3.id == null) {
      throw ArgumentError.notNull('user3.id');
    }

    var $user3 = user3.copyWith(addressId: null);
    await session.db.updateRow<User3>(
      $user3,
      columns: [User3.t.addressId],
      transaction: transaction,
    );
  }
}
