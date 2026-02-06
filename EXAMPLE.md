# Flutter Feature CRUD - Usage Examples

This document provides comprehensive examples of using the Flutter Feature CRUD mason brick.

## Table of Contents

1. [Basic Example: Dealers Feature](#basic-example-dealers-feature)
2. [Advanced Example: Products with Sync](#advanced-example-products-with-sync)
3. [Complete Setup Guide](#complete-setup-guide)
4. [Dependency Injection Setup](#dependency-injection-setup)
5. [Database Configuration](#database-configuration)
6. [Navigation Integration](#navigation-integration)

---

## Basic Example: Dealers Feature

### Step 1: Generate the Feature

```bash
mason make flutter_feature_crud \
  --feature_name dealers \
  --fields "id:int dealerCode distributorName contactNumber email:string? isActive:bool" \
  --use_drift true \
  --include_sync false
```

### Step 2: Add Drift Table Definition

In your `lib/core/database/tables/dealer_table.dart`:

```dart
import 'package:drift/drift.dart';

class DealerTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dealerCode => text().withLength(min: 1, max: 50)();
  TextColumn get distributorName => text().withLength(min: 1, max: 100)();
  TextColumn get contactNumber => text().withLength(min: 1, max: 20)();
  TextColumn get email => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}
```

### Step 3: Update AppDatabase

In your `lib/core/database/app_database.dart`:

```dart
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'dart:io';

import 'tables/dealer_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  DealerTable,
  // ... other tables
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static LazyDatabase _openConnection() {
    return LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(p.join(dbFolder.path, 'app_database.sqlite'));
      return NativeDatabase(file);
    });
  }
}
```

### Step 4: Run Code Generation

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Step 5: Setup Dependency Injection

In your `lib/core/di/injection.dart`:

```dart
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import '../database/app_database.dart';
import '../../features/dealers/data/datasources/dealer_local_data_source.dart';
import '../../features/dealers/data/repositories/dealer_repository_impl.dart';
import '../../features/dealers/domain/repositories/dealer_repository.dart';
import '../../features/dealers/domain/usecases/create_dealer.dart';
import '../../features/dealers/domain/usecases/delete_dealer.dart';
import '../../features/dealers/domain/usecases/get_all_dealer.dart';
import '../../features/dealers/domain/usecases/get_dealer.dart';
import '../../features/dealers/domain/usecases/update_dealer.dart';
import '../../features/dealers/presentation/bloc/dealer_bloc.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  // Database
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());

  // Dealers Feature
  getIt.registerLazySingleton<DealerLocalDataSource>(
    () => DealerLocalDataSourceImpl(getIt<AppDatabase>()),
  );

  getIt.registerLazySingleton<DealerRepository>(
    () => DealerRepositoryImpl(localDataSource: getIt<DealerLocalDataSource>()),
  );

  getIt.registerLazySingleton(() => GetAllDealers(getIt<DealerRepository>()));
  getIt.registerLazySingleton(() => GetDealer(getIt<DealerRepository>()));
  getIt.registerLazySingleton(() => CreateDealer(getIt<DealerRepository>()));
  getIt.registerLazySingleton(() => UpdateDealer(getIt<DealerRepository>()));
  getIt.registerLazySingleton(() => DeleteDealer(getIt<DealerRepository>()));

  getIt.registerFactory(
    () => DealerBloc(
      getAllDealers: getIt<GetAllDealers>(),
      getDealer: getIt<GetDealer>(),
      createDealer: getIt<CreateDealer>(),
      updateDealer: getIt<UpdateDealer>(),
      deleteDealer: getIt<DeleteDealer>(),
    ),
  );
}
```

### Step 6: Use in Your App

In your `main.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/injection.dart';
import 'features/dealers/presentation/bloc/dealer_bloc.dart';
import 'features/dealers/presentation/pages/dealer_list_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter CRUD Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (context) => getIt<DealerBloc>(),
        child: const DealerListPage(),
      ),
    );
  }
}
```

---

## Advanced Example: Products with Sync

### Step 1: Generate Feature with Sync

```bash
mason make flutter_feature_crud \
  --feature_name products \
  --fields "id:int name description price:double stock:int category sku isAvailable:bool createdAt:datetime updatedAt:datetime" \
  --use_drift true \
  --include_sync true
```

### Step 2: Create Remote Data Source

Create `lib/features/products/data/datasources/product_remote_data_source.dart`:

```dart
import 'package:dio/dio.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getAllProducts();
  Future<ProductModel> getProductById(int id);
  Future<ProductModel> createProduct(ProductModel product);
  Future<ProductModel> updateProduct(ProductModel product);
  Future<void> deleteProduct(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final Dio dio;
  static const String baseUrl = 'https://api.example.com';

  ProductRemoteDataSourceImpl(this.dio);

  @override
  Future<List<ProductModel>> getAllProducts() async {
    try {
      final response = await dio.get('$baseUrl/products');
      final List<dynamic> data = response.data;
      return data.map((json) => ProductModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch products from remote: $e');
    }
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await dio.get('$baseUrl/products/$id');
      return ProductModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to fetch product from remote: $e');
    }
  }

  @override
  Future<ProductModel> createProduct(ProductModel product) async {
    try {
      final response = await dio.post(
        '$baseUrl/products',
        data: product.toJson(),
      );
      return ProductModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create product on remote: $e');
    }
  }

  @override
  Future<ProductModel> updateProduct(ProductModel product) async {
    try {
      final response = await dio.put(
        '$baseUrl/products/${product.id}',
        data: product.toJson(),
      );
      return ProductModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to update product on remote: $e');
    }
  }

  @override
  Future<void> deleteProduct(int id) async {
    try {
      await dio.delete('$baseUrl/products/$id');
    } catch (e) {
      throw Exception('Failed to delete product on remote: $e');
    }
  }
}
```

### Step 3: Update Repository Implementation

Modify the generated `product_repository_impl.dart` to include remote data source:

```dart
import 'package:dartz/dartz.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_data_source.dart';
import '../datasources/product_remote_data_source.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductLocalDataSource localDataSource;
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Exception, List<Product>>> syncProducts() async {
    try {
      // Fetch from remote
      final remoteProducts = await remoteDataSource.getAllProducts();

      // Clear local database
      // TODO: Implement clear method in local data source

      // Insert remote data to local
      for (final product in remoteProducts) {
        await localDataSource.createProduct(product);
      }

      // Return synced data
      final localProducts = await localDataSource.getAllProducts();
      return Right(localProducts);
    } catch (e) {
      return Left(Exception('Failed to sync products: $e'));
    }
  }

  // ... rest of the generated methods remain the same
}
```

### Step 4: Add Sync Button to UI

Update the list page to include a sync button:

```dart
// In dealer_list_page.dart AppBar actions:
actions: [
  IconButton(
    icon: const Icon(Icons.sync),
    onPressed: () {
      context.read<ProductBloc>().add(const SyncProducts());
    },
  ),
  IconButton(
    icon: const Icon(Icons.refresh),
    onPressed: () {
      context.read<ProductBloc>().add(const LoadProducts());
    },
  ),
],
```

---

## Complete Setup Guide

### pubspec.yaml

```yaml
name: your_app_name
description: A Flutter CRUD application
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter

  # State Management
  flutter_bloc: ^8.1.3
  equatable: ^2.0.5

  # Database
  drift: ^2.14.0
  sqlite3_flutter_libs: ^0.5.18
  path_provider: ^2.1.1
  path: ^1.8.3

  # Functional Programming
  dartz: ^0.10.1

  # Dependency Injection
  get_it: ^7.6.4
  injectable: ^2.3.2

  # Networking (for sync features)
  dio: ^5.4.0

  # UI
  cupertino_icons: ^1.0.6

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.1

  # Code Generation
  drift_dev: ^2.14.0
  build_runner: ^2.4.6
  injectable_generator: ^2.4.1

flutter:
  uses-material-design: true
```

### Project Structure

```
lib/
├── core/
│   ├── database/
│   │   ├── app_database.dart
│   │   ├── app_database.g.dart
│   │   └── tables/
│   │       └── dealer_table.dart
│   └── di/
│       ├── injection.dart
│       └── injection.config.dart
├── features/
│   ├── dealers/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── dealer_local_data_source.dart
│   │   │   ├── models/
│   │   │   │   └── dealer_model.dart
│   │   │   └── repositories/
│   │   │       └── dealer_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── dealer.dart
│   │   │   ├── repositories/
│   │   │   │   └── dealer_repository.dart
│   │   │   └── usecases/
│   │   │       ├── create_dealer.dart
│   │   │       ├── delete_dealer.dart
│   │   │       ├── get_all_dealer.dart
│   │   │       ├── get_dealer.dart
│   │   │       └── update_dealer.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── dealer_bloc.dart
│   │       │   ├── dealer_event.dart
│   │       │   └── dealer_state.dart
│   │       ├── pages/
│   │       │   ├── dealer_detail_page.dart
│   │       │   ├── dealer_form_page.dart
│   │       │   └── dealer_list_page.dart
│   │       └── widgets/
│   └── products/
│       └── ... (similar structure)
└── main.dart
```

---

## Navigation Integration

### Using Named Routes

```dart
// lib/core/routes/routes.dart
class AppRoutes {
  static const String dealerList = '/dealers';
  static const String dealerDetail = '/dealers/detail';
  static const String dealerForm = '/dealers/form';

  static const String productList = '/products';
  static const String productDetail = '/products/detail';
  static const String productForm = '/products/form';
}

// lib/core/routes/route_generator.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/dealers/presentation/bloc/dealer_bloc.dart';
import '../../features/dealers/presentation/pages/dealer_list_page.dart';
import '../di/injection.dart';
import 'routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.dealerList:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<DealerBloc>(),
            child: const DealerListPage(),
          ),
        );

      // Add more routes as needed

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}

// In main.dart
MaterialApp(
  onGenerateRoute: RouteGenerator.generateRoute,
  initialRoute: AppRoutes.dealerList,
)
```

---

## Testing Examples

### Unit Test for Use Case

```dart
// test/features/dealers/domain/usecases/get_all_dealers_test.dart
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

@GenerateMocks([DealerRepository])
void main() {
  late GetAllDealers useCase;
  late MockDealerRepository mockRepository;

  setUp(() {
    mockRepository = MockDealerRepository();
    useCase = GetAllDealers(mockRepository);
  });

  test('should get all dealers from repository', () async {
    // Arrange
    final dealers = [
      Dealer(id: 1, dealerCode: 'D001', distributorName: 'Dealer 1', isActive: true),
      Dealer(id: 2, dealerCode: 'D002', distributorName: 'Dealer 2', isActive: true),
    ];
    when(mockRepository.getAllDealers())
        .thenAnswer((_) async => Right(dealers));

    // Act
    final result = await useCase();

    // Assert
    expect(result, Right(dealers));
    verify(mockRepository.getAllDealers());
    verifyNoMoreInteractions(mockRepository);
  });
}
```

### Widget Test for List Page

```dart
// test/features/dealers/presentation/pages/dealer_list_page_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mockito/mockito.dart';

void main() {
  late MockDealerBloc mockBloc;

  setUp(() {
    mockBloc = MockDealerBloc();
  });

  testWidgets('should show loading indicator when state is loading',
      (WidgetTester tester) async {
    // Arrange
    when(mockBloc.state).thenReturn(
      const DealerState(status: DealerStatus.loading),
    );

    // Act
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<DealerBloc>.value(
          value: mockBloc,
          child: const DealerListPage(),
        ),
      ),
    );

    // Assert
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
```

---

## Additional Customizations

### Adding Search Functionality

```dart
// Add to dealer_list_page.dart
String _searchQuery = '';

// In AppBar
AppBar(
  title: TextField(
    decoration: const InputDecoration(
      hintText: 'Search dealers...',
      border: InputBorder.none,
    ),
    onChanged: (value) {
      setState(() {
        _searchQuery = value.toLowerCase();
      });
    },
  ),
),

// Filter in ListView
final filteredDealers = state.dealers
    .where((dealer) =>
        dealer.dealerCode.toLowerCase().contains(_searchQuery) ||
        dealer.distributorName.toLowerCase().contains(_searchQuery))
    .toList();
```

### Adding Pull-to-Refresh

```dart
// Wrap ListView in RefreshIndicator
RefreshIndicator(
  onRefresh: () async {
    context.read<DealerBloc>().add(const LoadDealers());
    await Future.delayed(const Duration(seconds: 1));
  },
  child: ListView.builder(
    // ...
  ),
)
```

---

**For more examples and updates, visit the GitHub repository.**
