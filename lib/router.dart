import 'package:go_router/go_router.dart';
import 'presentation/pages/prompt_page.dart';
import 'presentation/pages/result_page.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const PromptPageScreen(),
    ),
    GoRoute(
      path: '/result',
      builder: (context, state) => const ResultPage(),
    ),
  ],
);
