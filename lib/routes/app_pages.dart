import 'package:get/get.dart';
import 'package:news_app/bindings/home_binding.dart';
// home_view imported via MainShell; not needed here
import 'package:news_app/views/news_detail_view.dart';
import 'package:news_app/views/splash_view.dart';
import 'package:news_app/views/bookmarks_view.dart';
import 'package:news_app/views/main_shell.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(name: _Paths.SPLASH, page: () => SplashView()),
    GetPage(name: _Paths.HOME, page: () => MainShell(), binding: HomeBinding()),
    GetPage(name: _Paths.BOOKMARKS, page: () => BookmarksView()),
    GetPage(name: _Paths.NEWS_DETAIL, page: () => NewsDetailView()),
  ];
}
