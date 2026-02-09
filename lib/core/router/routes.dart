import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/otp_verification_screen.dart';
import '../../features/auth/presentation/role_selection_screen.dart';
import '../../features/shell/presentation/splash_screen.dart';
import '../../features/shell/presentation/app_shell.dart';
import '../../features/shell/presentation/customer_app_shell.dart';
import '../../features/shell/presentation/admin_app_shell.dart';
import '../../features/shell/presentation/technician_app_shell.dart';
import '../../features/payments/presentation/payment_method_screen.dart';
import '../../features/chat/presentation/chat_screen.dart';
import '../../features/profile/presentation/profile_setup_screen.dart';

final routes = <GoRoute>[
  GoRoute(
    path: '/splash',
    name: 'splash',
    builder: (_, __) => const SplashScreen(),
  ),
  GoRoute(
    path: '/login',
    name: 'login',
    builder: (_, __) => const LoginScreen(),
  ),
  GoRoute(
    path: '/auth/otp',
    name: 'otpVerification',
    builder: (_, __) => const OtpVerificationScreen(),
  ),
  GoRoute(
    path: '/role-select',
    name: 'roleSelect',
    builder: (_, __) => const RoleSelectionScreen(),
  ),
  GoRoute(
    path: '/profile/setup',
    name: 'profileSetup',
    builder: (_, __) => const ProfileSetupScreen(),
  ),
  GoRoute(
    path: '/home',
    name: 'home',
    builder: (_, __) => const CustomerAppShell(initialTab: AppShellTab.home),
  ),
  GoRoute(
    path: '/app/customer',
    name: 'customerApp',
    builder: (_, __) => const CustomerAppShell(initialTab: AppShellTab.home),
  ),
  GoRoute(
    path: '/app/admin',
    name: 'adminApp',
    builder: (_, __) => const AdminAppShell(initialTab: AdminAppTab.dashboard),
  ),
  GoRoute(
    path: '/app/technician',
    name: 'technicianApp',
    builder: (_, __) =>
        const TechnicianAppShell(initialTab: TechnicianAppTab.assigned),
  ),
  GoRoute(
    path: '/admin',
    name: 'adminDashboard',
    builder: (_, __) => const AdminAppShell(initialTab: AdminAppTab.dashboard),
  ),
  GoRoute(
    path: '/technician',
    name: 'technicianHome',
    builder: (_, __) =>
        const TechnicianAppShell(initialTab: TechnicianAppTab.assigned),
  ),
  GoRoute(
    path: '/repairs/create',
    name: 'createRepair',
    builder: (_, __) =>
        const CustomerAppShell(initialTab: AppShellTab.bookRepair),
  ),
  GoRoute(
    path: '/repairs/my',
    name: 'customerRepairs',
    builder: (_, __) => const CustomerAppShell(initialTab: AppShellTab.repairs),
  ),
  GoRoute(path: '/chat', name: 'chat', builder: (_, __) => const ChatScreen()),
  GoRoute(
    path: '/profile',
    name: 'profile',
    builder: (_, __) => const CustomerAppShell(initialTab: AppShellTab.profile),
  ),
  GoRoute(
    path: '/payments/method',
    name: 'paymentMethod',
    builder: (_, __) => const PaymentMethodScreen(),
  ),
];
