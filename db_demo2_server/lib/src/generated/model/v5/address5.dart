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
import '../../model/v5/user5.dart' as _i2;

abstract class Address5
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Address5._({
    this.id,
    required this.street,
    this.user,
  });

  factory Address5({
    int? id,
    required String street,
    _i2.User5? user,
  }) = _Address5Impl;

  factory Address5.fromJson(Map<String, dynamic> jsonSerialization) {
    return Address5(
      id: jsonSerialization['id'] as int?,
      street: jsonSerialization['street'] as String,
      user: jsonSerialization['user'] == null
          ? null
          : _i2.User5.fromJson(
              (jsonSerialization['user'] as Map<String, dynamic>)),
    );
  }

  static final t = Address5Table();

  static const db = Address5Repository._();

  @override
  int? id;

  String street;

  _i2.User5? user;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Address5]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Address5 copyWith({
    int? id,
    String? street,
    _i2.User5? user,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'street': street,
      if (user != null) 'user': user?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'street': street,
      if (user != null) 'user': user?.toJsonForProtocol(),
    };
  }

  static Address5Include include({_i2.User5Include? user}) {
    return Address5Include._(user: user);
  }

  static Address5IncludeList includeList({
    _i1.WhereExpressionBuilder<Address5Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<Address5Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<Address5Table>? orderByList,
    Address5Include? include,
  }) {
    return Address5IncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Address5.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Address5.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _Address5Impl extends Address5 {
  _Address5Impl({
    int? id,
    required String street,
    _i2.User5? user,
  }) : super._(
          id: id,
          street: street,
          user: user,
        );

  /// Returns a shallow copy of this [Address5]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Address5 copyWith({
    Object? id = _Undefined,
    String? street,
    Object? user = _Undefined,
  }) {
    return Address5(
      id: id is int? ? id : this.id,
      street: street ?? this.street,
      user: user is _i2.User5? ? user : this.user?.copyWith(),
    );
  }
}

class Address5Table extends _i1.Table<int?> {
  Address5Table({super.tableRelation}) : super(tableName: 'address5') {
    street = _i1.ColumnString(
      'street',
      this,
    );
  }

  late final _i1.ColumnString street;

  _i2.User5Table? _user;

  _i2.User5Table get user {
    if (_user != null) return _user!;
    _user = _i1.createRelationTable(
      relationFieldName: 'user',
      field: Address5.t.id,
      foreignField: _i2.User5.t.addressId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.User5Table(tableRelation: foreignTableRelation),
    );
    return _user!;
  }

  @override
  List<_i1.Column> get columns => [
        id,
        street,
      ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'user') {
      return user;
    }
    return null;
  }
}

class Address5Include extends _i1.IncludeObject {
  Address5Include._({_i2.User5Include? user}) {
    _user = user;
  }

  _i2.User5Include? _user;

  @override
  Map<String, _i1.Include?> get includes => {'user': _user};

  @override
  _i1.Table<int?> get table => Address5.t;
}

class Address5IncludeList extends _i1.IncludeList {
  Address5IncludeList._({
    _i1.WhereExpressionBuilder<Address5Table>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Address5.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Address5.t;
}

class Address5Repository {
  const Address5Repository._();

  final attachRow = const Address5AttachRowRepository._();

  final detachRow = const Address5DetachRowRepository._();

  /// Returns a list of [Address5]s matching the given query parameters.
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
  Future<List<Address5>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<Address5Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<Address5Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<Address5Table>? orderByList,
    _i1.Transaction? transaction,
    Address5Include? include,
  }) async {
    return session.db.find<Address5>(
      where: where?.call(Address5.t),
      orderBy: orderBy?.call(Address5.t),
      orderByList: orderByList?.call(Address5.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [Address5] matching the given query parameters.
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
  Future<Address5?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<Address5Table>? where,
    int? offset,
    _i1.OrderByBuilder<Address5Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<Address5Table>? orderByList,
    _i1.Transaction? transaction,
    Address5Include? include,
  }) async {
    return session.db.findFirstRow<Address5>(
      where: where?.call(Address5.t),
      orderBy: orderBy?.call(Address5.t),
      orderByList: orderByList?.call(Address5.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [Address5] by its [id] or null if no such row exists.
  Future<Address5?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    Address5Include? include,
  }) async {
    return session.db.findById<Address5>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [Address5]s in the list and returns the inserted rows.
  ///
  /// The returned [Address5]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Address5>> insert(
    _i1.Session session,
    List<Address5> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Address5>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Address5] and returns the inserted row.
  ///
  /// The returned [Address5] will have its `id` field set.
  Future<Address5> insertRow(
    _i1.Session session,
    Address5 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Address5>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Address5]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Address5>> update(
    _i1.Session session,
    List<Address5> rows, {
    _i1.ColumnSelections<Address5Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Address5>(
      rows,
      columns: columns?.call(Address5.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Address5]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Address5> updateRow(
    _i1.Session session,
    Address5 row, {
    _i1.ColumnSelections<Address5Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Address5>(
      row,
      columns: columns?.call(Address5.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Address5]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Address5>> delete(
    _i1.Session session,
    List<Address5> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Address5>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Address5].
  Future<Address5> deleteRow(
    _i1.Session session,
    Address5 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Address5>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Address5>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<Address5Table> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Address5>(
      where: where(Address5.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<Address5Table>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Address5>(
      where: where?.call(Address5.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class Address5AttachRowRepository {
  const Address5AttachRowRepository._();

  /// Creates a relation between the given [Address5] and [User5]
  /// by setting the [Address5]'s foreign key `id` to refer to the [User5].
  Future<void> user(
    _i1.Session session,
    Address5 address5,
    _i2.User5 user, {
    _i1.Transaction? transaction,
  }) async {
    if (user.id == null) {
      throw ArgumentError.notNull('user.id');
    }
    if (address5.id == null) {
      throw ArgumentError.notNull('address5.id');
    }

    var $user = user.copyWith(addressId: address5.id);
    await session.db.updateRow<_i2.User5>(
      $user,
      columns: [_i2.User5.t.addressId],
      transaction: transaction,
    );
  }
}

class Address5DetachRowRepository {
  const Address5DetachRowRepository._();

  /// Detaches the relation between this [Address5] and the [User5] set in `user`
  /// by setting the [Address5]'s foreign key `id` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> user(
    _i1.Session session,
    Address5 address5, {
    _i1.Transaction? transaction,
  }) async {
    var $user = address5.user;

    if ($user == null) {
      throw ArgumentError.notNull('address5.user');
    }
    if ($user.id == null) {
      throw ArgumentError.notNull('address5.user.id');
    }
    if (address5.id == null) {
      throw ArgumentError.notNull('address5.id');
    }

    var $$user = $user.copyWith(addressId: null);
    await session.db.updateRow<_i2.User5>(
      $$user,
      columns: [_i2.User5.t.addressId],
      transaction: transaction,
    );
  }
}
