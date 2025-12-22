import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:movie/core/constants/app_hive.dart';
import 'package:movie/core/utils/app_theme.dart';
import 'package:movie/feature/app_section/app_section.dart';
import 'package:movie/feature/auth/login_screen.dart';
import 'package:movie/feature/auth/register_screen.dart';
import 'package:movie/feature/details/view/screens/details_screen.dart';
import 'package:movie/feature/watch_list/cubit/watch_list_cubit.dart';
import 'package:movie/feature/watch_list/data/models/watch_list_item_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

   await Supabase.initialize(
    url: 'https://butyahvnrumkbntqgsrv.supabase.co',
    anonKey:
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ1dHlhaHZucnVta2JudHFnc3J2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjU1OTYzMjksImV4cCI6MjA4MTE3MjMyOX0.0CD3rMJV25FcSxGVNOz4HRSUfNVNKdCJEnxwFE-X6tk'
  );
  await Hive.initFlutter();
  Hive.registerAdapter(WatchListItemModelAdapter());
  await Hive.openBox<WatchListItemModel>(AppHive.watchListBox);
  runApp(const Movie());
}

class Movie extends StatelessWidget {
  const Movie({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => WatchListCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        initialRoute: LoginScreen.routeName,
        routes: {
          LoginScreen.routeName: (_) => const LoginScreen(),
          RegisterScreen.routeName: (_) => const RegisterScreen(),
          App.routeName: (_) => const App(),
          DetailsScreen.routeName: (_) => const DetailsScreen(),
        },
      ),
    );
  }
}
