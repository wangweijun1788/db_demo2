/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import '../../model/one2many/employee.dart' as _i2;

abstract class Company2 implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  List<_i2.Employee>? employees;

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
