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
import 'package:serverpod/protocol.dart' as _i2;
import 'greeting.dart' as _i3;
import 'model/curd/company.dart' as _i4;
import 'model/many2many/course.dart' as _i5;
import 'model/many2many/enrollment.dart' as _i6;
import 'model/many2many/student.dart' as _i7;
import 'model/one2many/company2.dart' as _i8;
import 'model/one2many/employee.dart' as _i9;
import 'model/one2many_v2/company3.dart' as _i10;
import 'model/one2many_v2/employee3.dart' as _i11;
import 'model/self_relation/many2many/blocking.dart' as _i12;
import 'model/self_relation/many2many/member.dart' as _i13;
import 'model/self_relation/one2many/cat.dart' as _i14;
import 'model/self_relation/one2one/post.dart' as _i15;
import 'model/v1/address.dart' as _i16;
import 'model/v1/company.dart' as _i17;
import 'model/v1/user.dart' as _i18;
import 'model/v2/user2.dart' as _i19;
import 'model/v3/user3.dart' as _i20;
import 'model/v4/user4.dart' as _i21;
import 'model/v5/address5.dart' as _i22;
import 'model/v5/user5.dart' as _i23;
import 'package:db_demo2_server/src/generated/model/one2many_v2/company3.dart'
    as _i24;
import 'package:db_demo2_server/src/generated/model/one2many_v2/employee3.dart'
    as _i25;
import 'package:db_demo2_server/src/generated/model/curd/company.dart' as _i26;
import 'package:db_demo2_server/src/generated/model/v2/user2.dart' as _i27;
import 'package:db_demo2_server/src/generated/model/many2many/course.dart'
    as _i28;
import 'package:db_demo2_server/src/generated/model/many2many/enrollment.dart'
    as _i29;
import 'package:db_demo2_server/src/generated/model/many2many/student.dart'
    as _i30;
import 'package:db_demo2_server/src/generated/model/one2many/company2.dart'
    as _i31;
import 'package:db_demo2_server/src/generated/model/one2many/employee.dart'
    as _i32;
import 'package:db_demo2_server/src/generated/model/self_relation/one2one/post.dart'
    as _i33;
import 'package:db_demo2_server/src/generated/model/v1/address.dart' as _i34;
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

class Protocol extends _i1.SerializationManagerServer {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static final List<_i2.TableDefinition> targetTableDefinitions = [
    _i2.TableDefinition(
      name: 'address',
      dartName: 'Address',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'address_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'street',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'address_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'address5',
      dartName: 'Address5',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'address5_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'street',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'address5_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'blocking',
      dartName: 'Blocking',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'blocking_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'blockedId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'blockedById',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'blocking_fk_0',
          columns: ['blockedId'],
          referenceTable: 'member',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'blocking_fk_1',
          columns: ['blockedById'],
          referenceTable: 'member',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'blocking_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'blocking_blocked_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'blockedId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'blockedById',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'cat',
      dartName: 'Cat',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'cat_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'motherId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'cat_fk_0',
          columns: ['motherId'],
          referenceTable: 'cat',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.setNull,
          matchType: null,
        )
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'cat_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'company',
      dartName: 'Company',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'company_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'foundedAt',
          columnType: _i2.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'company_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'company_name_xxxx_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'name',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'foundedAt',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'company2',
      dartName: 'Company2',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'company2_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'company2_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'company3',
      dartName: 'Company3',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'company3_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'company3_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'company4',
      dartName: 'Company4',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'company4_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'company4_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'course',
      dartName: 'Course',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'course_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'course_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'employee',
      dartName: 'Employee',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'employee_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: '_company2EmployeesCompany2Id',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'employee_fk_0',
          columns: ['_company2EmployeesCompany2Id'],
          referenceTable: 'company2',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        )
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'employee_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'employee3',
      dartName: 'Employee3',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'employee3_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'companyId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'employee3_fk_0',
          columns: ['companyId'],
          referenceTable: 'company3',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        )
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'employee3_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'enrollment',
      dartName: 'Enrollment',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'enrollment_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'studentId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _i2.ColumnDefinition(
          name: 'courseId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'enrollment_fk_0',
          columns: ['studentId'],
          referenceTable: 'student',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _i2.ForeignKeyDefinition(
          constraintName: 'enrollment_fk_1',
          columns: ['courseId'],
          referenceTable: 'course',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'enrollment_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'enrollment_index_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'studentId',
            ),
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'courseId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'member',
      dartName: 'Member',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'member_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'member_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'post',
      dartName: 'Post',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'post_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'content',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _i2.ColumnDefinition(
          name: 'nextId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'post_fk_0',
          columns: ['nextId'],
          referenceTable: 'post',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.setNull,
          matchType: null,
        )
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'post_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'next_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'nextId',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'student',
      dartName: 'Student',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'student_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'name',
          columnType: _i2.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'student_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        )
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'user',
      dartName: 'User',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'user_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'addressId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'user_fk_0',
          columns: ['addressId'],
          referenceTable: 'address',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        )
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'user_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'user_address_unique_index',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'addressId',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'user2',
      dartName: 'User2',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'user2_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'addressId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'user2_fk_0',
          columns: ['addressId'],
          referenceTable: 'address',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        )
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'user2_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'user2_address_unique_index',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'addressId',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'user3',
      dartName: 'User3',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'user3_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'addressId',
          columnType: _i2.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'user3_fk_0',
          columns: ['addressId'],
          referenceTable: 'address',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        )
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'user3_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'user3_address_unique_index',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'addressId',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'user4',
      dartName: 'User4',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'user4_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'customIdField',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'user4_fk_0',
          columns: ['customIdField'],
          referenceTable: 'address',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        )
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'user4_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'user_address_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'customIdField',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _i2.TableDefinition(
      name: 'user5',
      dartName: 'User5',
      schema: 'public',
      module: 'db_demo2',
      columns: [
        _i2.ColumnDefinition(
          name: 'id',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'nextval(\'user5_id_seq\'::regclass)',
        ),
        _i2.ColumnDefinition(
          name: 'addressId',
          columnType: _i2.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _i2.ForeignKeyDefinition(
          constraintName: 'user5_fk_0',
          columns: ['addressId'],
          referenceTable: 'address5',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _i2.ForeignKeyAction.noAction,
          onDelete: _i2.ForeignKeyAction.noAction,
          matchType: null,
        )
      ],
      indexes: [
        _i2.IndexDefinition(
          indexName: 'user5_pkey',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'id',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: true,
        ),
        _i2.IndexDefinition(
          indexName: 'user5_address5_unique_idx',
          tableSpace: null,
          elements: [
            _i2.IndexElementDefinition(
              type: _i2.IndexElementDefinitionType.column,
              definition: 'addressId',
            )
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    ..._i2.Protocol.targetTableDefinitions,
  ];

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    if (t == _i3.Greeting) {
      return _i3.Greeting.fromJson(data) as T;
    }
    if (t == _i4.Company4) {
      return _i4.Company4.fromJson(data) as T;
    }
    if (t == _i5.Course) {
      return _i5.Course.fromJson(data) as T;
    }
    if (t == _i6.Enrollment) {
      return _i6.Enrollment.fromJson(data) as T;
    }
    if (t == _i7.Student) {
      return _i7.Student.fromJson(data) as T;
    }
    if (t == _i8.Company2) {
      return _i8.Company2.fromJson(data) as T;
    }
    if (t == _i9.Employee) {
      return _i9.Employee.fromJson(data) as T;
    }
    if (t == _i10.Company3) {
      return _i10.Company3.fromJson(data) as T;
    }
    if (t == _i11.Employee3) {
      return _i11.Employee3.fromJson(data) as T;
    }
    if (t == _i12.Blocking) {
      return _i12.Blocking.fromJson(data) as T;
    }
    if (t == _i13.Member) {
      return _i13.Member.fromJson(data) as T;
    }
    if (t == _i14.Cat) {
      return _i14.Cat.fromJson(data) as T;
    }
    if (t == _i15.Post) {
      return _i15.Post.fromJson(data) as T;
    }
    if (t == _i16.Address) {
      return _i16.Address.fromJson(data) as T;
    }
    if (t == _i17.Company) {
      return _i17.Company.fromJson(data) as T;
    }
    if (t == _i18.User) {
      return _i18.User.fromJson(data) as T;
    }
    if (t == _i19.User2) {
      return _i19.User2.fromJson(data) as T;
    }
    if (t == _i20.User3) {
      return _i20.User3.fromJson(data) as T;
    }
    if (t == _i21.User4) {
      return _i21.User4.fromJson(data) as T;
    }
    if (t == _i22.Address5) {
      return _i22.Address5.fromJson(data) as T;
    }
    if (t == _i23.User5) {
      return _i23.User5.fromJson(data) as T;
    }
    if (t == _i1.getType<_i3.Greeting?>()) {
      return (data != null ? _i3.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.Company4?>()) {
      return (data != null ? _i4.Company4.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.Course?>()) {
      return (data != null ? _i5.Course.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.Enrollment?>()) {
      return (data != null ? _i6.Enrollment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.Student?>()) {
      return (data != null ? _i7.Student.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.Company2?>()) {
      return (data != null ? _i8.Company2.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.Employee?>()) {
      return (data != null ? _i9.Employee.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.Company3?>()) {
      return (data != null ? _i10.Company3.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.Employee3?>()) {
      return (data != null ? _i11.Employee3.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.Blocking?>()) {
      return (data != null ? _i12.Blocking.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.Member?>()) {
      return (data != null ? _i13.Member.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.Cat?>()) {
      return (data != null ? _i14.Cat.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.Post?>()) {
      return (data != null ? _i15.Post.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.Address?>()) {
      return (data != null ? _i16.Address.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i17.Company?>()) {
      return (data != null ? _i17.Company.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i18.User?>()) {
      return (data != null ? _i18.User.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i19.User2?>()) {
      return (data != null ? _i19.User2.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i20.User3?>()) {
      return (data != null ? _i20.User3.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i21.User4?>()) {
      return (data != null ? _i21.User4.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i22.Address5?>()) {
      return (data != null ? _i22.Address5.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i23.User5?>()) {
      return (data != null ? _i23.User5.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<List<_i6.Enrollment>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<_i6.Enrollment>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<_i6.Enrollment>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<_i6.Enrollment>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<_i9.Employee>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<_i9.Employee>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<_i12.Blocking>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<_i12.Blocking>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<_i12.Blocking>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<_i12.Blocking>(e)).toList()
          : null) as T;
    }
    if (t == _i1.getType<List<_i14.Cat>?>()) {
      return (data != null
          ? (data as List).map((e) => deserialize<_i14.Cat>(e)).toList()
          : null) as T;
    }
    if (t == List<_i24.Company3>) {
      return (data as List).map((e) => deserialize<_i24.Company3>(e)).toList()
          as T;
    }
    if (t == List<_i25.Employee3>) {
      return (data as List).map((e) => deserialize<_i25.Employee3>(e)).toList()
          as T;
    }
    if (t == List<_i26.Company4>) {
      return (data as List).map((e) => deserialize<_i26.Company4>(e)).toList()
          as T;
    }
    if (t == List<_i27.User2>) {
      return (data as List).map((e) => deserialize<_i27.User2>(e)).toList()
          as T;
    }
    if (t == List<_i28.Course>) {
      return (data as List).map((e) => deserialize<_i28.Course>(e)).toList()
          as T;
    }
    if (t == List<_i29.Enrollment>) {
      return (data as List).map((e) => deserialize<_i29.Enrollment>(e)).toList()
          as T;
    }
    if (t == List<_i30.Student>) {
      return (data as List).map((e) => deserialize<_i30.Student>(e)).toList()
          as T;
    }
    if (t == List<_i31.Company2>) {
      return (data as List).map((e) => deserialize<_i31.Company2>(e)).toList()
          as T;
    }
    if (t == List<_i32.Employee>) {
      return (data as List).map((e) => deserialize<_i32.Employee>(e)).toList()
          as T;
    }
    if (t == List<_i33.Post>) {
      return (data as List).map((e) => deserialize<_i33.Post>(e)).toList() as T;
    }
    if (t == List<_i34.Address>) {
      return (data as List).map((e) => deserialize<_i34.Address>(e)).toList()
          as T;
    }
    try {
      return _i2.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;
    if (data is _i3.Greeting) {
      return 'Greeting';
    }
    if (data is _i4.Company4) {
      return 'Company4';
    }
    if (data is _i5.Course) {
      return 'Course';
    }
    if (data is _i6.Enrollment) {
      return 'Enrollment';
    }
    if (data is _i7.Student) {
      return 'Student';
    }
    if (data is _i8.Company2) {
      return 'Company2';
    }
    if (data is _i9.Employee) {
      return 'Employee';
    }
    if (data is _i10.Company3) {
      return 'Company3';
    }
    if (data is _i11.Employee3) {
      return 'Employee3';
    }
    if (data is _i12.Blocking) {
      return 'Blocking';
    }
    if (data is _i13.Member) {
      return 'Member';
    }
    if (data is _i14.Cat) {
      return 'Cat';
    }
    if (data is _i15.Post) {
      return 'Post';
    }
    if (data is _i16.Address) {
      return 'Address';
    }
    if (data is _i17.Company) {
      return 'Company';
    }
    if (data is _i18.User) {
      return 'User';
    }
    if (data is _i19.User2) {
      return 'User2';
    }
    if (data is _i20.User3) {
      return 'User3';
    }
    if (data is _i21.User4) {
      return 'User4';
    }
    if (data is _i22.Address5) {
      return 'Address5';
    }
    if (data is _i23.User5) {
      return 'User5';
    }
    className = _i2.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod.$className';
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
      return deserialize<_i3.Greeting>(data['data']);
    }
    if (dataClassName == 'Company4') {
      return deserialize<_i4.Company4>(data['data']);
    }
    if (dataClassName == 'Course') {
      return deserialize<_i5.Course>(data['data']);
    }
    if (dataClassName == 'Enrollment') {
      return deserialize<_i6.Enrollment>(data['data']);
    }
    if (dataClassName == 'Student') {
      return deserialize<_i7.Student>(data['data']);
    }
    if (dataClassName == 'Company2') {
      return deserialize<_i8.Company2>(data['data']);
    }
    if (dataClassName == 'Employee') {
      return deserialize<_i9.Employee>(data['data']);
    }
    if (dataClassName == 'Company3') {
      return deserialize<_i10.Company3>(data['data']);
    }
    if (dataClassName == 'Employee3') {
      return deserialize<_i11.Employee3>(data['data']);
    }
    if (dataClassName == 'Blocking') {
      return deserialize<_i12.Blocking>(data['data']);
    }
    if (dataClassName == 'Member') {
      return deserialize<_i13.Member>(data['data']);
    }
    if (dataClassName == 'Cat') {
      return deserialize<_i14.Cat>(data['data']);
    }
    if (dataClassName == 'Post') {
      return deserialize<_i15.Post>(data['data']);
    }
    if (dataClassName == 'Address') {
      return deserialize<_i16.Address>(data['data']);
    }
    if (dataClassName == 'Company') {
      return deserialize<_i17.Company>(data['data']);
    }
    if (dataClassName == 'User') {
      return deserialize<_i18.User>(data['data']);
    }
    if (dataClassName == 'User2') {
      return deserialize<_i19.User2>(data['data']);
    }
    if (dataClassName == 'User3') {
      return deserialize<_i20.User3>(data['data']);
    }
    if (dataClassName == 'User4') {
      return deserialize<_i21.User4>(data['data']);
    }
    if (dataClassName == 'Address5') {
      return deserialize<_i22.Address5>(data['data']);
    }
    if (dataClassName == 'User5') {
      return deserialize<_i23.User5>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      data['className'] = dataClassName.substring(10);
      return _i2.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  @override
  _i1.Table? getTableForType(Type t) {
    {
      var table = _i2.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i4.Company4:
        return _i4.Company4.t;
      case _i5.Course:
        return _i5.Course.t;
      case _i6.Enrollment:
        return _i6.Enrollment.t;
      case _i7.Student:
        return _i7.Student.t;
      case _i8.Company2:
        return _i8.Company2.t;
      case _i9.Employee:
        return _i9.Employee.t;
      case _i10.Company3:
        return _i10.Company3.t;
      case _i11.Employee3:
        return _i11.Employee3.t;
      case _i12.Blocking:
        return _i12.Blocking.t;
      case _i13.Member:
        return _i13.Member.t;
      case _i14.Cat:
        return _i14.Cat.t;
      case _i15.Post:
        return _i15.Post.t;
      case _i16.Address:
        return _i16.Address.t;
      case _i17.Company:
        return _i17.Company.t;
      case _i18.User:
        return _i18.User.t;
      case _i19.User2:
        return _i19.User2.t;
      case _i20.User3:
        return _i20.User3.t;
      case _i21.User4:
        return _i21.User4.t;
      case _i22.Address5:
        return _i22.Address5.t;
      case _i23.User5:
        return _i23.User5.t;
    }
    return null;
  }

  @override
  List<_i2.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  String getModuleName() => 'db_demo2';
}
