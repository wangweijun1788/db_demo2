import 'package:flutter/material.dart';

import 'main.dart';
class Company3Employee3ManagerWidget extends StatefulWidget {
  const Company3Employee3ManagerWidget({super.key});

  @override
  State<Company3Employee3ManagerWidget> createState() => _Company3Employee3ManagerWidgetState();
}

class _Company3Employee3ManagerWidgetState extends State<Company3Employee3ManagerWidget> {
  final _textEditingController = TextEditingController();
  String? _resultMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("公司与员工管理"),),
      body: Column(
        children: [
          Text('插入公司(good)'),
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: TextField(
              controller: _textEditingController,
              decoration: const InputDecoration(hintText: '插入公司名'),
            ),
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: ElevatedButton(
                  onPressed: _insertCompany3,
                  child: const Text('Send to Server'),
                ),
              ),
              Text('插入公司'),
            ],
          ),

          Text(_resultMessage ?? "", style: TextStyle(color: Colors.red),),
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
}
