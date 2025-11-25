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
import 'package:db_demo2_client/src/protocol/model/curd/company.dart' as _i3;
import 'package:db_demo2_client/src/protocol/model/v2/user2.dart' as _i4;
import 'package:db_demo2_client/src/protocol/model/one2many/employee.dart'
    as _i5;
import 'package:db_demo2_client/src/protocol/model/v1/address.dart' as _i6;
import 'package:db_demo2_client/src/protocol/model/v1/user.dart' as _i7;
import 'package:db_demo2_client/src/protocol/greeting.dart' as _i8;
import 'protocol.dart' as _i9;

/// {@category Endpoint}
class EndpointCompany4 extends _i1.EndpointRef {
  EndpointCompany4(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'company4';

  /// 插入一行数据
  _i2.Future<_i3.Company4> insertRow(String name) =>
      caller.callServerEndpoint<_i3.Company4>(
        'company4',
        'insertRow',
        {'name': name},
      );

  /// 插入多行数据
  _i2.Future<List<_i3.Company4>> insert() =>
      caller.callServerEndpoint<List<_i3.Company4>>(
        'company4',
        'insert',
        {},
      );

  /// 查找所有数据
  _i2.Future<List<_i3.Company4>> findAll() =>
      caller.callServerEndpoint<List<_i3.Company4>>(
        'company4',
        'findAll',
        {},
      );

  /// 更新一行数据
  _i2.Future<_i3.Company4> updateRow(
    int companyId,
    String newName,
  ) =>
      caller.callServerEndpoint<_i3.Company4>(
        'company4',
        'updateRow',
        {
          'companyId': companyId,
          'newName': newName,
        },
      );

  /// 更新多行数据
  _i2.Future<List<_i3.Company4>> update() =>
      caller.callServerEndpoint<List<_i3.Company4>>(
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

  _i2.Future<List<_i4.User2>> find() =>
      caller.callServerEndpoint<List<_i4.User2>>(
        'user2EndPoint',
        'find',
        {},
      );

  /// 查找包含address的User2
  _i2.Future<List<_i4.User2>> findAndIncludeAddress() =>
      caller.callServerEndpoint<List<_i4.User2>>(
        'user2EndPoint',
        'findAndIncludeAddress',
        {},
      );
}

/// {@category Endpoint}
class EndpointEmployee extends _i1.EndpointRef {
  EndpointEmployee(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'employee';

  _i2.Future<_i5.Employee> insert(
    String name, {
    int? companyId,
  }) =>
      caller.callServerEndpoint<_i5.Employee>(
        'employee',
        'insert',
        {
          'name': name,
          'companyId': companyId,
        },
      );
}

/// {@category Endpoint}
class EndpointAddress extends _i1.EndpointRef {
  EndpointAddress(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'address';

  _i2.Future<_i6.Address> insert(String street) =>
      caller.callServerEndpoint<_i6.Address>(
        'address',
        'insert',
        {'street': street},
      );

  _i2.Future<List<_i6.Address>> find() =>
      caller.callServerEndpoint<List<_i6.Address>>(
        'address',
        'find',
        {},
      );
}

/// {@category Endpoint}
class EndpointUser extends _i1.EndpointRef {
  EndpointUser(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'user';

  _i2.Future<_i7.User> insert(int addressId) =>
      caller.callServerEndpoint<_i7.User>(
        'user',
        'insert',
        {'addressId': addressId},
      );
}

/// {@category Endpoint}
class EndpointUser2 extends _i1.EndpointRef {
  EndpointUser2(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'user2';

  _i2.Future<_i4.User2> insert(int addressId) =>
      caller.callServerEndpoint<_i4.User2>(
        'user2',
        'insert',
        {'addressId': addressId},
      );

  _i2.Future<_i4.User2?> find(int userId) =>
      caller.callServerEndpoint<_i4.User2?>(
        'user2',
        'find',
        {'userId': userId},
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
  _i2.Future<_i8.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i8.Greeting>(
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
          _i9.Protocol(),
          securityContext: securityContext,
          authenticationKeyManager: authenticationKeyManager,
          streamingConnectionTimeout: streamingConnectionTimeout,
          connectionTimeout: connectionTimeout,
          onFailedCall: onFailedCall,
          onSucceededCall: onSucceededCall,
          disconnectStreamsOnLostInternetConnection:
              disconnectStreamsOnLostInternetConnection,
        ) {
    company4 = EndpointCompany4(this);
    user2EndPoint = EndpointUser2EndPoint(this);
    employee = EndpointEmployee(this);
    address = EndpointAddress(this);
    user = EndpointUser(this);
    user2 = EndpointUser2(this);
    greeting = EndpointGreeting(this);
  }

  late final EndpointCompany4 company4;

  late final EndpointUser2EndPoint user2EndPoint;

  late final EndpointEmployee employee;

  late final EndpointAddress address;

  late final EndpointUser user;

  late final EndpointUser2 user2;

  late final EndpointGreeting greeting;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
        'company4': company4,
        'user2EndPoint': user2EndPoint,
        'employee': employee,
        'address': address,
        'user': user,
        'user2': user2,
        'greeting': greeting,
      };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {};
}
