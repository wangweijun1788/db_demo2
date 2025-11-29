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
import '../../model/v5/user5.dart' as _i2;

abstract class Address5 implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String street;

  _i2.User5? user;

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
