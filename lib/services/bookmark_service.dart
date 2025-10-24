import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:news_app/models/news_article.dart';

class BookmarkService {
  static const String _key = 'bookmarks_v1';
  static late SharedPreferences _prefs;

  // Expose a notifier so UI can listen for changes
  static final ValueNotifier<List<NewsArticle>> bookmarksNotifier =
      ValueNotifier([]);

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    final list = _prefs.getStringList(_key) ?? [];
    bookmarksNotifier.value = list
        .map((s) => NewsArticle.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  static List<NewsArticle> getBookmarks() => bookmarksNotifier.value;

  static bool isBookmarked(String? url) {
    if (url == null) return false;
    final list = bookmarksNotifier.value;
    return list.any((a) => a.url == url);
  }

  static Future<void> toggleBookmark(NewsArticle article) async {
    final list = List<NewsArticle>.from(bookmarksNotifier.value);
    if (article.url != null && list.any((a) => a.url == article.url)) {
      // remove
      final newList = list.where((a) => a.url != article.url).toList();
      final encoded = newList.map((a) => jsonEncode(a.toJson())).toList();
      await _prefs.setStringList(_key, encoded);
      bookmarksNotifier.value = newList;
    } else {
      // add
      list.add(article);
      final encoded = list.map((a) => jsonEncode(a.toJson())).toList();
      await _prefs.setStringList(_key, encoded);
      bookmarksNotifier.value = list;
    }
  }
}
