import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rm_field_portal/providers/customer_provider.dart';
import 'package:rm_field_portal/providers/followUp_provider.dart';
import 'package:toastification/toastification.dart';
import './pages/login_page.dart';
import './providers/session_provider.dart';
import './services/database_service.dart';

Future<void> main () async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseService.instance.database;
  runApp(
    MultiProvider(providers: 
    [
      ChangeNotifierProvider(create: (_) => SessionProvider()),
      ChangeNotifierProvider(create: (_) => FollowupProvider()),
      ChangeNotifierProvider(create: (_) => CustomerProvider())
    ],
    child: ToastificationWrapper(child: const MyApp()),)
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFFDB620A)).copyWith(
          primary: const Color(0xFFDB620A),
          secondary: const Color(0xFF053C6D),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFDB620A),
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      title: 'Rm Field Portal',
      home: Scaffold(
        body: LoginScreen(),
      ),
    );
  }

  // This widget is the root of your application.
}