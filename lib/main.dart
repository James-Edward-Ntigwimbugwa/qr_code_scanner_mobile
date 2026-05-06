import 'package:attendance_qr_scanner/app.dart';
import 'package:attendance_qr_scanner/core/injection/dependency_injection.dart'
    as di;
import 'package:attendance_qr_scanner/shared/providers.dart';
import 'package:attendance_qr_scanner/shared/utilities/helper_methods/device_security_checker.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Dependency injection
  di.setup();

  // Check device security AFTER Firebase init
  final securityChecker = di.getIt<DeviceSecurityChecker>();
  final securityResult = await securityChecker.checkDeviceSecurity();

  // Finally run the app
  if (!securityResult.isSecure) {
    void runApplication() => runApp(multiProvider(child: AppWrapper()));
    runApplication();
  } else {
    runApp(multiProvider(child: AppWrapper()));
  }
}
