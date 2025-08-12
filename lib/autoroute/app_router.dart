import 'package:auto_route/auto_route.dart';
import 'package:sauter/screens/login_screen.dart';
import 'package:sauter/screens/dashboard_screen.dart';
import 'package:sauter/screens/settings_list_screen.dart';
import 'package:sauter/screens/change_theme_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: LoginRoute.page, initial: true),
    AutoRoute(page: ChangeThemeRoute.page),
    AutoRoute(page: DashboardRoute.page),
    AutoRoute(page: SettingsListRoute.page),
  ];
}
