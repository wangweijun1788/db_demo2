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
  final _textEditingController = TextEditingController();
  String? _resultMessage;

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
                      return Text(data[index].toString());
                    }),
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
            ],
          ),
          Text(
            _resultMessage ?? "",
            style: TextStyle(color: Colors.red),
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
      setState(() {
      });
    } catch (e) {
      setState(() {
        _resultMessage = '$e';
      });
    }
  }
}
