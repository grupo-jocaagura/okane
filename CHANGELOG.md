# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

- [Added] for new features.
- [Changed] for changes in existing functionality.
- [Deprecated] for soon-to-be removed features.
- [Removed] for now removed features.
- [Fixed] for any bug fixes.
- [Security] in case of vulnerabilities.

## Unreleased

### Fixed

- Android BUILD now installs Flutter 3.50.4 and checks the same SDK version
  when verifying artifact provenance (#57).

## [1.13.1] - 2026-12-31

### Changed

- Migrated the app and widget tests to `material_ui`, Jocaagura Archetype 5.4
  and `text_responsive` 1.3. Okane now requires Flutter 3.50 or later (#54).
- Updated the Android build to use Gradle 9.5, Android Gradle Plugin 9.3.1,
  built-in Kotlin and Java 17.
- Registered the bundled Roboto fonts directly, applied Material typography
  to chart labels and used the same Jocaagura app manager across screens.

### Fixed

- Income and expense forms now preserve spaces as you type category names.
  Saving removes only leading and trailing spaces (#52).
- Fixed double text scaling in light and dark themes. Movement totals and
  the footer now expand to fit larger text (#54).
- Long category totals now wrap in the report legend.
- Initialized the responsive layout so notifications have enough space to
  display their messages.

## [1.13.0] - 2026-09-10

### Added

- Added controlled virtual amount input for income and expense forms.
- Added a dedicated virtual numeric keyboard for monetary amounts, preventing
  unsupported characters from being entered through the native keyboard.
- Added formatted amount magnification while editing, preserving Colombian
  accounting presentation with two decimal places.
- Added explicit Android `dev`, `qa`, and `prod` product flavors with isolated
  application identities.
- Added environment-aware Android BUILD resolution using GitHub Environments.
- Added ephemeral Android signing reconstruction with canonical certificate
  and private-key verification.
- Added signed environment-specific Android artifact generation.
- Added SHA-256 artifact integrity verification and internal BUILD provenance.
- Added verified GitHub Artifact persistence with download and content
  re-verification.
- Added final Android App Bundle analysis using a pinned and verified
  `bundletool`.

### Changed

- Separated Android environment identity from `debug` and `release` build
  types.
- Bound Android BUILD execution to the exact authorized source SHA.
- Defined `develop` as the source authority for DEV and QA builds and `master`
  as the source authority for PROD builds.
- Production AAB identity and version metadata are now verified from the
  generated bundle instead of being accepted only by BUILD contract.
- Formalized the repository publication sequence around the independent
  VERIFY, VERSION, BUILD, and PUBLISH boundaries.

### Fixed

- Prevented native keyboard input from interfering with controlled monetary
  amount entry.
- Preserved the entered amount when confirming or dismissing the controlled
  amount editor.
- Ensured Android signing material remains ephemeral and outside repository
  state throughout BUILD.

### Quality

- Certified DEV and QA applications coexisting on the same Android device.
- Certified environment-specific Android signing identities and private-key
  usability.
- Certified signed DEV and QA release APK generation.
- Certified application identity, version metadata, artifact signatures, and
  canonical signers.
- Certified artifact checksums, provenance, source binding, signing binding,
  and immutability.
- Certified GitHub Artifact persistence by downloading and re-verifying the
  uploaded binary, checksum, and provenance manifest.
- Certified PROD BUILD from `master` using the Google Play Upload Key.
- Added structural and manifest-level validation of the final production AAB
  before provenance and persistence.

## [1.12.1] - 2026-09-10

### Added

- Added explicit Android `dev`, `qa`, and `prod` product flavors with isolated
  application identities for non-production environments.
- Added environment-aware Android BUILD resolution using GitHub Environments.
- Added ephemeral Android signing reconstruction and canonical certificate
  verification for DEV, QA, and PROD.
- Added signed environment-specific Android artifact generation.
- Added SHA-256 integrity verification and internal build provenance manifests.
- Added verified GitHub Artifact persistence for certified Android build outputs.

### Changed

- Separated Android environment identity from `debug` and `release` build types.
- Bound Android BUILD execution to the exact authorized source SHA.
- Defined `develop` as the source authority for DEV/QA builds and `master` as
  the source authority for PROD builds.
- Documented the repository VERIFY → VERSION → BUILD → PUBLISH publication
  discipline.

### Quality

- Certified DEV and QA Android identities coexisting on the same device.
- Certified environment-specific signing identities and private-key usability.
- Certified signed DEV and QA release APK generation.
- Certified artifact application identity, version metadata, signature, and
  canonical signer.
- Certified artifact checksum, provenance, source binding, signing binding,
  and immutability.
- Certified persisted GitHub Artifacts by downloading and re-verifying the
  uploaded binary, checksum, and provenance manifest.
- Verified that PROD BUILD fails closed when requested from `develop`.

## [1.12.0] - 2026-08-29

### Added

- Added controlled virtual amount input for income and expense forms.
- Added `VirtualKeyWidget` as an accessible primitive for virtual keyboard actions.
- Added `VirtualAmountKeyboardWidget` for digit-only monetary input.
- Added `AmountMagnifierWidget` with live formatted amount preview.
- Added explicit amount-editing intents and state management in `BlocIncomeForm`.
- Added widget and integration coverage for the complete controlled amount-entry flow.
- Added explicit runtime environment selection through `--dart-define=OKANE_ENV=<dev|qa|prod>`.
- Added reusable read-only Flutter validation for push and pull-request workflows.
- Added configurable pull-request line coverage gate through `COVERAGE_MIN`.
- Added concise GitHub Actions summaries for base validation, tests and coverage.
- Added deterministic manual version preparation through `prepare_version.yaml`.

### Changed

- Updated project dependencies to their latest compatible versions.
- Updated Android Gradle, Android Gradle Plugin and Kotlin tooling for compatibility with the current Flutter SDK.
- Migrated Okane to use the transversal `ProjectorWidget` provided by `jocaaguraarchetype`.
- Changed the local environment implementation to `OkaneEnv extends Env`.
- Amount entry now stores only canonical numeric digits while Okane controls monetary presentation.
- Monetary preview preserves the current Colombian accounting representation with two decimal places.
- `FormLedgerWidget` now resolves `AppManager` from the application context instead of the global composition root.
- Unified pull-request validation for `develop` and `master` using the same reusable base validation authority.
- Separated repository verification from version preparation, artifact generation and publication responsibilities.
- Defined `develop` as the only canonical branch writable by the VERSION workflow.

### Fixed

- Removed `Env` and `ProjectorWidget` symbol collisions introduced by the Archetype dependency upgrade.
- Prevented the native keyboard from interfering with controlled monetary input.
- Preserved amount values when closing and reopening the virtual amount editor.
- Removed duplicated CI validation logic and non-authoritative checks from the previous workflows.

### Quality

- Expanded the automated suite to 97 passing tests.
- Added coverage for amount sanitization, formatting, virtual-key interactions, accessibility semantics and income/expense integration.
- Established a repository coverage gate with a baseline of 40%.
- Certified both PASS and FAIL paths of the coverage gate.
- Added deterministic version monotonicity, CHANGELOG homologation and rerun-idempotency contracts.

## [1.11.0] - 2025-09-28

### Added
- `ReportView` registered in `views.dart` and accesible desde `MyHomeView` mediante el botón **“Informes”**.
- Gráficas en `ReportView`:
    - `PieChartWidget` (gastos por categoría) con `PiePainter`.
    - `BarsChartWidget` (gastos mensuales) con `BarsPainter`.
    - `LegendWidget` para colores por categoría y totales.
    - Render con `CustomPaint` (sin paquetes externos).
- Constantes de UI:
    - Mapa `categoryColors` para paleta consistente.
- Seed de datos para desarrollo:
    - `appManager` en `config.dart` ahora usa `AppEnvironment.dev`.
    - `demoLedgerModel`, `defaultIncomeLedger2024`, `defaultExpenseLedger2024` en `fake_service_w_s_database.dart`.
    - `FakeServiceWSDatabase` inicia con `demoLedgerModel`.

### Changed
- `OkanePageBuilder`: se elimina el título del `AppBar`; queda solo con fondo transparente.
- `LedgerRepositoryImpl`: deserialización simplificada usando `LedgerModel.fromJson` (reemplaza `LedgerModelMapper.fromAnyMap`).

### Fixed
- `BlocIncomeForm.updateBaseCategories`: ahora sugiere categorías correctas según el flag `isIncome`.


## [1.10.0] - 2025-09-24

### Added
- App-wide theming pipeline using `BlocTheme` + `ProviderTheme` + `ServiceTheme`.
- Base `ThemeData` derived from brand seed color (Material 3 `ColorScheme`) with light & dark variants.
- Centralized typography, icon theme and surface/elevation defaults in `app_theme.dart`.
- Integration with `AppManager`/root app to broadcast `ThemeData` reactively (ready for runtime switches).
- Examples in code comments (MD) showing how to consume theme in widgets (buttons, text, surfaces).

### Changed
- Replaced hard-coded colors with theme tokens across UI widgets (AppBar, Scaffold, buttons, text).
- Harmonized paddings and component states to follow the new color scheme.

### Build
- Implements dev mode and release actions.
- No third-party packages added for theming (keeps stack clean).

## [1.9.0] - 2025-09-22

### Fixed
- Store requirements and warnings wording and handling.

## [1.8.0] - 2025-09-20

### Added
- Implemented the `LocalStorage` foundation for persistence.

## [1.7.0] - 2025-06-02

### Added

* Implemented the `ProjectorWidget` to enable responsive scaling based on Figma measurements.
* Created `OkanePageBuilder` to unify responsive layout, loading indicators, error handling, and notifications.
* Finalized `SplashScreenView` for app initialization logic including loading and navigation.
* Completed the main view of the app using `MyHomeView`, now integrated with the app flow.

### Changed

* Enhanced `env.dart` to align with latest environment setup and page architecture.

## [1.6.0] - 2025-06-02

### Added

* Connected the domain `LedgerRepository` to the `LedgerWsGateway` through a new implementation in `ledger_ws_gateway_impl.dart`.
* Implemented a fully functional fake service (`fake_service_w_s_database.dart`) to simulate backend ledger operations.
* Verified complete behavior of the ledger logic including income, expense, and balance updates through integration tests.
* Introduced `AppConfig` setup with robust environment support via `env.dart` and `config.dart` to allow switching between environments (e.g., dev, prod).

### Changed

* Adjusted `my_home_view.dart` to integrate with the current state management and updated app configuration context.
* Refined test scenarios in `bloc_user_ledger_test.dart` to ensure alignment with final service integration.



## [1.5.0] - 2025-06-01

### Added

* Introduced `BlocErrorItem` to handle structured error management within the application.
* Added unit tests for `BlocErrorItem` and improved coverage for `BlocUserLedger`.
* Integrated use cases for financial operations: `add_income_use_case`, `add_expense_usecase`, `get_balance_usecase`, `can_spend_usecase`, `get_ledger_usecase`, and `listen_ledger_usecase`.
* Added `LedgerWsGateway` for websocket communication.
* Created `LedgerRepository` to abstract data access logic from services.
* Added mock implementations of all use cases to facilitate isolated testing.
* Integrated `mocktail` as a testing dependency in `pubspec.yaml`.

### Changed

* Refactored `BlocUserLedger` to align with new domain logic and error handling practices.
* Updated `pubspec.yaml` to include latest versions and `mocktail` dependency.

## [1.2.0] - 2025-03-16

### Added
- Implemented `BlocUserLedger` for managing financial movements.
- Added unit tests for `BlocUserLedger` to ensure correct behavior.
- Created `ErrorItem` to handle error messages related to financial transactions.
- Created `LedgerException` to manage exceptions in financial operations.
- Added `MoneyUtils`, which provides financial and monetary conversion utilities, including the summation of financial movements.

## [1.1.0] - 2025-01-24

### Added
- Created `CONTRIBUTING.md` for the contributors of the Okane app.

## [1.1.0] - 2025-01-24

### Added
- Created `config.dart` and `global_theme` for the initial configuration of the Okane app.
- Added Roboto font files and their usage license to the `assets` directory for use and download.
- Successfully implemented the `jocaaguraarchetype` package for general dependency injection configuration.

### Updated
- Added the `coverage` folder to `.gitignore` to prevent it from being stored in the repository.

## [1.0.1] - 2025-01-22

### Added
- Created `codeql.yml` and `validate_pr.yaml` workflow files to cover the initial actions for the Okane repository.
- Updated the `README` file to include information about the Figma design and the new approach for sharing the repository as open source.
- Added an MIT license file to allow users to copy and use the repository under the respective terms and conditions.

## [1.0.0] - 2025-01-22

### Added
- Initialized the new **Okane** repository with basic configurations to replace the outdated code previously published on the Play Store.
- Set up a public repository to continue using GitHub Actions for workflows and validations.
- Enabled collaboration with the general public through issues and pull requests.
