import 'package:hw_16/app/navigation/routes/app_route.dart';
import 'package:hw_16/app/navigation/routes/hw_1_route.dart';
import 'package:hw_16/app/navigation/routes/hw_2_route.dart';

class HomeRoute extends AppRoute {
  static const _routeName = 'home';
  static const _routePath = '/home';

  @override
  String get relativePath => routePath;

  late final homework1 = Homework1Route.child(
    rootRouteName: routeName,
    rootRoutePath: routePath,
  );

  late final homework2 = Homework2Route.child(
    rootRouteName: routeName,
    rootRoutePath: routePath,
  );

  HomeRoute() : super(routeName: _routeName, routePath: _routePath);
}
