import 'package:ecommerce_app/core/routes_manager/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/caching/cache_helper.dart';
import 'core/routes_manager/route_generator.dart';
import 'di.dart';

void main()async {

  WidgetsFlutterBinding.ensureInitialized();
 await configureDependencies();
  runApp( MainApp());
}

class MainApp extends StatelessWidget {
   MainApp({super.key});
 CacheHelper cacheHelper=getIt<CacheHelper>();
  @override
  Widget build(BuildContext context) {
    String token=getIt<CacheHelper>().getString("token")??"";
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: child,
        onGenerateRoute: RouteGenerator.getRoute,
        initialRoute: token != null ? Routes.mainRoute: Routes.signInRoute,
      ),
    );
  }
}
