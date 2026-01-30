import 'dart:io';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_server/serverpod_auth_server.dart' as auth;
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import 'src/future_calls/mission_check.dart';
import 'src/generated/endpoints.dart';
import 'src/generated/protocol.dart';
import 'src/web/routes/app_config_route.dart';
import 'src/web/routes/root.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod and connect it with your generated code.
  final pod = Serverpod(args, Protocol(), Endpoints());

  // Register Future Calls
  pod.registerFutureCall(MissionCheckFutureCall(), 'missionCheck');

  // Initialize authentication services for the server.
  auth.AuthConfig.set(auth.AuthConfig(
    onUserWillBeCreated: (session, userInfo, method) async {
      print('[AUTH] Creating UserInfo: ${userInfo.userIdentifier}, email: ${userInfo.email}');
      return true; // Approve user creation
    },
    onUserCreated: (session, userInfo) async {
      print('[AUTH] UserInfo created successfully: id=${userInfo.id}, identifier=${userInfo.userIdentifier}');
    },
  ));

  pod.initializeAuthServices(
    tokenManagerBuilders: [
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      EmailIdpConfigFromPasswords(
        sendRegistrationVerificationCode: _sendRegistrationCode,
        sendPasswordResetVerificationCode: _sendPasswordResetCode,
        registrationVerificationCodeGenerator: () => '12345678',
        passwordResetVerificationCodeGenerator: () => '12345678',
      ),
    ],
  );

  // Setup a default page at the web root.
  // ... (existing web code) ...

  // Start the server.
  await pod.start();

  // Schedule the first periodic check (e.g., after 1 minute)
  final session = await pod.createSession();
  try {
    await pod.futureCallWithDelay('missionCheck', null, const Duration(minutes: 1)); // Re-schedule every minute
  } finally {
    await session.close();
  }
}

void _sendRegistrationCode(
  Session session, {
  required String email,
  required UuidValue accountRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) {
  // NOTE: Here you call your mail service to send the verification code to
  // the user. For testing, we will just log the verification code.
  session.log('[EmailIdp] Registration code ($email): $verificationCode');
  print('\n' + '*' * 80);
  print('AUTH BYPASS: Use code 12345678');
  print('ACTUAL CODE for $email: $verificationCode');
  print('*' * 80 + '\n');
}

void _sendPasswordResetCode(
  Session session, {
  required String email,
  required UuidValue passwordResetRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) {
  // NOTE: Here you call your mail service to send the verification code to
  // the user. For testing, we will just log the verification code.
  session.log('[EmailIdp] Password reset code ($email): $verificationCode');
  print('\n[AUTH] Password reset code for $email: $verificationCode\n');
}
