/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;
import '../endpoints/curd/company4_endpoint.dart' as _i2;
import '../endpoints/one2many/employee_endpoint.dart' as _i3;
import '../endpoints/v1/address_endpoint.dart' as _i4;
import '../endpoints/v1/user_endpoint.dart' as _i5;
import '../endpoints/v2/user2_endpoint.dart' as _i6;
import '../greeting_endpoint.dart' as _i7;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'company4': _i2.Company4Endpoint()
        ..initialize(
          server,
          'company4',
          null,
        ),
      'employee': _i3.EmployeeEndpoint()
        ..initialize(
          server,
          'employee',
          null,
        ),
      'address': _i4.AddressEndpoint()
        ..initialize(
          server,
          'address',
          null,
        ),
      'user': _i5.UserEndpoint()
        ..initialize(
          server,
          'user',
          null,
        ),
      'user2': _i6.User2Endpoint()
        ..initialize(
          server,
          'user2',
          null,
        ),
      'greeting': _i7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['company4'] = _i1.EndpointConnector(
      name: 'company4',
      endpoint: endpoints['company4']!,
      methodConnectors: {
        'insertRow': _i1.MethodConnector(
          name: 'insertRow',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['company4'] as _i2.Company4Endpoint).insertRow(
            session,
            params['name'],
          ),
        ),
        'insert': _i1.MethodConnector(
          name: 'insert',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['company4'] as _i2.Company4Endpoint).insert(session),
        ),
        'findAll': _i1.MethodConnector(
          name: 'findAll',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['company4'] as _i2.Company4Endpoint).findAll(session),
        ),
        'updateRow': _i1.MethodConnector(
          name: 'updateRow',
          params: {
            'companyId': _i1.ParameterDescription(
              name: 'companyId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'newName': _i1.ParameterDescription(
              name: 'newName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['company4'] as _i2.Company4Endpoint).updateRow(
            session,
            params['companyId'],
            params['newName'],
          ),
        ),
        'update': _i1.MethodConnector(
          name: 'update',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['company4'] as _i2.Company4Endpoint).update(session),
        ),
        'deleteRow': _i1.MethodConnector(
          name: 'deleteRow',
          params: {
            'companyId': _i1.ParameterDescription(
              name: 'companyId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['company4'] as _i2.Company4Endpoint).deleteRow(
            session,
            params['companyId'],
          ),
        ),
      },
    );
    connectors['employee'] = _i1.EndpointConnector(
      name: 'employee',
      endpoint: endpoints['employee']!,
      methodConnectors: {
        'insert': _i1.MethodConnector(
          name: 'insert',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'companyId': _i1.ParameterDescription(
              name: 'companyId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['employee'] as _i3.EmployeeEndpoint).insert(
            session,
            params['name'],
            companyId: params['companyId'],
          ),
        )
      },
    );
    connectors['address'] = _i1.EndpointConnector(
      name: 'address',
      endpoint: endpoints['address']!,
      methodConnectors: {
        'insert': _i1.MethodConnector(
          name: 'insert',
          params: {
            'street': _i1.ParameterDescription(
              name: 'street',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['address'] as _i4.AddressEndpoint).insert(
            session,
            params['street'],
          ),
        ),
        'find': _i1.MethodConnector(
          name: 'find',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['address'] as _i4.AddressEndpoint).find(session),
        ),
      },
    );
    connectors['user'] = _i1.EndpointConnector(
      name: 'user',
      endpoint: endpoints['user']!,
      methodConnectors: {
        'insert': _i1.MethodConnector(
          name: 'insert',
          params: {
            'addressId': _i1.ParameterDescription(
              name: 'addressId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['user'] as _i5.UserEndpoint).insert(
            session,
            params['addressId'],
          ),
        )
      },
    );
    connectors['user2'] = _i1.EndpointConnector(
      name: 'user2',
      endpoint: endpoints['user2']!,
      methodConnectors: {
        'insert': _i1.MethodConnector(
          name: 'insert',
          params: {
            'addressId': _i1.ParameterDescription(
              name: 'addressId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['user2'] as _i6.User2Endpoint).insert(
            session,
            params['addressId'],
          ),
        ),
        'find': _i1.MethodConnector(
          name: 'find',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['user2'] as _i6.User2Endpoint).find(
            session,
            params['userId'],
          ),
        ),
      },
    );
    connectors['greeting'] = _i1.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _i1.MethodConnector(
          name: 'hello',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['greeting'] as _i7.GreetingEndpoint).hello(
            session,
            params['name'],
          ),
        )
      },
    );
  }
}
