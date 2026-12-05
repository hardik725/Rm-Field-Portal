import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

class AppToast {
  static void _show(
    BuildContext context, {
    required ToastificationType type,
    required String title,
    String? message,
  }) {
    toastification.show(
      context: context,
      type: type,
      style: ToastificationStyle.flat,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      description: message == null ? null : Text(message),
      alignment: Alignment.topCenter,
      autoCloseDuration: const Duration(seconds: 3),
      showProgressBar: true,
      borderRadius: BorderRadius.circular(12),
      dragToClose: true,
    );
  }

  static void success(BuildContext c, String title, [String? msg]) =>
      _show(c, type: ToastificationType.success, title: title, message: msg);

  static void error(BuildContext c, String title, [String? msg]) =>
      _show(c, type: ToastificationType.error, title: title, message: msg);

  static void warning(BuildContext c, String title, [String? msg]) =>
      _show(c, type: ToastificationType.warning, title: title, message: msg);

  static void info(BuildContext c, String title, [String? msg]) =>
      _show(c, type: ToastificationType.info, title: title, message: msg);
}