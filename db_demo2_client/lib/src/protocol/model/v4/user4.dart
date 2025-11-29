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
import '../../model/v1/address.dart' as _i2;

abstract class User4 implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int customIdField;

  _i2.Address? address;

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
