import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_app/services/bookmark_service.dart';
import 'package:news_app/widgets/news_card.dart';
import 'package:news_app/utils/app_colors.dart';

class BookmarksView extends StatefulWidget {
  const BookmarksView({super.key});

  @override
  _BookmarksViewState createState() => _BookmarksViewState();
}

class _BookmarksViewState extends State<BookmarksView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ValueListenableBuilder<List<dynamic>>(
        valueListenable: BookmarkService.bookmarksNotifier,
        builder: (context, bookmarks, _) {
          if (bookmarks.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bookmarks, size: 64, color: AppColors.textHint),
                  SizedBox(height: 16),
                  Text(
                    'No bookmarks yet',
                    style: TextStyle(color: AppColors.textPrimary),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: bookmarks.length,
            itemBuilder: (context, index) {
              final article = bookmarks[index] as dynamic;
              return NewsCard(
                article: article,
                onTap: () => Get.toNamed('/news-detail', arguments: article),
              );
            },
          );
        },
      ),
    );
  }
}
