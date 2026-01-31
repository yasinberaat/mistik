import 'package:go_router/go_router.dart';
import '../../core/constants/app_constants.dart';
import '../../views/home/home_view.dart';
import '../../views/fortune/user_questions_view.dart';
import '../../views/fortune/image_capture_view.dart';
import '../../views/fortune/dream_input_view.dart';
import '../../views/fortune/result_view.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: '/user-questions',
        name: 'user-questions',
        builder: (context, state) {
          final fortuneType = state.extra as FortuneType;
          return UserQuestionsView(fortuneType: fortuneType);
        },
      ),
      GoRoute(
        path: '/image-capture',
        name: 'image-capture',
        builder: (context, state) {
          final fortuneType = state.extra as FortuneType;
          return ImageCaptureView(fortuneType: fortuneType);
        },
      ),
      GoRoute(
        path: '/dream-input',
        name: 'dream-input',
        builder: (context, state) => const DreamInputView(),
      ),
      GoRoute(
        path: '/fortune-result',
        name: 'fortune-result',
        builder: (context, state) {
          final fortuneType = state.extra as FortuneType;
          return FortuneResultView(fortuneType: fortuneType);
        },
      ),
    ],
  );
}
