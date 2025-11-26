import 'package:db_demo2_client/db_demo2_client.dart';
import 'package:flutter/material.dart';

import 'main.dart';

class Company3Employee3ManagerWidget extends StatefulWidget {
  const Company3Employee3ManagerWidget({super.key});

  @override
  State<Company3Employee3ManagerWidget> createState() => _Company3Employee3ManagerWidgetState();
}

class _Company3Employee3ManagerWidgetState extends State<Company3Employee3ManagerWidget> {
  final List<Company3> data = [];
  final List<Employee3> employees = [];
  Company3? currentCompany3;
  final _textEditingController = TextEditingController();
  final _textEditingControllerEmployee = TextEditingController();
  String? _resultMessage;
  String? _insertEmployeeResultMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("公司与员工管理"),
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
            child: Column(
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
                        return ListTile(title: Text('公司id=${item.id}'), subtitle: Text('name=${item.name}'), onTap: (){
                          print("item = ${item}");
                          currentCompany3 = item;
                        },);
                      }),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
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
                      itemCount: employees.length,
                      itemBuilder: (context, index) {
                        final item = employees[index];
                        return ListTile(title: Text('员工id=${item.id}'), subtitle: Text('name=${item.name}, '
                            '公司id=${item.companyId},name=${item.company?.name}'), onTap:
                            (){
                          print("item = ${item}");
                        },);
                      }),
                ),
              ],
            ),
          ),
        ],
      ),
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
                  onPressed: _insertCompany3,
                  child: const Text('新增公司'),
                ),
              ),
              Text(
                _resultMessage ?? "",
                style: TextStyle(color: Colors.red),
              ),
            ],
          ),
          Text("#############################"),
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
        ],
      ),
    );
  }

  Future<void> _insertCompany3() async {
    try {
      final result = await client.company3.insertCompany3(_textEditingController.text);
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
      final result = await client.company3.findAllCompany3();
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
      final result = await client.employee3.insertEmployee3(_textEditingControllerEmployee.text, currentCompany3!.id!);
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

  Future<void> findEmployee3ByCompanyId() async {
    try {
      final result = await client.employee3.findEmployee3ByCompanyId(currentCompany3!.id!);
      print("result = ${result}");
      employees.clear();
      employees.addAll(result);
      setState(() {});
    } catch (e) {
      setState(() {
      });
    }
  }
}
