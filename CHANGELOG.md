# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-02-06

### Added
- Initial release of Flutter Feature CRUD Mason brick
- Clean Architecture structure with Data, Domain, and Presentation layers
- BLoC pattern implementation for state management
- Full CRUD operations (Create, Read, Update, Delete)
- Entity and Model generation with field parsing
- Repository interface and implementation
- Use cases for all CRUD operations
- BLoC with events, states, and bloc implementation
- Three UI pages: List, Form (Create/Update), and Detail
- Drift/Moor database integration support
- Type parsing with support for int, double, bool, String, DateTime
- Nullable type support
- JSON serialization in models
- Equatable integration for value comparison
- Error handling with dartz Either type
- Form validation in UI
- Material Design UI components
- Sync functionality option
- Comprehensive documentation and examples
- Pre-generation hook for field parsing
- Automatic code generation support

### Features
- Parses entity fields from command line with type inference
- Generates production-ready code following Flutter best practices
- Supports custom field types with extensible type mapping
- Includes loading states and error handling in UI
- Provides delete confirmation dialogs
- Responsive layouts with Material Design
- Type-safe database operations with Drift
- Immutable state management with Equatable

### Documentation
- Comprehensive README with installation instructions
- Usage examples for common scenarios
- Post-generation setup guide
- Dependency injection setup examples
- Troubleshooting section
- Customization guidelines
- Best practices recommendations

## [Unreleased]

### Planned
- Add remote data source templates
- API integration examples
- Unit test generation
- Widget test generation
- Integration test templates
- Internationalization (i18n) support
- Theme customization options
- Search and filter functionality in list pages
- Pagination support
- Sort functionality
- Export/Import features
- Image field support
- File upload support
- Custom validators
- Advanced form fields (date picker, dropdown, etc.)
- Offline-first architecture with sync
- GraphQL support
- Firebase integration option
- Riverpod state management option
- GetX state management option
