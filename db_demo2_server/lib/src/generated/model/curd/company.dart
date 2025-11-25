/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;

abstract class Company4
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Company4._({
    this.id,
    required this.name,
  });

  factory Company4({
    int? id,
    required String name,
  }) = _Company4Impl;

  factory Company4.fromJson(Map<String, dynamic> jsonSerialization) {
    return Company4(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
    );
  }

  static final t = Company4Table();

  static const db = Company4Repository._();

  @override
  int? id;

  String name;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Company4]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Company4 copyWith({
    int? id,
    String? name,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'name': name,
    };
  }

  static Company4Include include() {
    return Company4Include._();
  }

  static Company4IncludeList includeList({
    _i1.WhereExpressionBuilder<Company4Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<Company4Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<Company4Table>? orderByList,
    Company4Include? include,
  }) {
    return Company4IncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Company4.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Company4.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _Company4Impl extends Company4 {
  _Company4Impl({
    int? id,
    required String name,
  }) : super._(
          id: id,
          name: name,
        );

  /// Returns a shallow copy of this [Company4]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Company4 copyWith({
    Object? id = _Undefined,
    String? name,
  }) {
    return Company4(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
    );
  }
}

class Company4Table extends _i1.Table<int?> {
  Company4Table({super.tableRelation}) : super(tableName: 'company4') {
    name = _i1.ColumnString(
      'name',
      this,
    );
  }

  late final _i1.ColumnString name;

  @override
  List<_i1.Column> get columns => [
        id,
        name,
      ];
}

class Company4Include extends _i1.IncludeObject {
  Company4Include._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Company4.t;
}

class Company4IncludeList extends _i1.IncludeList {
  Company4IncludeList._({
    _i1.WhereExpressionBuilder<Company4Table>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Company4.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Company4.t;
}

class Company4Repository {
  const Company4Repository._();

  /// Returns a list of [Company4]s matching the given query parameters.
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
  Future<List<Company4>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<Company4Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<Company4Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<Company4Table>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Company4>(
      where: where?.call(Company4.t),
      orderBy: orderBy?.call(Company4.t),
      orderByList: orderByList?.call(Company4.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [Company4] matching the given query parameters.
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
  Future<Company4?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<Company4Table>? where,
    int? offset,
    _i1.OrderByBuilder<Company4Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<Company4Table>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Company4>(
      where: where?.call(Company4.t),
      orderBy: orderBy?.call(Company4.t),
      orderByList: orderByList?.call(Company4.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [Company4] by its [id] or null if no such row exists.
  Future<Company4?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Company4>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [Company4]s in the list and returns the inserted rows.
  ///
  /// The returned [Company4]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Company4>> insert(
    _i1.Session session,
    List<Company4> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Company4>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Company4] and returns the inserted row.
  ///
  /// The returned [Company4] will have its `id` field set.
  Future<Company4> insertRow(
    _i1.Session session,
    Company4 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Company4>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Company4]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Company4>> update(
    _i1.Session session,
    List<Company4> rows, {
    _i1.ColumnSelections<Company4Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Company4>(
      rows,
      columns: columns?.call(Company4.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Company4]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Company4> updateRow(
    _i1.Session session,
    Company4 row, {
    _i1.ColumnSelections<Company4Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Company4>(
      row,
      columns: columns?.call(Company4.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Company4]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Company4>> delete(
    _i1.Session session,
    List<Company4> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Company4>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Company4].
  Future<Company4> deleteRow(
    _i1.Session session,
    Company4 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Company4>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Company4>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<Company4Table> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Company4>(
      where: where(Company4.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<Company4Table>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Company4>(
      where: where?.call(Company4.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
