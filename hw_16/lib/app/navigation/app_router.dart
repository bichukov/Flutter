import 'package:go_router/go_router.dart';
import 'package:hw_16/app/navigation/routes/app_routes.dart';
import 'package:hw_16/pages/main_pages.dart';
import 'package:hw_16/pages/homework_one_page.dart';
import 'package:hw_16/pages/homework_two_page.dart';

// Функция, которая создает и настраивает роутер
GoRouter createRouter() {
  // Получаем объект со всеми маршрутами
  final appRoutes = AppRoutes();

  return GoRouter(
    // Стартовый экран - главный
    initialLocation: appRoutes.home.routePath,

    // Список всех маршрутов
    routes: [
      GoRoute(
        // Берем имя и путь из класса HomeRoute
        name: appRoutes.home.routeName,
        path: appRoutes.home.relativePath,

        // Что показать на этом маршруте
        builder: (context, state) {
          return const MainPages();
        },

        // Дочерние маршруты (вложенные)
        routes: [
          // Маршрут для задания 1
          GoRoute(
            name: appRoutes.home.homework1.routeName,
            path: appRoutes.home.homework1.relativePath,
            builder: (context, state) {
              return const HomeworkOnePage();
            },
          ),

          // Маршрут для задания 2
          GoRoute(
            name: appRoutes.home.homework2.routeName,
            path: appRoutes.home.homework2.relativePath,
            builder: (context, state) {
              return const HomeworkTwoPage();
            },
          ),
        ],
      ),
    ],
  );
}