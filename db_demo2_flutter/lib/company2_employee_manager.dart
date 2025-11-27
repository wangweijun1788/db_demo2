import 'package:db_demo2_client/db_demo2_client.dart';
import 'package:flutter/material.dart';

import 'main.dart';

class Company2EmployeeManagerWidget extends StatefulWidget {
  const Company2EmployeeManagerWidget({super.key});

  @override
  State<Company2EmployeeManagerWidget> createState() => _Company2EmployeeManagerWidgetState();
}

class _Company2EmployeeManagerWidgetState extends State<Company2EmployeeManagerWidget> {
  final List<Company2> data = [];
  final List<Employee> employees = [];
  final List<Employee> employeesInCompany2 = [];
  Company2? currentCompany;
  Employee? currentEmployee;
  final _textEditingController = TextEditingController();
  final _textEditingControllerEmployee = TextEditingController();
  String? _resultMessage;
  String? _insertEmployeeResultMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("一对多(一的那方持有多的那方的引用列表),用这种方案有问题"),
      ),
      body: Row(
        children: [
          _buildLeft(),
          _buildRight(),
        ],
      ),
    );
  }

  Expanded _buildLeft() {
    return Expanded(
      flex: 1,
      child: Row(
        children: [
          Expanded(
            child: companylist(),
          ),
          Expanded(
            child: emplyeeList(),
          ),
          Expanded(
            child: employeeListInCompany(),
          ),
        ],
      ),
    );
  }

  Column employeeListInCompany() {
    return Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ElevatedButton(
                  onPressed: findEmployee3ByCompanyId,
                  child: const Text('查询某公司下的所有员工'),
                ),
              ),
              Expanded(
                child: ListView.builder(
                    itemCount: employeesInCompany2.length,
                    itemBuilder: (context, index) {
                      final item = employeesInCompany2[index];
                      return ListTile(
                        title: Text('员工id=${item.id}'),
                        subtitle: Text('name=${item.name}'),
                        onTap: () {
                          print("remove item = ${item}");
                          deleteEmployeeFromCompany2(item.id!);
                        },
                      );
                    }),
              ),
            ],
          );
  }

  Column emplyeeList() {
    return Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ElevatedButton(
                  onPressed: findAllEmployee,
                  child: const Text('查询所有员工'),
                ),
              ),
              Expanded(
                child: ListView.builder(
                    itemCount: employees.length,
                    itemBuilder: (context, index) {
                      final item = employees[index];
                      return ListTile(
                        title: Text('员工id=${item.id}'),
                        subtitle: Text('name=${item.name}'),
                        onTap: () {
                          currentEmployee = item;
                          print("当前员工: currentEmployee = ${currentEmployee}");
                        },
                      );
                    }),
              ),
            ],
          );
  }

  Column companylist() {
    return Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ElevatedButton(
                  onPressed: _findALLCompany3,
                  child: const Text('查询所有公司'),
                ),
              ),
              Expanded(
                child: ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final item = data[index];
                      return ListTile(
                        title: Text('公司id=${item.id}'),
                        subtitle: Text('name=${item.name}'),
                        onTap: () {
                          currentCompany = item;
                          print("当前公司 currentCompany = ${currentCompany}");
                        },
                      );
                    }),
              ),
            ],
          );
  }

  Widget _buildRight() {
    return Expanded(
      flex: 1,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: TextField(
              controller: _textEditingController,
              decoration: const InputDecoration(hintText: '请输入公司名'),
            ),
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ElevatedButton(
                  onPressed: _insertCompany2,
                  child: const Text('新增公司'),
                ),
              ),
              Text(
                _resultMessage ?? "",
                style: TextStyle(color: Colors.red),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: TextField(
              controller: _textEditingControllerEmployee,
              decoration: const InputDecoration(hintText: '请输入员工姓名'),
            ),
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ElevatedButton(
                  onPressed: _insertEmployee3,
                  child: const Text('新增员工'),
                ),
              ),
              Text(
                _insertEmployeeResultMessage ?? "",
                style: TextStyle(color: Colors.red),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: ElevatedButton(
              onPressed: addEmployeeToCompany2,
              child: const Text('把当前员工添加到当前公司下面'),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _insertCompany2() async {
    try {
      final result = await client.company2.insert(_textEditingController.text);
      print("result = ${result}");
      setState(() {
        _resultMessage = result.toString();
      });
    } catch (e) {
      setState(() {
        _resultMessage = '$e';
      });
    }
  }

  Future<void> _findALLCompany3() async {
    try {
      final result = await client.company2.findAllCompany2();
      print("result = ${result}");
      data.clear();
      data.addAll(result);
      setState(() {});
    } catch (e) {
      setState(() {
        _resultMessage = '$e';
      });
    }
  }

  Future<void> _insertEmployee3() async {
    try {
      final result = await client.employee.insert(_textEditingControllerEmployee.text);
      print("result = ${result}");
      setState(() {
        _insertEmployeeResultMessage = result.toString();
      });
    } catch (e) {
      setState(() {
        _insertEmployeeResultMessage = '$e';
      });
    }
  }

  Future<void> findAllEmployee() async {
    try {
      final result = await client.employee.findAll();
      print("result = ${result}");
      employees.clear();
      employees.addAll(result);
      setState(() {});
    } catch (e) {
      setState(() {});
    }
  }

  Future<void> findEmployee3ByCompanyId() async {
    try {
      final result = await client.company2.findAllEmployeesByCompanyId(currentCompany!.id!);
      print("findEmployee3ByCompanyId result = ${result}");
      employeesInCompany2.clear();
      if (result != null && result.employees != null) {
        employeesInCompany2.addAll(result.employees!);
      }
      setState(() {});
    } catch (e) {
      setState(() {});
    }
  }

  Future<void> addEmployeeToCompany2() async {
    try {
      final result = await client.company2.addEmployeeToCompany2(currentCompany!.id!, currentEmployee!.id!);
      print("result = ${result}");
    } catch (e) {
      print(e);
    }
  }

  Future<void> deleteEmployeeFromCompany2(int employeeId) async {
    try {
      await client.company2.removeEmployeeFromCompany2(employeeId);
      print("deleteEmployeeFromCompany2 ok");
      findEmployee3ByCompanyId();
    } catch (e) {
      print(e);
    }
  }
}
