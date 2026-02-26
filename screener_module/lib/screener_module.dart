import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:screener_module/di/screener_di.dart';
import 'package:screener_module/presentation/bloc/screener_cubit.dart';
import 'package:screener_module/presentation/pages/screener_page.dart';
import 'package:screener_module/routes.dart';

class ScreenerModule extends Module {
  @override
  void binds(Injector i) {
    ScreenerDI.binds(i);
  }

  @override
  void routes(RouteManager r) {
    r.child(
      ScreenerRoutes.root,
      child:
          (context) => BlocProvider(
            create: (_) => Modular.get<ScreenerCubit>(),
            child: const ScreenerPage(),
          ),
    );
  }
}
