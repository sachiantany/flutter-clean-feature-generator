# Flutter Feature CRUD - Mason Brick Usage Guide

## Installation

### 1. Add the brick globally (recommended):
```bash
mason add -g flutter_feature_crud --path ~/Dev/mason_bricks/flutter_feature_crud
```

### 2. Verify installation:
```bash
mason list -g
```
You should see:
```
/Users/sachiantany/.mason-cache/global
└── flutter_feature_crud 1.0.0 -> /Users/sachiantany/Dev/mason_bricks/flutter_feature_crud
```

---

## Generate a Feature

### Option 1: Interactive Mode (Recommended for first-time use)
```bash
cd your_flutter_project
mason make flutter_feature_crud
```
Then answer the prompts:
- **Feature name**: `dealers` (or any feature name)
- **Entity fields**: `id:int dealerCode distributorName isActive:bool`
- **Use Drift**: `Yes` or `No`
- **Include sync**: `Yes` or `No`

### Option 2: Command Line with Parameters
```bash
mason make flutter_feature_crud \
  --feature_name dealers \
  --fields "id:int dealerCode distributorName isActive:bool" \
  --use_drift true \
  --include_sync false
```

---

## Field Format Examples

### Basic fields (defaults to String):
```bash
--fields "id:int name email phone"
```
Generated:
- `id` → `int`
- `name` → `String`
- `email` → `String`
- `phone` → `String`

### With nullable types:
```bash
--fields "id:int name email:string? phone:string? avatar:string?"
```

### Various data types:
```bash
--fields "id:int price:double stock:int isActive:bool createdAt:datetime description"
```

### Supported Types:
- `int`, `integer` → `int`
- `double`, `float` → `double`
- `bool`, `boolean` → `bool`
- `string`, `str` → `String` (default if not specified)
- `datetime`, `date` → `DateTime`
- Add `?` suffix for nullable: `email:string?`, `price:double?`

---

## Real-World Examples

### Example 1: Dealers Feature
```bash
mason make flutter_feature_crud \
  --feature_name dealers \
  --fields "id:int dealerCode distributorName email:string? phone:string? isActive:bool createdAt:datetime"
```

### Example 2: Products Feature
```bash
mason make flutter_feature_crud \
  --feature_name products \
  --fields "id:int name description:string? price:double stock:int categoryId:int isAvailable:bool"
```

### Example 3: Users Feature
```bash
mason make flutter_feature_crud \
  --feature_name users \
  --fields "id:int username email password firstName lastName avatar:string? isActive:bool lastLoginAt:datetime?"
```

---

## Generated File Structure

```
lib/
└── features/
    └── dealers/                          # Your feature name
        ├── data/
        │   ├── datasources/
        │   │   └── dealers_local_data_source.dart
        │   ├── models/
        │   │   └── dealers_model.dart
        │   └── repositories/
        │       └── dealers_repository_impl.dart
        ├── domain/
        │   ├── entities/
        │   │   └── dealers.dart
        │   ├── repositories/
        │   │   └── dealers_repository.dart
        │   └── usecases/
        │       ├── create_dealers.dart
        │       ├── update_dealers.dart
        │       ├── delete_dealers.dart
        │       ├── get_dealers.dart
        │       └── get_all_dealers.dart
        └── presentation/
            ├── bloc/
            │   ├── dealers_bloc.dart
            │   ├── dealers_event.dart
            │   └── dealers_state.dart
            ├── pages/
            │   ├── dealers_list_page.dart
            │   ├── dealers_form_page.dart
            │   └── dealers_detail_page.dart
            └── widgets/
                └── .gitkeep
```

---

## Post-Generation Setup

### 1. Add required dependencies to `pubspec.yaml`:
```yaml
dependencies:
  flutter_bloc: ^8.1.3
  equatable: ^2.0.5
  drift: ^2.14.0
  sqlite3_flutter_libs: ^0.5.18
  path_provider: ^2.1.1
  path: ^1.8.3
  dartz: ^0.10.1
  get_it: ^7.6.4
  injectable: ^2.3.2

dev_dependencies:
  drift_dev: ^2.14.0
  build_runner: ^2.4.6
  injectable_generator: ^2.4.1
```

### 2. Create Drift table (in `lib/core/database/tables/dealers_table.dart`):
```dart
import 'package:drift/drift.dart';

class Dealers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get dealerCode => text()();
  TextColumn get distributorName => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}
```

### 3. Update your `AppDatabase` to include the table:
```dart
@DriftDatabase(tables: [Dealers])
class AppDatabase extends _$AppDatabase {
  // ...
}
```

### 4. Run code generation:
```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### 5. Register in Dependency Injection (e.g., GetIt):
```dart
// Data sources
getIt.registerLazySingleton(() => DealersLocalDataSource(getIt()));

// Repositories
getIt.registerLazySingleton<DealersRepository>(
  () => DealersRepositoryImpl(getIt()),
);

// Use cases
getIt.registerLazySingleton(() => CreateDealers(getIt()));
getIt.registerLazySingleton(() => UpdateDealers(getIt()));
getIt.registerLazySingleton(() => DeleteDealers(getIt()));
getIt.registerLazySingleton(() => GetDealers(getIt()));
getIt.registerLazySingleton(() => GetAllDealers(getIt()));

// BLoC
getIt.registerFactory(() => DealersBloc(
  createDealers: getIt(),
  updateDealers: getIt(),
  deleteDealers: getIt(),
  getDealers: getIt(),
  getAllDealers: getIt(),
));
```

### 6. Use in your app:
```dart
// In your routing or main screen
BlocProvider(
  create: (context) => getIt<DealersBloc>(),
  child: DealersListPage(),
)
```

---

## Quick Tips

1. **Feature naming**: Use plural for collection features (dealers, products, users)
2. **Field naming**: Use camelCase (dealerCode, firstName, isActive)
3. **Always include an `id` field**: Most CRUD operations expect it
4. **Test generation first**: Run in a test directory before your actual project
5. **Customize after generation**: The generated code is a starting point - modify as needed

---

## Troubleshooting

### If generation fails:
```bash
# Clear Mason cache
rm -rf ~/.mason-cache

# Re-add the brick
mason add -g flutter_feature_crud --path ~/Dev/mason_bricks/flutter_feature_crud

# Try again
mason make flutter_feature_crud
```

### If you see unprocessed variables (`{{feature_name_snake}}`):
The template file wasn't processed. Check that:
1. You're using the latest version of the brick
2. The `hooks/pre_gen.dart` compiles without errors
3. Mason CLI is updated: `mason upgrade`

### Common Issues:

**Problem**: "Unable to compile hook"
**Solution**: Navigate to `hooks/` directory and run `dart pub get`

**Problem**: Only `.DS_Store` files are created
**Solution**: The template parsing failed. Check for syntax errors in template files.

**Problem**: Generated files have `{{variable}}` syntax
**Solution**: The hook didn't run properly. Verify hook dependencies are installed.

---

## Advanced Usage

### Generating to a specific output directory:
```bash
mason make flutter_feature_crud -o path/to/output/directory
```

### Using with existing features:
If you already have a `lib/features/` directory structure, the brick will add the new feature alongside existing ones.

### Customizing generated code:
After generation, you can modify:
- UI components in `presentation/pages/`
- Business logic in `domain/usecases/`
- Data layer implementations in `data/`

---

## What Gets Generated

### Domain Layer (Business Logic)
- **Entity**: Immutable class with Equatable, copyWith method
- **Repository Interface**: Abstract class defining contracts
- **Use Cases**: 5 separate use cases for each CRUD operation

### Data Layer (Implementation)
- **Model**: Extends entity, includes JSON serialization and Drift integration
- **Local Data Source**: Drift database operations with error handling
- **Repository Implementation**: Implements domain repository with Either type for error handling

### Presentation Layer (UI)
- **BLoC**: Complete state management with events, states, and business logic
- **Pages**:
  - **List Page**: Display all items with refresh and delete
  - **Form Page**: Create/edit with validation
  - **Detail Page**: View single item with actions
- **Widgets**: Placeholder for custom widgets

---

## Features

- ✅ Clean Architecture (3-layer separation)
- ✅ BLoC pattern for state management
- ✅ Full CRUD operations (Create, Read, Update, Delete)
- ✅ Drift/Moor database integration
- ✅ Null-safe code generation
- ✅ Equatable for value comparison
- ✅ Dartz Either for functional error handling
- ✅ Form validation
- ✅ Loading states & error handling
- ✅ Delete confirmation dialogs
- ✅ Material Design UI
- ✅ Optional sync functionality

---

## Contributing

If you find issues or want to improve the brick:
1. Report issues with detailed reproduction steps
2. Submit pull requests with clear descriptions
3. Follow the existing code style
4. Test your changes thoroughly

---

## License

MIT License - See LICENSE file for details

---

## Support

For questions or issues:
1. Check this documentation first
2. Review the generated code examples
3. Check Mason documentation: https://docs.brickhub.dev
4. Report bugs with minimal reproduction steps
