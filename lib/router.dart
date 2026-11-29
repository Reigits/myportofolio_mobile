import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/experience_form.dart';
import 'package:myportofolio_mobile/screens/experiences_list_screen.dart';
import 'package:myportofolio_mobile/screens/menu.dart';
import 'package:myportofolio_mobile/screens/project_form.dart';
import 'package:myportofolio_mobile/screens/projects_list_screen.dart';

final GoRouter appRouter = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return MyHomePage();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'add-project',
          builder: (BuildContext context, GoRouterState state) {
            return const ProjectFormPage();
          },
        ),
        GoRoute(
          path: 'add-experience',
          builder: (BuildContext context, GoRouterState state) {
            return const ExperienceFormPage();
          },
        ),
        GoRoute(
          path: 'projects',
          builder: (BuildContext context, GoRouterState state) {
            return const ProjectListScreen();
          },
        ),
        GoRoute(
          path: 'experiences',
          builder: (BuildContext context, GoRouterState state) {
            return const ExperienceListScreen();
          },
        ),
      ],
    ),
  ],
);
