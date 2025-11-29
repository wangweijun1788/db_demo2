import 'package:db_demo2_client/db_demo2_client.dart';
import 'package:flutter/material.dart';

import 'main.dart';
class One2oneWidget extends StatefulWidget {
  const One2oneWidget({super.key});

  @override
  State<One2oneWidget> createState() => _One2oneWidgetState();
}

class _One2oneWidgetState extends State<One2oneWidget> {
  final _textEditingController = TextEditingController();
  final _textEditingController2 = TextEditingController();
  final _textEditingforeikey = TextEditingController();
  String? _resultMessage;
  String? _resultMessage2;
  String? _resultMessage4;
  Address? address;
  Address? address2;
  User2? user2;
  User3? user3;
  String? userInfo;

  User4? currentUser4;

  Future<void> insertAddress() async {
    var address = await client.address.insert(_textEditingController.text);
    print("address = ${address}");
    this.address = address;
    setState(() {
      _resultMessage = address.toString();
    });
    insertUser2();
  }

  Future<void> insertUser2() async {
    var user2 = await client.user2.insert(address!.id!);
    print("user2 = $user2");
    this.user2 = user2;
  }

  Future<void> findUser2() async {
    var user2 = await client.user2.findByUserIdIncludeAddress(this.user2!.id!);
    print("findUser2 user2 = $user2");
    userInfo = user2.toString();
    setState(() {
    });
  }

  Future<void> insertAddress2() async {
    var address = await client.address.insert(_textEditingController2.text);
    print("insertAddress2 address = ${address}");
    this.address2 = address;
    setState(() {
      _resultMessage2 = this.address2.toString();
    });
    insertUser3();
  }

  Future<void> insertUser3() async {
    var user3 = await client.user3.insert();
    print("user3 = $user3");
    this.user3 = user3;
  }

  Future<void> updateUser3ofAddress() async {
    var updateUser3 = await client.user3.updateUserAddress(this.user3!.id!, this.address2!.id!);
    print("updateUser3 = $updateUser3");
    // this.user3 = user3;
    var xxxx = await client.user3.findByUserIdIncludeAddress(this.user3!.id!);
    print("xxxx = $xxxx");
  }

  Future<void> insertAddress4() async {
    var address = await client.address.insert(_textEditingforeikey.text);
    print("address = ${address}");
    this.address = address;
    insertUser4();
  }

  Future<void> insertUser4() async {
    User4 u = await client.user4.insert(address!.id!);
    print("u = $u");
    findUser4(u);
  }

  Future<void> findUser4(User4 u ) async {
    final uuuu = await client.user4.findUser4ByIdIncludeAddress(u.id!);
    currentUser4 = uuuu;
    print("findUser4 currentUser4 = $currentUser4");
    setState(() {
      _resultMessage4 = uuuu.toString();
    });
  }

  Future<void> deleteCurrentAddress() async {
    var address = await client.address.delete(this.address!.id!);
    print("delete current address = ${address}");
  }
  Future<void> deleteCurrentUser4() async {
    var uu = await client.user4.deleteUser4ById(currentUser4!.id!);
    print("deleteCurrentUser4 uu = ${uu}");
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("一对一"),
      ),
      body: Column(
        children: [
          Text('user用户, address必选, 所以肯定是先有address, 后有user'),
          buildUserMustAddress(),
          Text('user用户, address可选, 可以更新user用户'),
          buildUserOptionAddress(),
          Text('user用户, address必选(自定义外键名字), 所以肯定是先有address, 后有user'),
          buildUserMustAddressForginkey(),
        ],
      ),
    );
  }

  Column buildUserOptionAddress() {
    return Column(
      children: [
        // 插入一个address, 然后插入一个user
        Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: TextField(
            controller: _textEditingController2,
            decoration: const InputDecoration(hintText: '请输入地址名'),
          ),
        ),
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: ElevatedButton(
                onPressed: insertAddress2,
                child: const Text('新增address, 并新增user(addressId不是必须的)'),
              ),
            ),
            Text(
              _resultMessage2 ?? "",
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),

        // 查询一个user
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: ElevatedButton(
                onPressed: updateUser3ofAddress,
                child: const Text('更新用户的地址'),
              ),
            ),
            Text(
              userInfo ?? "",
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),
      ],
    );
  }

  Column buildUserMustAddress() {
    return Column(
          children: [
            // 插入一个address, 然后插入一个user
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: TextField(
                controller: _textEditingController,
                decoration: const InputDecoration(hintText: '请输入地址名'),
              ),
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: ElevatedButton(
                    onPressed: insertAddress,
                    child: const Text('新增address, 并新增user(需要addressId)'),
                  ),
                ),
                Text(
                  _resultMessage ?? "",
                  style: TextStyle(color: Colors.red),
                ),
              ],
            ),

            // 查询一个user
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: ElevatedButton(
                    onPressed: findUser2,
                    child: const Text('查询当前user'),
                  ),
                ),
                Text(
                  userInfo ?? "",
                  style: TextStyle(color: Colors.red),
                ),
              ],
            ),
          ],
        );
  }

  Column buildUserMustAddressForginkey() {
    return Column(
      children: [
        // 插入一个address, 然后插入一个user
        Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: TextField(
            controller: _textEditingforeikey,
            decoration: const InputDecoration(hintText: '请输入地址名'),
          ),
        ),
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: ElevatedButton(
                onPressed: insertAddress4,
                child: const Text('新增address, 并新增user(需要addressId)'),
              ),
            ),
            Text(
              _resultMessage4 ?? "",
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),

        Row(
          children: [
            ElevatedButton(
              onPressed: deleteCurrentAddress,
              child: const Text('删除当前地址'),
            ),
            ElevatedButton(
              onPressed: deleteCurrentUser4,
              child: const Text('删除当前用户4'),
            )
          ],
        ),
      ],
    );
  }
}
