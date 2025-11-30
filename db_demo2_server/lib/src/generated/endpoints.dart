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
import '../endpoints/company3employee3/company3_endpoint.dart' as _i2;
import '../endpoints/company3employee3/employee3_endpoint.dart' as _i3;
import '../endpoints/curd/company4_endpoint.dart' as _i4;
import '../endpoints/curd/user2_endpoint.dart' as _i5;
import '../endpoints/many2many/course_endpoint.dart' as _i6;
import '../endpoints/many2many/enrollment_endpoint.dart' as _i7;
import '../endpoints/many2many/student_endpoint.dart' as _i8;
import '../endpoints/one2many/company2_endpoint.dart' as _i9;
import '../endpoints/one2many/employee_endpoint.dart' as _i10;
import '../endpoints/self_relation/one2one/post_endpoint.dart' as _i11;
import '../endpoints/v1/address_endpoint.dart' as _i12;
import '../endpoints/v1/user_endpoint.dart' as _i13;
import '../endpoints/v2/user2_endpoint.dart' as _i14;
import '../endpoints/v3/user3_endpoint.dart' as _i15;
import '../endpoints/v4/user4_endpoint.dart' as _i16;
import '../endpoints/v5/user5_address5_endpoint.dart' as _i17;
import '../greeting_endpoint.dart' as _i18;
import 'package:db_demo2_server/src/generated/model/self_relation/one2one/post.dart'
    as _i19;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'company3': _i2.Company3Endpoint()
        ..initialize(
          server,
          'company3',
          null,
        ),
      'employee3': _i3.Employee3Endpoint()
        ..initialize(
          server,
          'employee3',
          null,
        ),
      'company4': _i4.Company4Endpoint()
        ..initialize(
          server,
          'company4',
          null,
        ),
      'user2EndPoint': _i5.User2EndPoint()
        ..initialize(
          server,
          'user2EndPoint',
          null,
        ),
      'course': _i6.CourseEndpoint()
        ..initialize(
          server,
          'course',
          null,
        ),
      'enrollment': _i7.EnrollmentEndpoint()
        ..initialize(
          server,
          'enrollment',
          null,
        ),
      'student': _i8.StudentEndpoint()
        ..initialize(
          server,
          'student',
          null,
        ),
      'company2': _i9.Company2Endpoint()
        ..initialize(
          server,
          'company2',
          null,
        ),
      'employee': _i10.EmployeeEndpoint()
        ..initialize(
          server,
          'employee',
          null,
        ),
      'post': _i11.PostEndpoint()
        ..initialize(
          server,
          'post',
          null,
        ),
      'address': _i12.AddressEndpoint()
        ..initialize(
          server,
          'address',
          null,
        ),
      'user': _i13.UserEndpoint()
        ..initialize(
          server,
          'user',
          null,
        ),
      'user2': _i14.User2Endpoint()
        ..initialize(
          server,
          'user2',
          null,
        ),
      'user3': _i15.User3Endpoint()
        ..initialize(
          server,
          'user3',
          null,
        ),
      'user4': _i16.User4Endpoint()
        ..initialize(
          server,
          'user4',
          null,
        ),
      'user5Address5': _i17.User5Address5Endpoint()
        ..initialize(
          server,
          'user5Address5',
          null,
        ),
      'greeting': _i18.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['company3'] = _i1.EndpointConnector(
      name: 'company3',
      endpoint: endpoints['company3']!,
      methodConnectors: {
        'insertCompany3': _i1.MethodConnector(
          name: 'insertCompany3',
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
              (endpoints['company3'] as _i2.Company3Endpoint).insertCompany3(
            session,
            params['name'],
          ),
        ),
        'findCompany3': _i1.MethodConnector(
          name: 'findCompany3',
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
              (endpoints['company3'] as _i2.Company3Endpoint).findCompany3(
            session,
            params['companyId'],
          ),
        ),
        'findAllCompany3': _i1.MethodConnector(
          name: 'findAllCompany3',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['company3'] as _i2.Company3Endpoint)
                  .findAllCompany3(session),
        ),
      },
    );
    connectors['employee3'] = _i1.EndpointConnector(
      name: 'employee3',
      endpoint: endpoints['employee3']!,
      methodConnectors: {
        'insertEmployee3': _i1.MethodConnector(
          name: 'insertEmployee3',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'companyId': _i1.ParameterDescription(
              name: 'companyId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['employee3'] as _i3.Employee3Endpoint).insertEmployee3(
            session,
            params['name'],
            params['companyId'],
          ),
        ),
        'findEmployee3': _i1.MethodConnector(
          name: 'findEmployee3',
          params: {
            'employee3Id': _i1.ParameterDescription(
              name: 'employee3Id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['employee3'] as _i3.Employee3Endpoint).findEmployee3(
            session,
            params['employee3Id'],
          ),
        ),
        'findEmployee3IncludeCompany3': _i1.MethodConnector(
          name: 'findEmployee3IncludeCompany3',
          params: {
            'employee3Id': _i1.ParameterDescription(
              name: 'employee3Id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['employee3'] as _i3.Employee3Endpoint)
                  .findEmployee3IncludeCompany3(
            session,
            params['employee3Id'],
          ),
        ),
        'findEmployee3ByCompanyId': _i1.MethodConnector(
          name: 'findEmployee3ByCompanyId',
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
              (endpoints['employee3'] as _i3.Employee3Endpoint)
                  .findEmployee3ByCompanyId(
            session,
            params['companyId'],
          ),
        ),
      },
    );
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
              (endpoints['company4'] as _i4.Company4Endpoint).insertRow(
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
              (endpoints['company4'] as _i4.Company4Endpoint).insert(session),
        ),
        'findAll': _i1.MethodConnector(
          name: 'findAll',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['company4'] as _i4.Company4Endpoint).findAll(session),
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
              (endpoints['company4'] as _i4.Company4Endpoint).updateRow(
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
              (endpoints['company4'] as _i4.Company4Endpoint).update(session),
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
              (endpoints['company4'] as _i4.Company4Endpoint).deleteRow(
            session,
            params['companyId'],
          ),
        ),
      },
    );
    connectors['user2EndPoint'] = _i1.EndpointConnector(
      name: 'user2EndPoint',
      endpoint: endpoints['user2EndPoint']!,
      methodConnectors: {
        'find': _i1.MethodConnector(
          name: 'find',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['user2EndPoint'] as _i5.User2EndPoint).find(session),
        ),
        'findAndIncludeAddress': _i1.MethodConnector(
          name: 'findAndIncludeAddress',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['user2EndPoint'] as _i5.User2EndPoint)
                  .findAndIncludeAddress(session),
        ),
      },
    );
    connectors['course'] = _i1.EndpointConnector(
      name: 'course',
      endpoint: endpoints['course']!,
      methodConnectors: {
        'insert': _i1.MethodConnector(
          name: 'insert',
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
              (endpoints['course'] as _i6.CourseEndpoint).insert(
            session,
            params['name'],
          ),
        ),
        'findAll': _i1.MethodConnector(
          name: 'findAll',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['course'] as _i6.CourseEndpoint).findAll(session),
        ),
      },
    );
    connectors['enrollment'] = _i1.EndpointConnector(
      name: 'enrollment',
      endpoint: endpoints['enrollment']!,
      methodConnectors: {
        'insert': _i1.MethodConnector(
          name: 'insert',
          params: {
            'studentId': _i1.ParameterDescription(
              name: 'studentId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'courseId': _i1.ParameterDescription(
              name: 'courseId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['enrollment'] as _i7.EnrollmentEndpoint).insert(
            session,
            params['studentId'],
            params['courseId'],
          ),
        ),
        'deleteEnrollmentByStudentIdAndCourseId': _i1.MethodConnector(
          name: 'deleteEnrollmentByStudentIdAndCourseId',
          params: {
            'studentId': _i1.ParameterDescription(
              name: 'studentId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'courseId': _i1.ParameterDescription(
              name: 'courseId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['enrollment'] as _i7.EnrollmentEndpoint)
                  .deleteEnrollmentByStudentIdAndCourseId(
            session,
            params['studentId'],
            params['courseId'],
          ),
        ),
        'findAll': _i1.MethodConnector(
          name: 'findAll',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['enrollment'] as _i7.EnrollmentEndpoint)
                  .findAll(session),
        ),
        'findEnrollmentByStudentId': _i1.MethodConnector(
          name: 'findEnrollmentByStudentId',
          params: {
            'studentId': _i1.ParameterDescription(
              name: 'studentId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['enrollment'] as _i7.EnrollmentEndpoint)
                  .findEnrollmentByStudentId(
            session,
            params['studentId'],
          ),
        ),
        'findEnrollmentIncludeCourseByStudentId': _i1.MethodConnector(
          name: 'findEnrollmentIncludeCourseByStudentId',
          params: {
            'studentId': _i1.ParameterDescription(
              name: 'studentId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['enrollment'] as _i7.EnrollmentEndpoint)
                  .findEnrollmentIncludeCourseByStudentId(
            session,
            params['studentId'],
          ),
        ),
        'findCourseByStudentId': _i1.MethodConnector(
          name: 'findCourseByStudentId',
          params: {
            'studentId': _i1.ParameterDescription(
              name: 'studentId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['enrollment'] as _i7.EnrollmentEndpoint)
                  .findCourseByStudentId(
            session,
            params['studentId'],
          ),
        ),
        'deleteEnrollmentByStudentId': _i1.MethodConnector(
          name: 'deleteEnrollmentByStudentId',
          params: {
            'studentId': _i1.ParameterDescription(
              name: 'studentId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['enrollment'] as _i7.EnrollmentEndpoint)
                  .deleteEnrollmentByStudentId(
            session,
            params['studentId'],
          ),
        ),
        'findStudentByCourseId': _i1.MethodConnector(
          name: 'findStudentByCourseId',
          params: {
            'courseId': _i1.ParameterDescription(
              name: 'courseId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['enrollment'] as _i7.EnrollmentEndpoint)
                  .findStudentByCourseId(
            session,
            params['courseId'],
          ),
        ),
      },
    );
    connectors['student'] = _i1.EndpointConnector(
      name: 'student',
      endpoint: endpoints['student']!,
      methodConnectors: {
        'insert': _i1.MethodConnector(
          name: 'insert',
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
              (endpoints['student'] as _i8.StudentEndpoint).insert(
            session,
            params['name'],
          ),
        ),
        'findAll': _i1.MethodConnector(
          name: 'findAll',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['student'] as _i8.StudentEndpoint).findAll(session),
        ),
        'delete': _i1.MethodConnector(
          name: 'delete',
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
              (endpoints['student'] as _i8.StudentEndpoint).delete(
            session,
            params['userId'],
          ),
        ),
      },
    );
    connectors['company2'] = _i1.EndpointConnector(
      name: 'company2',
      endpoint: endpoints['company2']!,
      methodConnectors: {
        'insert': _i1.MethodConnector(
          name: 'insert',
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
              (endpoints['company2'] as _i9.Company2Endpoint).insert(
            session,
            params['name'],
          ),
        ),
        'findAllCompany2': _i1.MethodConnector(
          name: 'findAllCompany2',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['company2'] as _i9.Company2Endpoint)
                  .findAllCompany2(session),
        ),
        'findAllEmployeesByCompanyId': _i1.MethodConnector(
          name: 'findAllEmployeesByCompanyId',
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
              (endpoints['company2'] as _i9.Company2Endpoint)
                  .findAllEmployeesByCompanyId(
            session,
            params['companyId'],
          ),
        ),
        'addEmployeeToCompany2': _i1.MethodConnector(
          name: 'addEmployeeToCompany2',
          params: {
            'companyId': _i1.ParameterDescription(
              name: 'companyId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'employeeId': _i1.ParameterDescription(
              name: 'employeeId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['company2'] as _i9.Company2Endpoint)
                  .addEmployeeToCompany2(
            session,
            params['companyId'],
            params['employeeId'],
          ),
        ),
        'removeEmployeeFromCompany2': _i1.MethodConnector(
          name: 'removeEmployeeFromCompany2',
          params: {
            'employeeId': _i1.ParameterDescription(
              name: 'employeeId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['company2'] as _i9.Company2Endpoint)
                  .removeEmployeeFromCompany2(
            session,
            params['employeeId'],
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
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['employee'] as _i10.EmployeeEndpoint).insert(
            session,
            params['name'],
          ),
        ),
        'findAll': _i1.MethodConnector(
          name: 'findAll',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['employee'] as _i10.EmployeeEndpoint).findAll(session),
        ),
      },
    );
    connectors['post'] = _i1.EndpointConnector(
      name: 'post',
      endpoint: endpoints['post']!,
      methodConnectors: {
        'createPost': _i1.MethodConnector(
          name: 'createPost',
          params: {
            'content': _i1.ParameterDescription(
              name: 'content',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['post'] as _i11.PostEndpoint).createPost(
            session,
            params['content'],
          ),
        ),
        'getPost': _i1.MethodConnector(
          name: 'getPost',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['post'] as _i11.PostEndpoint).getPost(
            session,
            params['id'],
          ),
        ),
        'getAllPosts': _i1.MethodConnector(
          name: 'getAllPosts',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['post'] as _i11.PostEndpoint).getAllPosts(session),
        ),
        'updatePost': _i1.MethodConnector(
          name: 'updatePost',
          params: {
            'post': _i1.ParameterDescription(
              name: 'post',
              type: _i1.getType<_i19.Post>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['post'] as _i11.PostEndpoint).updatePost(
            session,
            params['post'],
          ),
        ),
        'deletePost': _i1.MethodConnector(
          name: 'deletePost',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['post'] as _i11.PostEndpoint).deletePost(
            session,
            params['id'],
          ),
        ),
        'setNext': _i1.MethodConnector(
          name: 'setNext',
          params: {
            'currentId': _i1.ParameterDescription(
              name: 'currentId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'nextId': _i1.ParameterDescription(
              name: 'nextId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['post'] as _i11.PostEndpoint).setNext(
            session,
            params['currentId'],
            params['nextId'],
          ),
        ),
        'setPrevious': _i1.MethodConnector(
          name: 'setPrevious',
          params: {
            'currentId': _i1.ParameterDescription(
              name: 'currentId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'previousId': _i1.ParameterDescription(
              name: 'previousId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['post'] as _i11.PostEndpoint).setPrevious(
            session,
            params['currentId'],
            params['previousId'],
          ),
        ),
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
              (endpoints['address'] as _i12.AddressEndpoint).insert(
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
              (endpoints['address'] as _i12.AddressEndpoint).find(session),
        ),
        'delete': _i1.MethodConnector(
          name: 'delete',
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
              (endpoints['address'] as _i12.AddressEndpoint).delete(
            session,
            params['addressId'],
          ),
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
              (endpoints['user'] as _i13.UserEndpoint).insert(
            session,
            params['addressId'],
          ),
        ),
        'findByUserId': _i1.MethodConnector(
          name: 'findByUserId',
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
              (endpoints['user'] as _i13.UserEndpoint).findByUserId(
            session,
            params['userId'],
          ),
        ),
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
              (endpoints['user2'] as _i14.User2Endpoint).insert(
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
              (endpoints['user2'] as _i14.User2Endpoint).find(
            session,
            params['userId'],
          ),
        ),
        'findByUserIdIncludeAddress': _i1.MethodConnector(
          name: 'findByUserIdIncludeAddress',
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
              (endpoints['user2'] as _i14.User2Endpoint)
                  .findByUserIdIncludeAddress(
            session,
            params['userId'],
          ),
        ),
      },
    );
    connectors['user3'] = _i1.EndpointConnector(
      name: 'user3',
      endpoint: endpoints['user3']!,
      methodConnectors: {
        'insert': _i1.MethodConnector(
          name: 'insert',
          params: {
            'addressId': _i1.ParameterDescription(
              name: 'addressId',
              type: _i1.getType<int?>(),
              nullable: true,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['user3'] as _i15.User3Endpoint).insert(
            session,
            addressId: params['addressId'],
          ),
        ),
        'updateUserAddress': _i1.MethodConnector(
          name: 'updateUserAddress',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'addressId': _i1.ParameterDescription(
              name: 'addressId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['user3'] as _i15.User3Endpoint).updateUserAddress(
            session,
            params['userId'],
            params['addressId'],
          ),
        ),
        'findByUserIdIncludeAddress': _i1.MethodConnector(
          name: 'findByUserIdIncludeAddress',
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
              (endpoints['user3'] as _i15.User3Endpoint)
                  .findByUserIdIncludeAddress(
            session,
            params['userId'],
          ),
        ),
        'deleteUser3ById': _i1.MethodConnector(
          name: 'deleteUser3ById',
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
              (endpoints['user3'] as _i15.User3Endpoint).deleteUser3ById(
            session,
            params['userId'],
          ),
        ),
      },
    );
    connectors['user4'] = _i1.EndpointConnector(
      name: 'user4',
      endpoint: endpoints['user4']!,
      methodConnectors: {
        'insert': _i1.MethodConnector(
          name: 'insert',
          params: {
            'customIdField': _i1.ParameterDescription(
              name: 'customIdField',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['user4'] as _i16.User4Endpoint).insert(
            session,
            params['customIdField'],
          ),
        ),
        'findUser4ById': _i1.MethodConnector(
          name: 'findUser4ById',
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
              (endpoints['user4'] as _i16.User4Endpoint).findUser4ById(
            session,
            params['userId'],
          ),
        ),
        'findUser4ByIdIncludeAddress': _i1.MethodConnector(
          name: 'findUser4ByIdIncludeAddress',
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
              (endpoints['user4'] as _i16.User4Endpoint)
                  .findUser4ByIdIncludeAddress(
            session,
            params['userId'],
          ),
        ),
        'deleteUser4ById': _i1.MethodConnector(
          name: 'deleteUser4ById',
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
              (endpoints['user4'] as _i16.User4Endpoint).deleteUser4ById(
            session,
            params['userId'],
          ),
        ),
      },
    );
    connectors['user5Address5'] = _i1.EndpointConnector(
      name: 'user5Address5',
      endpoint: endpoints['user5Address5']!,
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
              (endpoints['user5Address5'] as _i17.User5Address5Endpoint).insert(
            session,
            params['addressId'],
          ),
        )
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
              (endpoints['greeting'] as _i18.GreetingEndpoint).hello(
            session,
            params['name'],
          ),
        )
      },
    );
  }
}
