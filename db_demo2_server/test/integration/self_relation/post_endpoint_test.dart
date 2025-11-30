import 'package:test/test.dart';

import '../test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Greeting endpoint', (sessionBuilder, endpoints) {
    test(
      'when calling `hello` with name then returned greeting includes name',
          () async {

            var post = await endpoints.post.createPost(sessionBuilder, 'w1');
            print('post: $post');

            var post2 = await endpoints.post.createPost(sessionBuilder, 'w1');
            print('post2: $post2');

            await endpoints.post.setNext(sessionBuilder, post.id!, post2.id!);

            var posts = await endpoints.post.getAllPosts(sessionBuilder);
            print('posts: $posts');

      },
    );
  });
}

Future<void> insertFindTest(TestEndpoints endpoints, TestSessionBuilder sessionBuilder) async {
  var post = await endpoints.post.createPost(sessionBuilder, 'content 1');
  print('post: $post');

  var posts = await endpoints.post.getAllPosts(sessionBuilder);
  print('posts: $posts');
}
