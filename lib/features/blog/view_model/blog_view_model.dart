import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_portfolio/features/blog/model/blog_post.dart';

class BlogViewModel extends StateNotifier<AsyncValue<List<BlogPost>>> {
  BlogViewModel() : super(const AsyncValue.loading()) {
    loadBlogPosts();
  }

  Future<void> loadBlogPosts() async {
    try {
      state = const AsyncValue.loading();
      final String response =
          await rootBundle.loadString('assets/data/blog.json');
      final List<dynamic> data = json.decode(response);
      final posts = data.map((json) => BlogPost.fromJson(json)).toList();
      state = AsyncValue.data(posts);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  BlogPost? getPostById(String id) {
    return state.value?.firstWhere((post) => post.id == id);
  }

  List<BlogPost> getRecentPosts({int limit = 4}) {
    final posts = state.value ?? [];
    return posts.take(limit).toList();
  }
}

final blogViewModelProvider =
    StateNotifierProvider<BlogViewModel, AsyncValue<List<BlogPost>>>((ref) {
  return BlogViewModel();
});
