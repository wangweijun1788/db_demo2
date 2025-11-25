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
import '../../model/one2many_v2/company3.dart' as _i2;

abstract class Employee3 implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  int companyId;

  _i2.Company3? company;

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
