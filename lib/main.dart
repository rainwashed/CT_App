import 'package:ct_app/ct_app/global.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;
import 'package:shadcn_ui/shadcn_ui.dart';

final _router = GoRouter(
  routes: [GoRoute(path: "/", builder: (context, state) => const HomePage())],
);

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ShadApp.router(
      routerConfig: _router,
      theme: ShadThemeData(
        brightness: Brightness.dark,
        colorScheme: const ShadSlateColorScheme.dark(),
        textTheme: ShadTextTheme.fromGoogleFont(GoogleFonts.lato),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Column(
          children: [
            Text("Hello World", style: ShadTheme.of(context).textTheme.h1),
            ShadButton(
              child: Text("Button", style: ShadTheme.of(context).textTheme.p),
              onPressed: () {
                l.d("btn pressed");
              } 
            )
          ],
        ),
      ),
    );
  }
}
