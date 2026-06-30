import 'package:auto_route/auto_route.dart';
import 'package:k99x/auction/auth/presentation/pages/sign_in.dart';
import 'package:k99x/auction/auth/presentation/pages/sign_up.dart';

@MaterialAutoRouter(
  replaceInRouteName: 'Page,Route',
  routes: <AutoRoute>[
    AutoRoute(page: SignInPage),
    AutoRoute(page: SignUpPage),
  ],
)
class $AppRouter {}
