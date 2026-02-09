import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthUser {
  const AuthUser({required this.uid, required this.phoneNumber});

  final String uid;
  final String phoneNumber;
}

class AuthController {
  const AuthController();

  Stream<AuthUser?> authStateChanges() => const Stream<AuthUser?>.empty();
}

/// UI-only auth controller provider (backend/Firebase-free).
final firebaseAuthProvider = Provider<AuthController>((ref) {
  return const AuthController();
});

/// Stream of auth state changes (placeholder stream).
final authStateChangesProvider = StreamProvider<AuthUser?>((ref) {
  final AuthController auth = ref.watch(firebaseAuthProvider);
  return auth.authStateChanges();
});

/// Current user provider.
final currentUserProvider = Provider<AuthUser?>((ref) {
  return ref
      .watch(authStateChangesProvider)
      .maybeWhen(data: (AuthUser? user) => user, orElse: () => null);
});
