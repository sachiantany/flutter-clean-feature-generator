# Flutter Feature CRUD - Mason Brick

A comprehensive Flutter Clean Architecture + BLoC CRUD feature generator using Mason CLI.

This brick generates a complete, production-ready feature module following Clean Architecture principles with BLoC state management, including:

- 🏗️ **Clean Architecture** structure (Data, Domain, Presentation)
- 🧊 **BLoC Pattern** for state management
- 💾 **Drift/Moor** database integration
- 📱 **CRUD Operations** (Create, Read, Update, Delete)
- 🎨 **Material Design** UI pages (List, Form, Detail)
- ✅ **Type Safety** with null-safety support
- 🧪 **Best Practices** with Equatable, dartz, and more

---

## 📦 Installation

### 1. Install Mason CLI

```bash
dart pub global activate mason_cli
```

### 2. Add the Brick

#### Option A: From Local Path

```bash
mason add flutter_feature_crud --path ./flutter_feature_crud
```

#### Option B: From Git (if hosted)

```bash
mason add flutter_feature_crud --git-url https://github.com/yourusername/flutter_feature_crud
```

---

## 🚀 Usage

### Basic Command

```bash
mason make flutter_feature_crud
```

You will be prompted for:
- **Feature name**: The name of your feature (e.g., `dealers`, `products`, `users`)
- **Entity fields**: Space-separated fields with optional types
- **Use Drift**: Whether to use Drift for database (default: true)
- **Include sync**: Whether to include sync functionality (default: false)

### Field Format

```
fieldName:type fieldName2:type2 fieldName3
```

**Supported Types:**
- `int` or `integer` → `int`
- `double` or `float` → `double`
- `bool` or `boolean` → `bool`
- `string` or `str` → `String` (default if no type specified)
- `datetime` or `date` → `DateTime`
- Add `?` for nullable types (e.g., `email:string?`)

---

## 📖 Examples

### Example 1: Dealers Feature

```bash
mason make flutter_feature_crud \
  --feature_name dealers \
  --fields "id:int dealerCode distributorName isActive:bool" \
  --use_drift true \
  --include_sync false
```

This generates:

```
lib/features/dealers/
├── data/
│   ├── datasources/
│   │   └── dealer_local_data_source.dart
│   ├── models/
│   │   └── dealer_model.dart
│   └── repositories/
│       └── dealer_repository_impl.dart
├── domain/
│   ├── entities/
│   │   └── dealer.dart
│   ├── repositories/
│   │   └── dealer_repository.dart
│   └── usecases/
│       ├── create_dealer.dart
│       ├── delete_dealer.dart
│       ├── get_all_dealer.dart
│       ├── get_dealer.dart
│       └── update_dealer.dart
└── presentation/
    ├── bloc/
    │   ├── dealer_bloc.dart
    │   ├── dealer_event.dart
    │   └── dealer_state.dart
    ├── pages/
    │   ├── dealer_detail_page.dart
    │   ├── dealer_form_page.dart
    │   └── dealer_list_page.dart
    └── widgets/
        └── .gitkeep
```

### Example 2: Products Feature

```bash
mason make flutter_feature_crud \
  --feature_name products \
  --fields "id:int name description price:double stock:int isAvailable:bool createdAt:datetime" \
  --use_drift true \
  --include_sync true
```

### Example 3: Users Feature (Minimal)

```bash
mason make flutter_feature_crud \
  --feature_name users \
  --fields "id:int firstName lastName email" \
  --use_drift true
```

---

## 🏗️ Generated Architecture

### Domain Layer

**Entity** (`domain/entities/{feature}.dart`)
- Immutable data class
- Extends `Equatable` for value comparison
- `copyWith` method for creating modified copies

**Repository Interface** (`domain/repositories/{feature}_repository.dart`)
- Abstract class defining CRUD operations
- Returns `Either<Exception, T>` for error handling
- Optional sync method if enabled

**Use Cases** (`domain/usecases/`)
- Single responsibility per use case
- `Create{Feature}`, `Update{Feature}`, `Delete{Feature}`
- `Get{Feature}`, `GetAll{Feature}s`

### Data Layer

**Model** (`data/models/{feature}_model.dart`)
- Extends entity class
- JSON serialization (`fromJson`, `toJson`)
- Drift integration (`fromCompanion`, `toCompanion`)

**Data Source** (`data/datasources/{feature}_local_data_source.dart`)
- Drift database operations
- Error handling with try-catch
- Type-safe queries

**Repository Implementation** (`data/repositories/{feature}_repository_impl.dart`)
- Implements repository interface
- Converts between models and entities
- Error handling with `Either` type

### Presentation Layer

**BLoC** (`presentation/bloc/`)
- **Events**: User actions (Load, Create, Update, Delete)
- **States**: UI states with status enum (initial, loading, success, error)
- **Bloc**: Business logic and state management

**Pages** (`presentation/pages/`)
- **List Page**: Displays all items with search, refresh, delete
- **Form Page**: Create/update form with validation
- **Detail Page**: Shows item details with edit/delete actions

---

## 🔧 Post-Generation Setup

### 1. Add Dependencies

Add these to your `pubspec.yaml`:

```yaml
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

  # Dependency Injection (recommended)
  get_it: ^7.6.4
  injectable: ^2.3.2

dev_dependencies:
  # Code Generation
  drift_dev: ^2.14.0
  build_runner: ^2.4.6
  injectable_generator: ^2.4.1
```

### 2. Create Drift Table

Add the table definition to your `app_database.dart`:

```dart
// For dealers example:
class DealerTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dealerCode => text()();
  TextColumn get distributorName => text()();
  BoolColumn get isActive => boolean()();
}
```

### 3. Register Dependencies

Using `get_it` and `injectable`:

```dart
// In your injection.dart or di setup:
@module
abstract class DealerModule {
  // Data Source
  @lazySingleton
  DealerLocalDataSource get dealerLocalDataSource =>
      DealerLocalDataSourceImpl(getIt<AppDatabase>());

  // Repository
  @lazySingleton
  DealerRepository get dealerRepository => DealerRepositoryImpl(
        localDataSource: getIt<DealerLocalDataSource>(),
      );

  // Use Cases
  @lazySingleton
  GetAllDealers get getAllDealers => GetAllDealers(getIt<DealerRepository>());

  @lazySingleton
  GetDealer get getDealer => GetDealer(getIt<DealerRepository>());

  @lazySingleton
  CreateDealer get createDealer => CreateDealer(getIt<DealerRepository>());

  @lazySingleton
  UpdateDealer get updateDealer => UpdateDealer(getIt<DealerRepository>());

  @lazySingleton
  DeleteDealer get deleteDealer => DeleteDealer(getIt<DealerRepository>());

  // BLoC
  @injectable
  DealerBloc get dealerBloc => DealerBloc(
        getAllDealers: getIt<GetAllDealers>(),
        getDealer: getIt<GetDealer>(),
        createDealer: getIt<CreateDealer>(),
        updateDealer: getIt<UpdateDealer>(),
        deleteDealer: getIt<DeleteDealer>(),
      );
}
```

### 4. Run Code Generation

```bash
# Generate Drift code
flutter pub run build_runner build --delete-conflicting-outputs

# Or watch mode for development
flutter pub run build_runner watch
```

### 5. Use in Your App

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/dealers/presentation/bloc/dealer_bloc.dart';
import 'features/dealers/presentation/pages/dealer_list_page.dart';

// In your widget tree:
BlocProvider(
  create: (context) => getIt<DealerBloc>(),
  child: const DealerListPage(),
)
```

---

## 🎯 Features

✅ **Clean Architecture**
- Clear separation of concerns
- Testable and maintainable code
- Independent of frameworks and UI

✅ **BLoC Pattern**
- Predictable state management
- Event-driven architecture
- Easy debugging with bloc_observer

✅ **CRUD Operations**
- Create new items
- Read/List all items
- Update existing items
- Delete items with confirmation

✅ **Type Safety**
- Null-safe code generation
- Strong typing for all fields
- Compile-time error detection

✅ **UI Components**
- Material Design components
- Responsive layouts
- Loading states and error handling
- Form validation

✅ **Database Integration**
- Drift/Moor ORM support
- Type-safe queries
- Migration support
- SQLite backend

---

## 🔄 Customization

### Modify Templates

Templates are located in `__brick__/lib/features/{{feature_name.snakeCase}}/`

You can customize:
- UI styling in page templates
- Validation logic in forms
- Error messages
- Default values

### Add New Field Types

Edit `hooks/pre_gen.dart` to add custom type mappings:

```dart
String _getDartType(String type) {
  final typeMap = {
    'int': 'int',
    'double': 'double',
    'bool': 'bool',
    'string': 'String',
    'datetime': 'DateTime',
    'custom': 'YourCustomType', // Add your type
  };
  // ...
}
```

---

## 📝 Best Practices

1. **Always use meaningful feature names** (plural recommended for consistency)
2. **Include an `id:int` field** for proper CRUD operations
3. **Use snake_case for field names** (will be converted automatically)
4. **Run build_runner** after generation to generate Drift code
5. **Register dependencies** properly for dependency injection
6. **Test your generated code** before using in production

---

## 🐛 Troubleshooting

### Build Runner Issues

```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Import Errors

Make sure all dependencies are added to `pubspec.yaml` and run `flutter pub get`.

### Table Not Found

Ensure you've added the table definition to your `AppDatabase` and run `build_runner`.

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

---

## 📄 License

This project is licensed under the MIT License.

---

## 🙏 Acknowledgments

Built with:
- [Mason](https://github.com/felangel/mason) - Template generator
- [flutter_bloc](https://bloclibrary.dev/) - State management
- [Drift](https://drift.simonbinder.eu/) - Database ORM
- [dartz](https://pub.dev/packages/dartz) - Functional programming

---

## 📞 Support

If you have any questions or issues, please:
1. Check the troubleshooting section
2. Open an issue on GitHub
3. Read the [Mason documentation](https://github.com/felangel/mason)

---

**Happy Coding! 🚀**
