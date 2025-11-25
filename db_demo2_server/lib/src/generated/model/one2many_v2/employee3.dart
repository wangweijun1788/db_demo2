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
import '../../model/one2many_v2/company3.dart' as _i2;

abstract class Employee3
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Employee3._({
    this.id,
    required this.name,
    required this.companyId,
    this.company,
  });

  factory Employee3({
    int? id,
    required String name,
    required int companyId,
    _i2.Company3? company,
  }) = _Employee3Impl;

  factory Employee3.fromJson(Map<String, dynamic> jsonSerialization) {
    return Employee3(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      companyId: jsonSerialization['companyId'] as int,
      company: jsonSerialization['company'] == null
          ? null
          : _i2.Company3.fromJson(
              (jsonSerialization['company'] as Map<String, dynamic>)),
    );
  }

  static final t = Employee3Table();

  static const db = Employee3Repository._();

  @override
  int? id;

  String name;

  int companyId;

  _i2.Company3? company;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Employee3]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Employee3 copyWith({
    int? id,
    String? name,
    int? companyId,
    _i2.Company3? company,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'companyId': companyId,
      if (company != null) 'company': company?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'companyId': companyId,
      if (company != null) 'company': company?.toJsonForProtocol(),
    };
  }

  static Employee3Include include({_i2.Company3Include? company}) {
    return Employee3Include._(company: company);
  }

  static Employee3IncludeList includeList({
    _i1.WhereExpressionBuilder<Employee3Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<Employee3Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<Employee3Table>? orderByList,
    Employee3Include? include,
  }) {
    return Employee3IncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Employee3.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Employee3.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _Employee3Impl extends Employee3 {
  _Employee3Impl({
    int? id,
    required String name,
    required int companyId,
    _i2.Company3? company,
  }) : super._(
          id: id,
          name: name,
          companyId: companyId,
          company: company,
        );

  /// Returns a shallow copy of this [Employee3]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Employee3 copyWith({
    Object? id = _Undefined,
    String? name,
    int? companyId,
    Object? company = _Undefined,
  }) {
    return Employee3(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      companyId: companyId ?? this.companyId,
      company: company is _i2.Company3? ? company : this.company?.copyWith(),
    );
  }
}

class Employee3Table extends _i1.Table<int?> {
  Employee3Table({super.tableRelation}) : super(tableName: 'employee3') {
    name = _i1.ColumnString(
      'name',
      this,
    );
    companyId = _i1.ColumnInt(
      'companyId',
      this,
    );
  }

  late final _i1.ColumnString name;

  late final _i1.ColumnInt companyId;

  _i2.Company3Table? _company;

  _i2.Company3Table get company {
    if (_company != null) return _company!;
    _company = _i1.createRelationTable(
      relationFieldName: 'company',
      field: Employee3.t.companyId,
      foreignField: _i2.Company3.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.Company3Table(tableRelation: foreignTableRelation),
    );
    return _company!;
  }

  @override
  List<_i1.Column> get columns => [
        id,
        name,
        companyId,
      ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'company') {
      return company;
    }
    return null;
  }
}

class Employee3Include extends _i1.IncludeObject {
  Employee3Include._({_i2.Company3Include? company}) {
    _company = company;
  }

  _i2.Company3Include? _company;

  @override
  Map<String, _i1.Include?> get includes => {'company': _company};

  @override
  _i1.Table<int?> get table => Employee3.t;
}

class Employee3IncludeList extends _i1.IncludeList {
  Employee3IncludeList._({
    _i1.WhereExpressionBuilder<Employee3Table>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Employee3.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Employee3.t;
}

class Employee3Repository {
  const Employee3Repository._();

  final attachRow = const Employee3AttachRowRepository._();

  /// Returns a list of [Employee3]s matching the given query parameters.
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
  Future<List<Employee3>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<Employee3Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<Employee3Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<Employee3Table>? orderByList,
    _i1.Transaction? transaction,
    Employee3Include? include,
  }) async {
    return session.db.find<Employee3>(
      where: where?.call(Employee3.t),
      orderBy: orderBy?.call(Employee3.t),
      orderByList: orderByList?.call(Employee3.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [Employee3] matching the given query parameters.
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
  Future<Employee3?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<Employee3Table>? where,
    int? offset,
    _i1.OrderByBuilder<Employee3Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<Employee3Table>? orderByList,
    _i1.Transaction? transaction,
    Employee3Include? include,
  }) async {
    return session.db.findFirstRow<Employee3>(
      where: where?.call(Employee3.t),
      orderBy: orderBy?.call(Employee3.t),
      orderByList: orderByList?.call(Employee3.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [Employee3] by its [id] or null if no such row exists.
  Future<Employee3?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    Employee3Include? include,
  }) async {
    return session.db.findById<Employee3>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [Employee3]s in the list and returns the inserted rows.
  ///
  /// The returned [Employee3]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Employee3>> insert(
    _i1.Session session,
    List<Employee3> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Employee3>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Employee3] and returns the inserted row.
  ///
  /// The returned [Employee3] will have its `id` field set.
  Future<Employee3> insertRow(
    _i1.Session session,
    Employee3 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Employee3>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Employee3]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Employee3>> update(
    _i1.Session session,
    List<Employee3> rows, {
    _i1.ColumnSelections<Employee3Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Employee3>(
      rows,
      columns: columns?.call(Employee3.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Employee3]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Employee3> updateRow(
    _i1.Session session,
    Employee3 row, {
    _i1.ColumnSelections<Employee3Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Employee3>(
      row,
      columns: columns?.call(Employee3.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Employee3]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Employee3>> delete(
    _i1.Session session,
    List<Employee3> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Employee3>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Employee3].
  Future<Employee3> deleteRow(
    _i1.Session session,
    Employee3 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Employee3>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Employee3>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<Employee3Table> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Employee3>(
      where: where(Employee3.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<Employee3Table>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Employee3>(
      where: where?.call(Employee3.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class Employee3AttachRowRepository {
  const Employee3AttachRowRepository._();

  /// Creates a relation between the given [Employee3] and [Company3]
  /// by setting the [Employee3]'s foreign key `companyId` to refer to the [Company3].
  Future<void> company(
    _i1.Session session,
    Employee3 employee3,
    _i2.Company3 company, {
    _i1.Transaction? transaction,
  }) async {
    if (employee3.id == null) {
      throw ArgumentError.notNull('employee3.id');
    }
    if (company.id == null) {
      throw ArgumentError.notNull('company.id');
    }

    var $employee3 = employee3.copyWith(companyId: company.id);
    await session.db.updateRow<Employee3>(
      $employee3,
      columns: [Employee3.t.companyId],
      transaction: transaction,
    );
  }
}
