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
import '../../model/one2many/employee.dart' as _i2;

abstract class Company2
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Company2._({
    this.id,
    required this.name,
    this.employees,
  });

  factory Company2({
    int? id,
    required String name,
    List<_i2.Employee>? employees,
  }) = _Company2Impl;

  factory Company2.fromJson(Map<String, dynamic> jsonSerialization) {
    return Company2(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      employees: (jsonSerialization['employees'] as List?)
          ?.map((e) => _i2.Employee.fromJson((e as Map<String, dynamic>)))
          .toList(),
    );
  }

  static final t = Company2Table();

  static const db = Company2Repository._();

  @override
  int? id;

  String name;

  List<_i2.Employee>? employees;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Company2]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Company2 copyWith({
    int? id,
    String? name,
    List<_i2.Employee>? employees,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      if (employees != null)
        'employees': employees?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'name': name,
      if (employees != null)
        'employees':
            employees?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  static Company2Include include({_i2.EmployeeIncludeList? employees}) {
    return Company2Include._(employees: employees);
  }

  static Company2IncludeList includeList({
    _i1.WhereExpressionBuilder<Company2Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<Company2Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<Company2Table>? orderByList,
    Company2Include? include,
  }) {
    return Company2IncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Company2.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Company2.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _Company2Impl extends Company2 {
  _Company2Impl({
    int? id,
    required String name,
    List<_i2.Employee>? employees,
  }) : super._(
          id: id,
          name: name,
          employees: employees,
        );

  /// Returns a shallow copy of this [Company2]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Company2 copyWith({
    Object? id = _Undefined,
    String? name,
    Object? employees = _Undefined,
  }) {
    return Company2(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      employees: employees is List<_i2.Employee>?
          ? employees
          : this.employees?.map((e0) => e0.copyWith()).toList(),
    );
  }
}

class Company2Table extends _i1.Table<int?> {
  Company2Table({super.tableRelation}) : super(tableName: 'company2') {
    name = _i1.ColumnString(
      'name',
      this,
    );
  }

  late final _i1.ColumnString name;

  _i2.EmployeeTable? ___employees;

  _i1.ManyRelation<_i2.EmployeeTable>? _employees;

  _i2.EmployeeTable get __employees {
    if (___employees != null) return ___employees!;
    ___employees = _i1.createRelationTable(
      relationFieldName: '__employees',
      field: Company2.t.id,
      foreignField: _i2.Employee.t.$_company2EmployeesCompany2Id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.EmployeeTable(tableRelation: foreignTableRelation),
    );
    return ___employees!;
  }

  _i1.ManyRelation<_i2.EmployeeTable> get employees {
    if (_employees != null) return _employees!;
    var relationTable = _i1.createRelationTable(
      relationFieldName: 'employees',
      field: Company2.t.id,
      foreignField: _i2.Employee.t.$_company2EmployeesCompany2Id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.EmployeeTable(tableRelation: foreignTableRelation),
    );
    _employees = _i1.ManyRelation<_i2.EmployeeTable>(
      tableWithRelations: relationTable,
      table: _i2.EmployeeTable(
          tableRelation: relationTable.tableRelation!.lastRelation),
    );
    return _employees!;
  }

  @override
  List<_i1.Column> get columns => [
        id,
        name,
      ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'employees') {
      return __employees;
    }
    return null;
  }
}

class Company2Include extends _i1.IncludeObject {
  Company2Include._({_i2.EmployeeIncludeList? employees}) {
    _employees = employees;
  }

  _i2.EmployeeIncludeList? _employees;

  @override
  Map<String, _i1.Include?> get includes => {'employees': _employees};

  @override
  _i1.Table<int?> get table => Company2.t;
}

class Company2IncludeList extends _i1.IncludeList {
  Company2IncludeList._({
    _i1.WhereExpressionBuilder<Company2Table>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Company2.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Company2.t;
}

class Company2Repository {
  const Company2Repository._();

  final attach = const Company2AttachRepository._();

  final attachRow = const Company2AttachRowRepository._();

  final detach = const Company2DetachRepository._();

  final detachRow = const Company2DetachRowRepository._();

  /// Returns a list of [Company2]s matching the given query parameters.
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
  Future<List<Company2>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<Company2Table>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<Company2Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<Company2Table>? orderByList,
    _i1.Transaction? transaction,
    Company2Include? include,
  }) async {
    return session.db.find<Company2>(
      where: where?.call(Company2.t),
      orderBy: orderBy?.call(Company2.t),
      orderByList: orderByList?.call(Company2.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [Company2] matching the given query parameters.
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
  Future<Company2?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<Company2Table>? where,
    int? offset,
    _i1.OrderByBuilder<Company2Table>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<Company2Table>? orderByList,
    _i1.Transaction? transaction,
    Company2Include? include,
  }) async {
    return session.db.findFirstRow<Company2>(
      where: where?.call(Company2.t),
      orderBy: orderBy?.call(Company2.t),
      orderByList: orderByList?.call(Company2.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [Company2] by its [id] or null if no such row exists.
  Future<Company2?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    Company2Include? include,
  }) async {
    return session.db.findById<Company2>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [Company2]s in the list and returns the inserted rows.
  ///
  /// The returned [Company2]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Company2>> insert(
    _i1.Session session,
    List<Company2> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Company2>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Company2] and returns the inserted row.
  ///
  /// The returned [Company2] will have its `id` field set.
  Future<Company2> insertRow(
    _i1.Session session,
    Company2 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Company2>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Company2]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Company2>> update(
    _i1.Session session,
    List<Company2> rows, {
    _i1.ColumnSelections<Company2Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Company2>(
      rows,
      columns: columns?.call(Company2.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Company2]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Company2> updateRow(
    _i1.Session session,
    Company2 row, {
    _i1.ColumnSelections<Company2Table>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Company2>(
      row,
      columns: columns?.call(Company2.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Company2]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Company2>> delete(
    _i1.Session session,
    List<Company2> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Company2>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Company2].
  Future<Company2> deleteRow(
    _i1.Session session,
    Company2 row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Company2>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Company2>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<Company2Table> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Company2>(
      where: where(Company2.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<Company2Table>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Company2>(
      where: where?.call(Company2.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class Company2AttachRepository {
  const Company2AttachRepository._();

  /// Creates a relation between this [Company2] and the given [Employee]s
  /// by setting each [Employee]'s foreign key `_company2EmployeesCompany2Id` to refer to this [Company2].
  Future<void> employees(
    _i1.Session session,
    Company2 company2,
    List<_i2.Employee> employee, {
    _i1.Transaction? transaction,
  }) async {
    if (employee.any((e) => e.id == null)) {
      throw ArgumentError.notNull('employee.id');
    }
    if (company2.id == null) {
      throw ArgumentError.notNull('company2.id');
    }

    var $employee = employee
        .map((e) => _i2.EmployeeImplicit(
              e,
              $_company2EmployeesCompany2Id: company2.id,
            ))
        .toList();
    await session.db.update<_i2.Employee>(
      $employee,
      columns: [_i2.Employee.t.$_company2EmployeesCompany2Id],
      transaction: transaction,
    );
  }
}

class Company2AttachRowRepository {
  const Company2AttachRowRepository._();

  /// Creates a relation between this [Company2] and the given [Employee]
  /// by setting the [Employee]'s foreign key `_company2EmployeesCompany2Id` to refer to this [Company2].
  Future<void> employees(
    _i1.Session session,
    Company2 company2,
    _i2.Employee employee, {
    _i1.Transaction? transaction,
  }) async {
    if (employee.id == null) {
      throw ArgumentError.notNull('employee.id');
    }
    if (company2.id == null) {
      throw ArgumentError.notNull('company2.id');
    }

    var $employee = _i2.EmployeeImplicit(
      employee,
      $_company2EmployeesCompany2Id: company2.id,
    );
    await session.db.updateRow<_i2.Employee>(
      $employee,
      columns: [_i2.Employee.t.$_company2EmployeesCompany2Id],
      transaction: transaction,
    );
  }
}

class Company2DetachRepository {
  const Company2DetachRepository._();

  /// Detaches the relation between this [Company2] and the given [Employee]
  /// by setting the [Employee]'s foreign key `_company2EmployeesCompany2Id` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> employees(
    _i1.Session session,
    List<_i2.Employee> employee, {
    _i1.Transaction? transaction,
  }) async {
    if (employee.any((e) => e.id == null)) {
      throw ArgumentError.notNull('employee.id');
    }

    var $employee = employee
        .map((e) => _i2.EmployeeImplicit(
              e,
              $_company2EmployeesCompany2Id: null,
            ))
        .toList();
    await session.db.update<_i2.Employee>(
      $employee,
      columns: [_i2.Employee.t.$_company2EmployeesCompany2Id],
      transaction: transaction,
    );
  }
}

class Company2DetachRowRepository {
  const Company2DetachRowRepository._();

  /// Detaches the relation between this [Company2] and the given [Employee]
  /// by setting the [Employee]'s foreign key `_company2EmployeesCompany2Id` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> employees(
    _i1.Session session,
    _i2.Employee employee, {
    _i1.Transaction? transaction,
  }) async {
    if (employee.id == null) {
      throw ArgumentError.notNull('employee.id');
    }

    var $employee = _i2.EmployeeImplicit(
      employee,
      $_company2EmployeesCompany2Id: null,
    );
    await session.db.updateRow<_i2.Employee>(
      $employee,
      columns: [_i2.Employee.t.$_company2EmployeesCompany2Id],
      transaction: transaction,
    );
  }
}
