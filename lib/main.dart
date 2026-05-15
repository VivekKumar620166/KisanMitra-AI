import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/constants/agri_l10n.dart';
import 'core/di/kisan_di.dart';
import 'core/theme/app_theme.dart';
import 'features/crop_advisor/presentation/bloc/crop_advisor_bloc.dart';
import 'features/crop_advisor/presentation/pages/crop_advisor_page.dart';
import 'features/mandi_rates/presentation/pages/mandi_page.dart';
import 'features/npk_planner/presentation/pages/npk_planner_page.dart';

void main() {
  runApp(KisanMitraApp(deps: KisanDependencies.createDefault()));
}

class KisanMitraApp extends StatelessWidget {
  final KisanDependencies deps;

  const KisanMitraApp({super.key, required this.deps});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: deps.advisorBloc),
        BlocProvider.value(value: deps.npkBloc),
        BlocProvider.value(value: deps.mandiBloc),
        BlocProvider.value(value: deps.outboxBloc),
      ],
      child: MaterialApp(
        title: const AgriL10n(AgriLocale.en).appTitle,
        debugShowCheckedModeBanner: false,
        theme: AgriTheme.darkTheme,
        home: const KisanShellPage(),
      ),
    );
  }
}

class KisanShellPage extends StatefulWidget {
  const KisanShellPage({super.key});

  @override
  State<KisanShellPage> createState() => _KisanShellPageState();
}

class _KisanShellPageState extends State<KisanShellPage> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final locale = context.select((CropAdvisorBloc b) => b.state.locale);
    final l10n = AgriL10n(locale);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          DropdownButton<AgriLocale>(
            value: locale,
            underline: const SizedBox.shrink(),
            onChanged: (loc) {
              if (loc != null) context.read<CropAdvisorBloc>().add(LocaleChanged(loc));
            },
            items: AgriLocale.values
                .map((e) => DropdownMenuItem(value: e, child: Text(e.name.toUpperCase())))
                .toList(),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (idx) => setState(() => _tab = idx),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.spa_outlined), label: l10n.tabAdvisor),
          NavigationDestination(icon: const Icon(Icons.calculate_outlined), label: l10n.tabNpk),
          NavigationDestination(icon: const Icon(Icons.storefront_outlined), label: l10n.tabMandi),
        ],
      ),
      body: IndexedStack(
        index: _tab,
        children: const [
          CropAdvisorPage(),
          NpkPlannerPage(),
          MandiPage(),
        ],
      ),
    );
  }
}
