import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'src/data/datasources/picsum_datasource.dart';
import 'src/data/repositories/photo_repository_impl.dart';
import 'src/domain/usecases/get_photos_usecase.dart';
import 'src/presentation/viewmodels/photo_viewmodel.dart';
import 'src/presentation/routes/app_routes.dart';

void main() {
  final dataSource = PicsumDataSource();
  final repository = PhotoRepositoryImpl(dataSource);
  final usecase = GetPhotosUsecase(repository);

  runApp(MyApp(usecase: usecase));
}

class MyApp extends StatelessWidget {
  final GetPhotosUsecase usecase;

  const MyApp({super.key, required this.usecase});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PhotoViewModel(usecase),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Picsum Clean Architecture',
        routes: AppRoutes.routes,
        initialRoute: AppRoutes.landing,
        theme: ThemeData(
          colorSchemeSeed: Colors.deepPurple,
          useMaterial3: true,
        ),
      ),
    );
  }
}
