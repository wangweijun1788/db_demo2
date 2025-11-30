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
import 'dart:async' as _i2;
import 'package:db_demo2_client/src/protocol/model/one2many_v2/company3.dart'
    as _i3;
import 'package:db_demo2_client/src/protocol/model/one2many_v2/employee3.dart'
    as _i4;
import 'package:db_demo2_client/src/protocol/model/curd/company.dart' as _i5;
import 'package:db_demo2_client/src/protocol/model/v2/user2.dart' as _i6;
import 'package:db_demo2_client/src/protocol/model/many2many/course.dart'
    as _i7;
import 'package:db_demo2_client/src/protocol/model/many2many/enrollment.dart'
    as _i8;
import 'package:db_demo2_client/src/protocol/model/many2many/student.dart'
    as _i9;
import 'package:db_demo2_client/src/protocol/model/one2many/company2.dart'
    as _i10;
import 'package:db_demo2_client/src/protocol/model/one2many/employee.dart'
    as _i11;
import 'package:db_demo2_client/src/protocol/model/self_relation/one2one/post.dart'
    as _i12;
import 'package:db_demo2_client/src/protocol/model/v1/address.dart' as _i13;
import 'package:db_demo2_client/src/protocol/model/v1/user.dart' as _i14;
import 'package:db_demo2_client/src/protocol/model/v3/user3.dart' as _i15;
import 'package:db_demo2_client/src/protocol/model/v4/user4.dart' as _i16;
import 'package:db_demo2_client/src/protocol/greeting.dart' as _i17;
import 'protocol.dart' as _i18;

/// {@category Endpoint}
class EndpointCompany3 extends _i1.EndpointRef {
  EndpointCompany3(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'company3';

  _i2.Future<_i3.Company3> insertCompany3(String name) =>
      caller.callServerEndpoint<_i3.Company3>(
        'company3',
        'insertCompany3',
        {'name': name},
      );

  _i2.Future<_i3.Company3?> findCompany3(int companyId) =>
      caller.callServerEndpoint<_i3.Company3?>(
        'company3',
        'findCompany3',
        {'companyId': companyId},
      );

  _i2.Future<List<_i3.Company3>> findAllCompany3() =>
      caller.callServerEndpoint<List<_i3.Company3>>(
        'company3',
        'findAllCompany3',
        {},
      );
}

/// {@category Endpoint}
class EndpointEmployee3 extends _i1.EndpointRef {
  EndpointEmployee3(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'employee3';

  _i2.Future<_i4.Employee3> insertEmployee3(
    String name,
    int companyId,
  ) =>
      caller.callServerEndpoint<_i4.Employee3>(
        'employee3',
        'insertEmployee3',
        {
          'name': name,
          'companyId': companyId,
        },
      );

  _i2.Future<_i4.Employee3?> findEmployee3(int employee3Id) =>
      caller.callServerEndpoint<_i4.Employee3?>(
        'employee3',
        'findEmployee3',
        {'employee3Id': employee3Id},
      );

  /// 查找包含company的员工
  _i2.Future<_i4.Employee3?> findEmployee3IncludeCompany3(int employee3Id) =>
      caller.callServerEndpoint<_i4.Employee3?>(
        'employee3',
        'findEmployee3IncludeCompany3',
        {'employee3Id': employee3Id},
      );

  /// 根据companyId查找所有的员工
  _i2.Future<List<_i4.Employee3>> findEmployee3ByCompanyId(int companyId) =>
      caller.callServerEndpoint<List<_i4.Employee3>>(
        'employee3',
        'findEmployee3ByCompanyId',
        {'companyId': companyId},
      );
}

/// {@category Endpoint}
class EndpointCompany4 extends _i1.EndpointRef {
  EndpointCompany4(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'company4';

  /// 插入一行数据
  _i2.Future<_i5.Company4> insertRow(String name) =>
      caller.callServerEndpoint<_i5.Company4>(
        'company4',
        'insertRow',
        {'name': name},
      );

  /// 插入多行数据
  _i2.Future<List<_i5.Company4>> insert() =>
      caller.callServerEndpoint<List<_i5.Company4>>(
        'company4',
        'insert',
        {},
      );

  /// 查找所有数据
  _i2.Future<List<_i5.Company4>> findAll() =>
      caller.callServerEndpoint<List<_i5.Company4>>(
        'company4',
        'findAll',
        {},
      );

  /// 更新一行数据
  _i2.Future<_i5.Company4> updateRow(
    int companyId,
    String newName,
  ) =>
      caller.callServerEndpoint<_i5.Company4>(
        'company4',
        'updateRow',
        {
          'companyId': companyId,
          'newName': newName,
        },
      );

  /// 更新多行数据
  _i2.Future<List<_i5.Company4>> update() =>
      caller.callServerEndpoint<List<_i5.Company4>>(
        'company4',
        'update',
        {},
      );

  /// 删除单行
  _i2.Future<void> deleteRow(int companyId) => caller.callServerEndpoint<void>(
        'company4',
        'deleteRow',
        {'companyId': companyId},
      );
}

/// {@category Endpoint}
class EndpointUser2EndPoint extends _i1.EndpointRef {
  EndpointUser2EndPoint(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'user2EndPoint';

  _i2.Future<List<_i6.User2>> find() =>
      caller.callServerEndpoint<List<_i6.User2>>(
        'user2EndPoint',
        'find',
        {},
      );

  /// 查找包含address的User2
  _i2.Future<List<_i6.User2>> findAndIncludeAddress() =>
      caller.callServerEndpoint<List<_i6.User2>>(
        'user2EndPoint',
        'findAndIncludeAddress',
        {},
      );
}

/// {@category Endpoint}
class EndpointCourse extends _i1.EndpointRef {
  EndpointCourse(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'course';

  _i2.Future<_i7.Course> insert(String name) =>
      caller.callServerEndpoint<_i7.Course>(
        'course',
        'insert',
        {'name': name},
      );

  _i2.Future<List<_i7.Course>> findAll() =>
      caller.callServerEndpoint<List<_i7.Course>>(
        'course',
        'findAll',
        {},
      );
}

/// {@category Endpoint}
class EndpointEnrollment extends _i1.EndpointRef {
  EndpointEnrollment(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'enrollment';

  ///
  _i2.Future<_i8.Enrollment> insert(
    int studentId,
    int courseId,
  ) =>
      caller.callServerEndpoint<_i8.Enrollment>(
        'enrollment',
        'insert',
        {
          'studentId': studentId,
          'courseId': courseId,
        },
      );

  /// 从某一个课程删除某一个学生
  _i2.Future<void> deleteEnrollmentByStudentIdAndCourseId(
    int studentId,
    int courseId,
  ) =>
      caller.callServerEndpoint<void>(
        'enrollment',
        'deleteEnrollmentByStudentIdAndCourseId',
        {
          'studentId': studentId,
          'courseId': courseId,
        },
      );

  _i2.Future<List<_i8.Enrollment>> findAll() =>
      caller.callServerEndpoint<List<_i8.Enrollment>>(
        'enrollment',
        'findAll',
        {},
      );

  /// 查询某个学生的所有课程
  _i2.Future<List<_i8.Enrollment>> findEnrollmentByStudentId(int studentId) =>
      caller.callServerEndpoint<List<_i8.Enrollment>>(
        'enrollment',
        'findEnrollmentByStudentId',
        {'studentId': studentId},
      );

  _i2.Future<List<_i8.Enrollment>> findEnrollmentIncludeCourseByStudentId(
          int studentId) =>
      caller.callServerEndpoint<List<_i8.Enrollment>>(
        'enrollment',
        'findEnrollmentIncludeCourseByStudentId',
        {'studentId': studentId},
      );

  /// 查询某个学生的所有课程
  _i2.Future<List<_i7.Course>> findCourseByStudentId(int studentId) =>
      caller.callServerEndpoint<List<_i7.Course>>(
        'enrollment',
        'findCourseByStudentId',
        {'studentId': studentId},
      );

  /// 删除某个学生的所有课程
  _i2.Future<void> deleteEnrollmentByStudentId(int studentId) =>
      caller.callServerEndpoint<void>(
        'enrollment',
        'deleteEnrollmentByStudentId',
        {'studentId': studentId},
      );

  /// 查询某个课程的所有学生
  _i2.Future<List<_i9.Student>> findStudentByCourseId(int courseId) =>
      caller.callServerEndpoint<List<_i9.Student>>(
        'enrollment',
        'findStudentByCourseId',
        {'courseId': courseId},
      );
}

/// {@category Endpoint}
class EndpointStudent extends _i1.EndpointRef {
  EndpointStudent(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'student';

  _i2.Future<_i9.Student> insert(String name) =>
      caller.callServerEndpoint<_i9.Student>(
        'student',
        'insert',
        {'name': name},
      );

  _i2.Future<List<_i9.Student>> findAll() =>
      caller.callServerEndpoint<List<_i9.Student>>(
        'student',
        'findAll',
        {},
      );

  _i2.Future<_i9.Student> delete(int userId) =>
      caller.callServerEndpoint<_i9.Student>(
        'student',
        'delete',
        {'userId': userId},
      );
}

/// {@category Endpoint}
class EndpointCompany2 extends _i1.EndpointRef {
  EndpointCompany2(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'company2';

  /// 插入一个 Company2
  _i2.Future<_i10.Company2> insert(String name) =>
      caller.callServerEndpoint<_i10.Company2>(
        'company2',
        'insert',
        {'name': name},
      );

  _i2.Future<List<_i10.Company2>> findAllCompany2() =>
      caller.callServerEndpoint<List<_i10.Company2>>(
        'company2',
        'findAllCompany2',
        {},
      );

  _i2.Future<_i10.Company2?> findAllEmployeesByCompanyId(int companyId) =>
      caller.callServerEndpoint<_i10.Company2?>(
        'company2',
        'findAllEmployeesByCompanyId',
        {'companyId': companyId},
      );

  /// 把员工添加到公司
  _i2.Future<_i10.Company2> addEmployeeToCompany2(
    int companyId,
    int employeeId,
  ) =>
      caller.callServerEndpoint<_i10.Company2>(
        'company2',
        'addEmployeeToCompany2',
        {
          'companyId': companyId,
          'employeeId': employeeId,
        },
      );

  /// 从公司移除员工
  _i2.Future<void> removeEmployeeFromCompany2(int employeeId) =>
      caller.callServerEndpoint<void>(
        'company2',
        'removeEmployeeFromCompany2',
        {'employeeId': employeeId},
      );
}

/// {@category Endpoint}
class EndpointEmployee extends _i1.EndpointRef {
  EndpointEmployee(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'employee';

  _i2.Future<_i11.Employee> insert(String name) =>
      caller.callServerEndpoint<_i11.Employee>(
        'employee',
        'insert',
        {'name': name},
      );

  _i2.Future<List<_i11.Employee>> findAll() =>
      caller.callServerEndpoint<List<_i11.Employee>>(
        'employee',
        'findAll',
        {},
      );
}

/// {@category Endpoint}
class EndpointPost extends _i1.EndpointRef {
  EndpointPost(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'post';

  /// 创建 Post
  _i2.Future<_i12.Post> createPost(String content) =>
      caller.callServerEndpoint<_i12.Post>(
        'post',
        'createPost',
        {'content': content},
      );

  /// 根据 ID 查询
  _i2.Future<_i12.Post?> getPost(int id) =>
      caller.callServerEndpoint<_i12.Post?>(
        'post',
        'getPost',
        {'id': id},
      );

  /// 查询全部
  _i2.Future<List<_i12.Post>> getAllPosts() =>
      caller.callServerEndpoint<List<_i12.Post>>(
        'post',
        'getAllPosts',
        {},
      );

  /// 更新 Post
  _i2.Future<_i12.Post> updatePost(_i12.Post post) =>
      caller.callServerEndpoint<_i12.Post>(
        'post',
        'updatePost',
        {'post': post},
      );

  /// 删除 Post
  _i2.Future<bool> deletePost(int id) => caller.callServerEndpoint<bool>(
        'post',
        'deletePost',
        {'id': id},
      );

  /// 将 A.post.next = B
  _i2.Future<bool> setNext(
    int currentId,
    int nextId,
  ) =>
      caller.callServerEndpoint<bool>(
        'post',
        'setNext',
        {
          'currentId': currentId,
          'nextId': nextId,
        },
      );

  /// 将 A.post.previous = B
  _i2.Future<bool> setPrevious(
    int currentId,
    int previousId,
  ) =>
      caller.callServerEndpoint<bool>(
        'post',
        'setPrevious',
        {
          'currentId': currentId,
          'previousId': previousId,
        },
      );
}

/// {@category Endpoint}
class EndpointAddress extends _i1.EndpointRef {
  EndpointAddress(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'address';

  _i2.Future<_i13.Address> insert(String street) =>
      caller.callServerEndpoint<_i13.Address>(
        'address',
        'insert',
        {'street': street},
      );

  _i2.Future<List<_i13.Address>> find() =>
      caller.callServerEndpoint<List<_i13.Address>>(
        'address',
        'find',
        {},
      );

  _i2.Future<_i13.Address> delete(int addressId) =>
      caller.callServerEndpoint<_i13.Address>(
        'address',
        'delete',
        {'addressId': addressId},
      );
}

/// {@category Endpoint}
class EndpointUser extends _i1.EndpointRef {
  EndpointUser(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'user';

  _i2.Future<_i14.User> insert(int addressId) =>
      caller.callServerEndpoint<_i14.User>(
        'user',
        'insert',
        {'addressId': addressId},
      );

  _i2.Future<_i14.User?> findByUserId(int userId) =>
      caller.callServerEndpoint<_i14.User?>(
        'user',
        'findByUserId',
        {'userId': userId},
      );
}

/// {@category Endpoint}
class EndpointUser2 extends _i1.EndpointRef {
  EndpointUser2(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'user2';

  _i2.Future<_i6.User2> insert(int addressId) =>
      caller.callServerEndpoint<_i6.User2>(
        'user2',
        'insert',
        {'addressId': addressId},
      );

  _i2.Future<_i6.User2?> find(int userId) =>
      caller.callServerEndpoint<_i6.User2?>(
        'user2',
        'find',
        {'userId': userId},
      );

  _i2.Future<_i6.User2?> findByUserIdIncludeAddress(int userId) =>
      caller.callServerEndpoint<_i6.User2?>(
        'user2',
        'findByUserIdIncludeAddress',
        {'userId': userId},
      );
}

/// {@category Endpoint}
class EndpointUser3 extends _i1.EndpointRef {
  EndpointUser3(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'user3';

  _i2.Future<_i15.User3> insert({int? addressId}) =>
      caller.callServerEndpoint<_i15.User3>(
        'user3',
        'insert',
        {'addressId': addressId},
      );

  _i2.Future<_i15.User3?> updateUserAddress(
    int userId,
    int addressId,
  ) =>
      caller.callServerEndpoint<_i15.User3?>(
        'user3',
        'updateUserAddress',
        {
          'userId': userId,
          'addressId': addressId,
        },
      );

  _i2.Future<_i15.User3?> findByUserIdIncludeAddress(int userId) =>
      caller.callServerEndpoint<_i15.User3?>(
        'user3',
        'findByUserIdIncludeAddress',
        {'userId': userId},
      );

  _i2.Future<_i15.User3?> deleteUser3ById(int userId) =>
      caller.callServerEndpoint<_i15.User3?>(
        'user3',
        'deleteUser3ById',
        {'userId': userId},
      );
}

/// {@category Endpoint}
class EndpointUser4 extends _i1.EndpointRef {
  EndpointUser4(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'user4';

  _i2.Future<_i16.User4> insert(int customIdField) =>
      caller.callServerEndpoint<_i16.User4>(
        'user4',
        'insert',
        {'customIdField': customIdField},
      );

  _i2.Future<_i16.User4?> findUser4ById(int userId) =>
      caller.callServerEndpoint<_i16.User4?>(
        'user4',
        'findUser4ById',
        {'userId': userId},
      );

  _i2.Future<_i16.User4?> findUser4ByIdIncludeAddress(int userId) =>
      caller.callServerEndpoint<_i16.User4?>(
        'user4',
        'findUser4ByIdIncludeAddress',
        {'userId': userId},
      );

  _i2.Future<_i16.User4?> deleteUser4ById(int userId) =>
      caller.callServerEndpoint<_i16.User4?>(
        'user4',
        'deleteUser4ById',
        {'userId': userId},
      );
}

/// {@category Endpoint}
class EndpointUser5Address5 extends _i1.EndpointRef {
  EndpointUser5Address5(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'user5Address5';

  _i2.Future<void> insert(int addressId) => caller.callServerEndpoint<void>(
        'user5Address5',
        'insert',
        {'addressId': addressId},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _i1.EndpointRef {
  EndpointGreeting(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _i2.Future<_i17.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i17.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    _i1.AuthenticationKeyManager? authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )? onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
          host,
          _i18.Protocol(),
          securityContext: securityContext,
          authenticationKeyManager: authenticationKeyManager,
          streamingConnectionTimeout: streamingConnectionTimeout,
          connectionTimeout: connectionTimeout,
          onFailedCall: onFailedCall,
          onSucceededCall: onSucceededCall,
          disconnectStreamsOnLostInternetConnection:
              disconnectStreamsOnLostInternetConnection,
        ) {
    company3 = EndpointCompany3(this);
    employee3 = EndpointEmployee3(this);
    company4 = EndpointCompany4(this);
    user2EndPoint = EndpointUser2EndPoint(this);
    course = EndpointCourse(this);
    enrollment = EndpointEnrollment(this);
    student = EndpointStudent(this);
    company2 = EndpointCompany2(this);
    employee = EndpointEmployee(this);
    post = EndpointPost(this);
    address = EndpointAddress(this);
    user = EndpointUser(this);
    user2 = EndpointUser2(this);
    user3 = EndpointUser3(this);
    user4 = EndpointUser4(this);
    user5Address5 = EndpointUser5Address5(this);
    greeting = EndpointGreeting(this);
  }

  late final EndpointCompany3 company3;

  late final EndpointEmployee3 employee3;

  late final EndpointCompany4 company4;

  late final EndpointUser2EndPoint user2EndPoint;

  late final EndpointCourse course;

  late final EndpointEnrollment enrollment;

  late final EndpointStudent student;

  late final EndpointCompany2 company2;

  late final EndpointEmployee employee;

  late final EndpointPost post;

  late final EndpointAddress address;

  late final EndpointUser user;

  late final EndpointUser2 user2;

  late final EndpointUser3 user3;

  late final EndpointUser4 user4;

  late final EndpointUser5Address5 user5Address5;

  late final EndpointGreeting greeting;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
        'company3': company3,
        'employee3': employee3,
        'company4': company4,
        'user2EndPoint': user2EndPoint,
        'course': course,
        'enrollment': enrollment,
        'student': student,
        'company2': company2,
        'employee': employee,
        'post': post,
        'address': address,
        'user': user,
        'user2': user2,
        'user3': user3,
        'user4': user4,
        'user5Address5': user5Address5,
        'greeting': greeting,
      };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {};
}
