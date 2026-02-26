import 'my_app.dart';
import 'package:flutter/material.dart';
import 'app/navigation/app_router.dart';

final _router = createRouter();
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(MyApp(router: _router));
}

