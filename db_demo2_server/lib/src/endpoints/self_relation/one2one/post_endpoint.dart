import 'package:serverpod/server.dart';

import '../../../generated/model/self_relation/one2one/post.dart';

class PostEndpoint extends Endpoint {
  /// 创建 Post
  Future<Post> createPost(Session session, String content) async {
    Post post = Post(content: content);
    final inserted = await Post.db.insertRow(session, post);
    return inserted;
  }

  /// 根据 ID 查询
  Future<Post?> getPost(Session session, int id) async {
    final post = await Post.db.findById(session, id);
    return post;
  }

  /// 查询全部
  Future<List<Post>> getAllPosts(Session session) async {
    final posts = await Post.db.find(session);
    return posts;
  }

  /// 更新 Post
  Future<Post> updatePost(Session session, Post post) async {
    final updated = await Post.db.updateRow(session, post);
    return updated;
  }

  /// 删除 Post
  Future<bool> deletePost(Session session, int id) async {
    final deletedCount =
    await Post.db.deleteWhere(session, where: (t) => t.id.equals(id));

    return deletedCount.isNotEmpty;
  }

  /// 将 A.post.next = B
  Future<bool> setNext(Session session, int currentId, int nextId) async {
    final current = await Post.db.findById(session, currentId);
    if (current == null) return false;

    current.nextId = nextId;
    await Post.db.updateRow(session, current);

    return true;
  }

  /// 将 A.post.previous = B
  Future<bool> setPrevious(Session session, int currentId, int previousId) async {
    final current = await Post.db.findById(session, currentId);
    if (current == null) return false;
    current.previous = await Post.db.findById(session, previousId);
    await Post.db.updateRow(session, current);
    return true;
  }
}