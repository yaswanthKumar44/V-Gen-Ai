import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Auth
import '../../features/auth/splash_screen.dart';
import '../../features/auth/onboarding_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/signup_screen.dart';

// Shell
import '../../features/shell/main_scaffold.dart';

// Main tabs
import '../../features/home/home_screen.dart';
import '../../features/home/notifications_screen.dart';
import '../../features/home/upload_preview_screen.dart';
import '../../features/templates/templates_screen.dart';
import '../../features/podcast/podcast_screen.dart';
import '../../features/profile/profile_screen.dart';

// Editor
import '../../features/editor/editor_screen.dart';
import '../../features/editor/refined_timeline_screen.dart';

// AI Tools
import '../../features/ai_tools/ai_tools_panel_screen.dart';
import '../../features/ai_tools/virtual_production_screen.dart';
import '../../features/ai_tools/environment_picker_screen.dart';
import '../../features/ai_tools/segmentation_screen.dart';
import '../../features/ai_tools/captions_screen.dart';
import '../../features/ai_tools/viral_prediction_screen.dart';
import '../../features/ai_tools/font_keyboard_screen.dart';
import '../../features/ai_tools/ai_processing_screen.dart';

// Content
import '../../features/trending/trending_screen.dart';
import '../../features/templates/marketplace_screen.dart';
import '../../features/social/social_post_screen.dart';

// Monetization
import '../../features/monetization/pricing_screen.dart';

// Profile extras
import '../../features/profile/brand_kit_screen.dart';
import '../../features/profile/settings_screen.dart';

// Export
import '../../features/export/export_screen.dart';

// Support
import '../../features/support/help_screen.dart';
import '../../features/support/feedback_screen.dart';
import '../../features/support/success_screen.dart';

final _rootKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _shellKey = GlobalKey<NavigatorState>(debugLabel: 'shell');

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootKey,
  initialLocation: '/splash',
  routes: [
    // ── Auth ────────────────────────────────────────────────────────────────
    GoRoute(path: '/splash',      builder: (c, s) => const SplashScreen()),
    GoRoute(path: '/onboarding',  builder: (c, s) => const OnboardingScreen()),
    GoRoute(path: '/login',       builder: (c, s) => const LoginScreen()),
    GoRoute(path: '/signup',      builder: (c, s) => const SignupScreen()),

    // ── Shell (bottom nav) ───────────────────────────────────────────────────
    StatefulShellRoute.indexedStack(
      parentNavigatorKey: _rootKey,
      builder: (c, s, shell) => MainScaffold(shell: shell),
      branches: [
        StatefulShellBranch(navigatorKey: _shellKey, routes: [
          GoRoute(path: '/home', builder: (c, s) => const HomeScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/templates', builder: (c, s) => const TemplatesScreen()),
        ]),
        StatefulShellBranch(routes: [
          // placeholder – Create button shows bottom sheet
          GoRoute(path: '/create', builder: (c, s) => const SizedBox.shrink()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/podcast', builder: (c, s) => const PodcastScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/profile', builder: (c, s) => const ProfileScreen()),
        ]),
      ],
    ),

    // ── Editor ──────────────────────────────────────────────────────────────
    GoRoute(
      path: '/editor',
      parentNavigatorKey: _rootKey,
      builder: (c, s) => const EditorScreen(),
    ),
    GoRoute(
      path: '/editor/timeline',
      parentNavigatorKey: _rootKey,
      builder: (c, s) => const RefinedTimelineScreen(),
    ),

    // ── AI Tools ────────────────────────────────────────────────────────────
    GoRoute(path: '/ai-tools',   parentNavigatorKey: _rootKey, builder: (c, s) => const AiToolsPanelScreen()),
    GoRoute(path: '/virtual-production', parentNavigatorKey: _rootKey, builder: (c, s) => const VirtualProductionScreen()),
    GoRoute(path: '/environments', parentNavigatorKey: _rootKey, builder: (c, s) => const EnvironmentPickerScreen()),
    GoRoute(path: '/segmentation', parentNavigatorKey: _rootKey, builder: (c, s) => const SegmentationScreen()),
    GoRoute(path: '/captions',   parentNavigatorKey: _rootKey, builder: (c, s) => const CaptionsScreen()),
    GoRoute(path: '/viral',      parentNavigatorKey: _rootKey, builder: (c, s) => const ViralPredictionScreen()),
    GoRoute(path: '/fonts',      parentNavigatorKey: _rootKey, builder: (c, s) => const FontKeyboardScreen()),
    GoRoute(path: '/processing', parentNavigatorKey: _rootKey, builder: (c, s) => const AiProcessingScreen()),

    // ── Content ─────────────────────────────────────────────────────────────
    GoRoute(path: '/trending',   parentNavigatorKey: _rootKey, builder: (c, s) => const TrendingScreen()),
    GoRoute(path: '/marketplace',parentNavigatorKey: _rootKey, builder: (c, s) => const MarketplaceScreen()),
    GoRoute(path: '/social-post',parentNavigatorKey: _rootKey, builder: (c, s) => const SocialPostScreen()),

    // ── Monetization ────────────────────────────────────────────────────────
    GoRoute(path: '/pricing',    parentNavigatorKey: _rootKey, builder: (c, s) => const PricingScreen()),

    // ── Profile extras ──────────────────────────────────────────────────────
    GoRoute(path: '/brand-kit',  parentNavigatorKey: _rootKey, builder: (c, s) => const BrandKitScreen()),
    GoRoute(path: '/settings',   parentNavigatorKey: _rootKey, builder: (c, s) => const SettingsScreen()),

    // ── Export ──────────────────────────────────────────────────────────────
    GoRoute(path: '/export',     parentNavigatorKey: _rootKey, builder: (c, s) => const ExportScreen()),

    // ── Support ─────────────────────────────────────────────────────────────
    GoRoute(path: '/help',       parentNavigatorKey: _rootKey, builder: (c, s) => const HelpScreen()),
    GoRoute(path: '/feedback',   parentNavigatorKey: _rootKey, builder: (c, s) => const FeedbackScreen()),
    GoRoute(path: '/success',    parentNavigatorKey: _rootKey, builder: (c, s) => const SuccessScreen()),

    // ── Home Additions ──────────────────────────────────────────────────────
    GoRoute(path: '/notifications', parentNavigatorKey: _rootKey, builder: (c, s) => const NotificationsScreen()),
    GoRoute(path: '/upload',        parentNavigatorKey: _rootKey, builder: (c, s) => const UploadPreviewScreen()),
  ],
);
