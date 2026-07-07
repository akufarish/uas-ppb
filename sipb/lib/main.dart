import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:sipb/core/di/di.dart';
import 'package:sipb/core/utils/token_manager.dart';
import 'package:sipb/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sipb/features/auth/presentation/screen/login_screen.dart';
import 'package:sipb/features/auth/presentation/screen/register_screen.dart';
import 'package:sipb/features/barang/presentation/cubit/barang_cubit.dart';
import 'package:sipb/features/dashboard/presentation/screen/main_screen.dart';
import 'package:sipb/features/pesanan/presentation/cubit/pesanan_cubit.dart';

void main() async {
  await dotenv.load();

  WidgetsFlutterBinding.ensureInitialized();
  String? token = await TokenManager.getAccessToken();
  Widget screen = LoginScreen();

  if (token != null) {
    screen = MainScreen();
  }
  setup();
  runApp(MainApp(screen: screen));
}

class MainApp extends StatelessWidget {
  final Widget screen;

  const MainApp({super.key, required this.screen});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (BuildContext context) => AuthCubit(getIt()),
        ),
        BlocProvider<BarangCubit>(
          create: (BuildContext context) => BarangCubit(getIt()),
        ),
        BlocProvider<PesananCubit>(
          create: (BuildContext context) => PesananCubit(getIt()),
        ),
      ],
      child: MaterialApp(
        home: screen,
        routes: {
          "login": (context) => LoginScreen(),
          "register": (context) => RegisterScreen(),
          "dashboard": (context) => MainScreen(),
        },
      ),
    );
  }
}
