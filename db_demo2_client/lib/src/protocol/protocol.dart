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
import 'model/curd/company.dart' as _i3;
import 'model/many2many/course.dart' as _i4;
import 'model/many2many/enrollment.dart' as _i5;
import 'model/many2many/student.dart' as _i6;
import 'model/one2many/company2.dart' as _i7;
import 'model/one2many/employee.dart' as _i8;
import 'model/one2many_v2/company3.dart' as _i9;
import 'model/one2many_v2/employee3.dart' as _i10;
import 'model/self_relation/many2many/blocking.dart' as _i11;
import 'model/self_relation/many2many/member.dart' as _i12;
import 'model/self_relation/one2many/cat.dart' as _i13;
import 'model/self_relation/one2one/post.dart' as _i14;
import 'model/v1/address.dart' as _i15;
import 'model/v1/company.dart' as _i16;
import 'model/v1/user.dart' as _i17;
import 'model/v2/user2.dart' as _i18;
import 'model/v3/user3.dart' as _i19;
import 'model/v4/user4.dart' as _i20;
import 'model/v5/address5.dart' as _i21;
import 'model/v5/user5.dart' as _i22;
import 'package:db_demo2_client/src/protocol/model/one2many_v2/company3.dart'
    as _i23;
import 'package:db_demo2_client/src/protocol/model/one2many_v2/employee3.dart'
    as _i24;
import 'package:db_demo2_client/src/protocol/model/curd/company.dart' as _i25;
import 'package:db_demo2_client/src/protocol/model/v2/user2.dart' as _i26;
import 'package:db_demo2_client/src/protocol/model/many2many/course.dart'
    as _i27;
import 'package:db_demo2_client/src/protocol/model/many2many/enrollment.dart'
    as _i28;
import 'package:db_demo2_client/src/protocol/model/many2many/student.dart'
    as _i29;
import 'package:db_demo2_client/src/protocol/model/one2many/company2.dart'
    as _i30;
import 'package:db_demo2_client/src/protocol/model/one2many/employee.dart'
    as _i31;
import 'package:db_demo2_client/src/protocol/model/self_relation/one2one/post.dart'
    as _i32;
import 'package:db_demo2_client/src/protocol/model/v1/address.dart' as _i33;
export 'greeting.dart';
export 'model/curd/company.dart';
export 'model/many2many/course.dart';
export 'model/many2many/enrollment.dart';
export 'model/many2many/student.dart';
export 'model/one2many/company2.dart';
export 'model/one2many/employee.dart';
export 'model/one2many_v2/company3.dart';
export 'model/one2many_v2/employee3.dart';
export 'model/self_relation/many2many/blocking.dart';
export 'model/self_relation/many2many/member.dart';
export 'model/self_relation/one2many/cat.dart';
export 'model/self_relation/one2one/post.dart';
export 'model/v1/address.dart';
export 'model/v1/company.dart';
export 'model/v1/user.dart';
export 'model/v2/user2.dart';
export 'model/v3/user3.dart';
export 'model/v4/user4.dart';
export 'model/v5/address5.dart';
export 'model/v5/user5.dart';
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
    if (t == _i3.Company4) {
      return _i3.Company4.fromJson(data) as T;
    }
    if (t == _i4.Course) {
      return _i4.Course.fromJson(data) as T;
    }
    if (t == _i5.Enrollment) {
      return _i5.Enrollment.fromJson(data) as T;
    }
    if (t == _i6.Student) {
      return _i6.Student.fromJson(data) as T;
    }
    if (t == _i7.Company2) {
      return _i7.Company2.fromJson(data) as T;
    }
    if (t == _i8.Employee) {
      return _i8.Employee.fromJson(data) as T;
    }
    if (t == _i9.Company3) {
      return _i9.Company3.fromJson(data) as T;
    }
    if (t == _i10.Employee3) {
      return _i10.Employee3.fromJson(data) as T;
    }
    if (t == _i11.Blocking) {
      return _i11.Blocking.fromJson(data) as T;
    }
    if (t == _i12.Member) {
      return _i12.Member.fromJson(data) as T;
    }
    if (t == _i13.Cat) {
      return _i13.Cat.fromJson(data) as T;
    }
    if (t == _i14.Post) {
      return _i14.Post.fromJson(data) as T;
    }
    if (t == _i15.Address) {
      return _i15.Address.fromJson(data) as T;
    }
    if (t == _i16.Company) {
      return _i16.Company.fromJson(data) as T;
    }
    if (t == _i17.User) {
      return _i17.User.fromJson(data) as T;
    }
    if (t == _i18.User2) {
      return _i18.User2.fromJson(data) as T;
    }
    if (t == _i19.User3) {
      return _i19.User3.fromJson(data) as T;
    }
    if (t == _i20.User4) {
      return _i20.User4.fromJson(data) as T;
    }
    if (t == _i21.Address5) {
      return _i21.Address5.fromJson(data) as T;
    }
    if (t == _i22.User5) {
      return _i22.User5.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Greeting?>()) {
      return (data != null ? _i2.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.Company4?>()) {
      return (data != null ? _i3.Company4.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.Course?>()) {
      return (data != null ? _i4.Course.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.Enrollment?>()) {
      return (data != null ? _i5.Enrollment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.Student?>()) {
      return (data != null ? _i6.Student.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.Company2?>()) {
      return (data != null ? _i7.Company2.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.Employee?>()) {
      return (data != null ? _i8.Employee.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.Company3?>()) {
      return (data != null ? _i9.Company3.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.Employee3?>()) {
      return (data != null ? _i10.Employee3.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.Blocking?>()) {
      return (data != null ? _i11.Blocking.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.Member?>()) {
      return (data != null ? _i12.Member.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.Cat?>()) {
      return (data != null ? _i13.Cat.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.Post?>()) {
      return (data != null ? _i14.Post.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.Address?>()) {
      return (data != null ? _i15.Address.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.Company?>()) {
      return (data != null ? _i16.Company.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.User?>()) {
      return (data != null ? _i17.User.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.User2?>()) {
      return (data != null ? _i18.User2.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.User3?>()) {
      return (data != null ? _i19.User3.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.User4?>()) {
      return (data != null ? _i20.User4.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i21.Address5?>()) {
      return (data != null ? _i21.Address5.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.User5?>()) {
      return (data != null ? _i22.User5.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<List<_i5.Enrollment>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<_i5.Enrollment>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<_i5.Enrollment>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<_i5.Enrollment>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<_i8.Employee>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<_i8.Employee>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<_i11.Blocking>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<_i11.Blocking>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<_i11.Blocking>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<_i11.Blocking>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<_i13.Cat>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<_i13.Cat>(e)).toList()
          : null) as T;
    }
    if (t == List<_i23.Company3>) {
      return (data as List).map((e) => deserialize<_i23.Company3>(e)).toList()
          as T;
    }
    if (t == List<_i24.Employee3>) {
      return (data as List).map((e) => deserialize<_i24.Employee3>(e)).toList()
          as T;
    }
    if (t == List<_i25.Company4>) {
      return (data as List).map((e) => deserialize<_i25.Company4>(e)).toList()
          as T;
    }
    if (t == List<_i26.User2>) {
      return (data as List).map((e) => deserialize<_i26.User2>(e)).toList()
          as T;
    }
    if (t == List<_i27.Course>) {
      return (data as List).map((e) => deserialize<_i27.Course>(e)).toList()
          as T;
    }
    if (t == List<_i28.Enrollment>) {
      return (data as List).map((e) => deserialize<_i28.Enrollment>(e)).toList()
          as T;
    }
    if (t == List<_i29.Student>) {
      return (data as List).map((e) => deserialize<_i29.Student>(e)).toList()
          as T;
    }
    if (t == List<_i30.Company2>) {
      return (data as List).map((e) => deserialize<_i30.Company2>(e)).toList()
          as T;
    }
    if (t == List<_i31.Employee>) {
      return (data as List).map((e) => deserialize<_i31.Employee>(e)).toList()
          as T;
    }
    if (t == List<_i32.Post>) {
      return (data as List).map((e) => deserialize<_i32.Post>(e)).toList() as T;
    }
    if (t == List<_i33.Address>) {
      return (data as List).map((e) => deserialize<_i33.Address>(e)).toList()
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
    if (data is _i3.Company4) {
      return 'Company4';
    }
    if (data is _i4.Course) {
      return 'Course';
    }
    if (data is _i5.Enrollment) {
      return 'Enrollment';
    }
    if (data is _i6.Student) {
      return 'Student';
    }
    if (data is _i7.Company2) {
      return 'Company2';
    }
    if (data is _i8.Employee) {
      return 'Employee';
    }
    if (data is _i9.Company3) {
      return 'Company3';
    }
    if (data is _i10.Employee3) {
      return 'Employee3';
    }
    if (data is _i11.Blocking) {
      return 'Blocking';
    }
    if (data is _i12.Member) {
      return 'Member';
    }
    if (data is _i13.Cat) {
      return 'Cat';
    }
    if (data is _i14.Post) {
      return 'Post';
    }
    if (data is _i15.Address) {
      return 'Address';
    }
    if (data is _i16.Company) {
      return 'Company';
    }
    if (data is _i17.User) {
      return 'User';
    }
    if (data is _i18.User2) {
      return 'User2';
    }
    if (data is _i19.User3) {
      return 'User3';
    }
    if (data is _i20.User4) {
      return 'User4';
    }
    if (data is _i21.Address5) {
      return 'Address5';
    }
    if (data is _i22.User5) {
      return 'User5';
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
    if (dataClassName == 'Company4') {
      return deserialize<_i3.Company4>(data['data']);
    }
    if (dataClassName == 'Course') {
      return deserialize<_i4.Course>(data['data']);
    }
    if (dataClassName == 'Enrollment') {
      return deserialize<_i5.Enrollment>(data['data']);
    }
    if (dataClassName == 'Student') {
      return deserialize<_i6.Student>(data['data']);
    }
    if (dataClassName == 'Company2') {
      return deserialize<_i7.Company2>(data['data']);
    }
    if (dataClassName == 'Employee') {
      return deserialize<_i8.Employee>(data['data']);
    }
    if (dataClassName == 'Company3') {
      return deserialize<_i9.Company3>(data['data']);
    }
    if (dataClassName == 'Employee3') {
      return deserialize<_i10.Employee3>(data['data']);
    }
    if (dataClassName == 'Blocking') {
      return deserialize<_i11.Blocking>(data['data']);
    }
    if (dataClassName == 'Member') {
      return deserialize<_i12.Member>(data['data']);
    }
    if (dataClassName == 'Cat') {
      return deserialize<_i13.Cat>(data['data']);
    }
    if (dataClassName == 'Post') {
      return deserialize<_i14.Post>(data['data']);
    }
    if (dataClassName == 'Address') {
      return deserialize<_i15.Address>(data['data']);
    }
    if (dataClassName == 'Company') {
      return deserialize<_i16.Company>(data['data']);
    }
    if (dataClassName == 'User') {
      return deserialize<_i17.User>(data['data']);
    }
    if (dataClassName == 'User2') {
      return deserialize<_i18.User2>(data['data']);
    }
    if (dataClassName == 'User3') {
      return deserialize<_i19.User3>(data['data']);
    }
    if (dataClassName == 'User4') {
      return deserialize<_i20.User4>(data['data']);
    }
    if (dataClassName == 'Address5') {
      return deserialize<_i21.Address5>(data['data']);
    }
    if (dataClassName == 'User5') {
      return deserialize<_i22.User5>(data['data']);
    }
    return super.deserializeByClassName(data);
  }
}
