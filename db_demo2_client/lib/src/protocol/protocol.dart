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
import 'greeting.dart' as _i2;
import 'model/one2many/company2.dart' as _i3;
import 'model/one2many/employee.dart' as _i4;
import 'model/one2many_v2/company3.dart' as _i5;
import 'model/one2many_v2/employee3.dart' as _i6;
import 'model/v1/address.dart' as _i7;
import 'model/v1/company.dart' as _i8;
import 'model/v1/user.dart' as _i9;
import 'model/v2/user2.dart' as _i10;
import 'package:db_demo2_client/src/protocol/model/v1/address.dart' as _i11;
export 'greeting.dart';
export 'model/one2many/company2.dart';
export 'model/one2many/employee.dart';
export 'model/one2many_v2/company3.dart';
export 'model/one2many_v2/employee3.dart';
export 'model/v1/address.dart';
export 'model/v1/company.dart';
export 'model/v1/user.dart';
export 'model/v2/user2.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    if (t == _i2.Greeting) {
      return _i2.Greeting.fromJson(data) as T;
    }
    if (t == _i3.Company2) {
      return _i3.Company2.fromJson(data) as T;
    }
    if (t == _i4.Employee) {
      return _i4.Employee.fromJson(data) as T;
    }
    if (t == _i5.Company3) {
      return _i5.Company3.fromJson(data) as T;
    }
    if (t == _i6.Employee3) {
      return _i6.Employee3.fromJson(data) as T;
    }
    if (t == _i7.Address) {
      return _i7.Address.fromJson(data) as T;
    }
    if (t == _i8.Company) {
      return _i8.Company.fromJson(data) as T;
    }
    if (t == _i9.User) {
      return _i9.User.fromJson(data) as T;
    }
    if (t == _i10.User2) {
      return _i10.User2.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Greeting?>()) {
      return (data != null ? _i2.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.Company2?>()) {
      return (data != null ? _i3.Company2.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.Employee?>()) {
      return (data != null ? _i4.Employee.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.Company3?>()) {
      return (data != null ? _i5.Company3.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.Employee3?>()) {
      return (data != null ? _i6.Employee3.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.Address?>()) {
      return (data != null ? _i7.Address.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.Company?>()) {
      return (data != null ? _i8.Company.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.User?>()) {
      return (data != null ? _i9.User.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.User2?>()) {
      return (data != null ? _i10.User2.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<List<_i4.Employee>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<_i4.Employee>(e)).toList()
          : null) as T;
    }
    if (t == List<_i11.Address>) {
      return (data as List).map((e) => deserialize<_i11.Address>(e)).toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;
    if (data is _i2.Greeting) {
      return 'Greeting';
    }
    if (data is _i3.Company2) {
      return 'Company2';
    }
    if (data is _i4.Employee) {
      return 'Employee';
    }
    if (data is _i5.Company3) {
      return 'Company3';
    }
    if (data is _i6.Employee3) {
      return 'Employee3';
    }
    if (data is _i7.Address) {
      return 'Address';
    }
    if (data is _i8.Company) {
      return 'Company';
    }
    if (data is _i9.User) {
      return 'User';
    }
    if (data is _i10.User2) {
      return 'User2';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i2.Greeting>(data['data']);
    }
    if (dataClassName == 'Company2') {
      return deserialize<_i3.Company2>(data['data']);
    }
    if (dataClassName == 'Employee') {
      return deserialize<_i4.Employee>(data['data']);
    }
    if (dataClassName == 'Company3') {
      return deserialize<_i5.Company3>(data['data']);
    }
    if (dataClassName == 'Employee3') {
      return deserialize<_i6.Employee3>(data['data']);
    }
    if (dataClassName == 'Address') {
      return deserialize<_i7.Address>(data['data']);
    }
    if (dataClassName == 'Company') {
      return deserialize<_i8.Company>(data['data']);
    }
    if (dataClassName == 'User') {
      return deserialize<_i9.User>(data['data']);
    }
    if (dataClassName == 'User2') {
      return deserialize<_i10.User2>(data['data']);
    }
    return super.deserializeByClassName(data);
  }
}
