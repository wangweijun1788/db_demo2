# db_demo2_server

This is the starting point for your Serverpod server.

To run your server, you first need to start Postgres and Redis. It's easiest to do with Docker.

    docker compose up --build --detach

Then you can start the Serverpod server.

    dart bin/main.dart

When you are finished, you can shut down Serverpod with `Ctrl-C`, then stop Postgres and Redis.

    docker compose stop
$ serverpod generate
$ serverpod create-migration

$ dart bin/main.dart --apply-migrations

1 先试一下6个client


flutter devices
Found 2 connected devices:
macOS (desktop) • macos  • darwin-x64     • macOS 15.7.2 24G325 darwin-x64
Chrome (web)    • chrome • web-javascript • Google Chrome 142.0.7444.176

flutter run -d chrome
mac 桌面客户端
flutter run -d macos
android 模拟器
flutter run -d emulator-5554



启动数据库
$ docker compose up --build --detach

停止数据库
$ docker compose stop

删除数据库并删除所有关联数据
$ docker compose down -v

生成代码(包括sql)
serverpod generate

serverpod create-migration

dart bin/main.dart --apply-migrations


