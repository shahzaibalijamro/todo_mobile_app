# AI_RULES.md — Personal Coding Guidelines

> These guidelines are extracted from my personal coding style. Follow them on any Flutter project you work on with me.
> Do not deviate from them unless I explicitly ask you to.

---

## 1. Naming Conventions

### Classes
- `PascalCase` for all classes.
- Screens: suffix with `Screen` → `ExploreScreen`, `FavoritesScreen`.
- State classes: prefix with `_`, suffix with `State` → `_ExploreScreenState`.
- Controllers: suffix with `Controller` → `AuthController`, `FavoritesController`.
- Models: descriptive noun, no suffix → `User`, `City`, `Favorite`, `Response`.
- Constant classes: prefix with `App` → `AppColors`, `AppRoutes`, `AppKeys`, `AppIcons`.
- Widgets: descriptive name, no mandatory suffix (but use `BottomSheet`, `Tile`, `Dialog` when it communicates intent).

### Variables and Methods
- `camelCase` for all variables and methods.
- Private class methods: `_camelCase` with an underscore prefix → `_getInitials()`, `_openEditProfileSheet()`, `_saveFavorite()`.
- Do **not** write helper functions inside `build()` as local functions — use private class methods instead.
- Booleans: use `is` or `has` prefix → `isLoading`, `isOffline`, `hasMoreAvailableCities`.
- Controllers referenced in state: use the full class name without the `Controller` suffix → `final ExploreController controller`, **not** `exploreController`.
  - Exception: when multiple controllers are needed in one class, add a distinguishing prefix → `authController`, `favController`, `settingsController`.

### Files
- `snake_case` for all file names → `explore_screen.dart`, `city_model.dart`, `bottom_sheet.dart`.

### Constants
- `static const camelCase` for all constants in constant classes.

```dart
// ✅ Correct
class AppColors {
  static const Color blue = Color(0xFF2F6BFF);
  static const Color primaryText = Color(0xFF0B1B3A);
}

class AppRoutes {
  static const String login = '/login';
}
```

---

## 2. `const`, `final`, and Type Annotations

- Use `const` on every widget, `EdgeInsets`, `Duration`, `BoxDecoration`, `TextStyle`, and similar immutable values wherever Dart allows it. Do not omit `const` to save keystrokes.
- Use `final` for variables that are assigned once → controller references, response variables, decoded JSON.
- Use explicit types when they improve clarity, especially for collections and when the right-hand side does not make the type obvious:
  ```dart
  Map<String, dynamic> body = {'email': email, 'password': password};
  int? statusCode = response.statusCode;
  String? body = response.body;
  ```
- Do **not** pepper `var` everywhere. Use it only when the type is long and already obvious from context.

---

## 3. Colors — Always Use Constants

- **Never** write inline hex values → `const Color(0xFF2F6BFF)` is wrong in widget code.
- **Always** use `AppColors.*` constants → `AppColors.blue`.
- If a color is new and not yet in `AppColors`, add it there first, then reference it.

```dart
// ✅
color: AppColors.blue,

// ❌ — never do this
color: const Color(0xFF2F6BFF),
```

---

## 4. Widget Structure

### StatefulWidget vs StatelessWidget
- Use `StatefulWidget` for any class that owns `dispose()` logic: controllers created with `Get.put`, `TextEditingController`, `FocusNode`, `ScrollController`, `Timer`, or anything that must be explicitly cleaned up.
- Use `StatelessWidget` for reusable display widgets that only receive data as constructor parameters and have no lifecycle responsibilities.
- **Do not** use `StatefulWidget` just to call `setState` — use GetX reactive state for UI updates instead.

### Constructors
- Always declare `const` constructors when the widget is stateless — **except** when the widget holds a non-constant field such as `Get.find<...>()`, in which case remove `const` from the constructor.
- Always include `{super.key}` as the first parameter.
- Required props use `required this.param`. Optional ones are nullable: `this.param`.

```dart
class WeatherTile extends StatelessWidget {
  const WeatherTile({super.key, required this.isLoading, this.city});

  final bool isLoading;
  final City? city;
}
```

### Controller Lookups (`Get.find`)
- **Never** call `Get.find()` inside `build()`.
- Always declare `Get.find<...>()` as a `final` field outside `build()` — in the `State` class for a `StatefulWidget`, or directly on the widget class for a `StatelessWidget` (removing `const` from the constructor if needed).

```dart
// ✅ Correct (even in a StatelessWidget)
class TaskTile extends StatelessWidget {
  TaskTile({super.key, required this.task});

  final TaskController controller = Get.find<TaskController>();
  final Task task;

  @override
  Widget build(BuildContext context) { ... }
}

// ❌ Never do this
@override
Widget build(BuildContext context) {
  final controller = Get.find<TaskController>();
}
```

### Reactive Widgets
- Wrap the **smallest possible subtree** in `Obx()`, not an entire screen's `build` method.
- Extract local variables from reactive state at the top of `Obx`:
  ```dart
  Obx(() {
    final isLoading = controller.isLoadingCities.value;
    final cities = controller.cities;
    // ...
  })
  ```

### Layout
- Prefer `Column` + `SizedBox(height: N)` for vertical spacing over `Padding` wrappers in lists.
- Use `Column(spacing: N, ...)` or `Row(spacing: N, ...)` (Flutter 3.27+) instead of `SizedBox` between children when every gap is the same size.
- Use `Expanded` and `Flexible` to let widgets fill available space; do not hardcode widths unless a fixed size is genuinely required.
- For buttons: `InkWell` wrapping a `Container` with `BoxDecoration`. Do not use `ElevatedButton` or `TextButton` for primary actions — keep them visually custom.

---

## 5. Controllers

### Business Logic & Responsibilities
- Put **as much logic as possible inside Controllers** — validation, model construction, date/time combining, computed stats/getters, persistence, and navigation (`Get.back()`, `Get.offAllNamed()`, etc.).
- Widgets should stay thin: manage only local UI/form inputs (e.g. `TextEditingController`, ephemeral picker values) and pass raw values directly to controller methods.
- Do **not** write action/submission functions inside a widget's `build()` method (e.g., no `void createTask() { ... }` inside `build()`); move that logic to the controller and pass the inputs there.

### Reactive State
- Declare all observable state at the top of the controller class.
- Naming rules: `RxBool isLoading`, `RxList<T> items`, `RxnString errorMsg` (nullable), `Rxn<T>` (nullable object).
- Prefer `RxnString` over `RxString?` for nullable strings.

```dart
class ExploreController extends GetxController {
  RxList<City> cities = <City>[].obs;
  RxBool isLoadingCities = false.obs;
  RxnString errorMsg = RxnString();
  RxBool isOffline = false.obs;
}
```

### Method Signatures
- Async methods that the UI only triggers (no return value needed): `void methodName() async`.
- Async methods where the UI caller needs to react to success/failure: `Future<bool> methodName() async`.
- Use `required` named parameters for every method parameter that is not optional.

```dart
// UI doesn't need to know the result
void fetchRegions() async { ... }

// UI shows a different message based on success/failure
Future<bool> addToFavorite(String cityId, String note) async { ... }
```

### Error Handling
- Always set `isLoading.value = true` at the start of an async method and `false` at the end — including error paths.
- Use a consistent sequence: check `statusCode != null`, then check the specific code.
- Guard against double-fetching with an early return: `if (isLoading.value) return;`.
- Status code 700 is the app's internal code for "no internet". Handle it explicitly in every controller method that calls the API.

---

## 6. API / Service Layer

- Keep HTTP logic in a single dedicated controller (e.g., `ApiController`). All other controllers call it.
- Always check for internet connectivity before making a real request; return a synthetic `Response(statusCode: 700)` when offline.
- Use named parameters on every method: `get(url: ..., requiresToken: true)`.
- Catch all exceptions with a generic `catch (e)` and return a safe fallback response — never let an uncaught exception propagate to the UI.
- Do **not** add `print()` statements. Use proper debugging tools.

---

## 7. Models

- One model class per file for top-level models. Related sub-models can live in the same file if they are always used together.
- Always implement `fromJson` as a factory constructor and `toJson` as an instance method.
- Write a top-level `fromJson` helper function when the caller passes a `Map` directly (avoids `jsonDecode` inside the model).

```dart
User userFromJson(Map<String, dynamic> json) => User.fromJson(json);

class User {
  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'],
    name: json['name'],
  );

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
```

---

## 8. Imports

- Group imports in this order (no blank lines between groups unless the file is long):
  1. `dart:*` packages
  2. `package:flutter/*`
  3. Third-party packages (`get`, `google_fonts`, etc.)
  4. Project imports using `package:` paths
- Use `package:` paths for all project imports — not relative paths. Exception: a relative import is acceptable only when the file being imported is in the same or a parent directory and the absolute path would be unnecessarily long.

```dart
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:my_app/constants/colors.dart';
import 'package:my_app/controllers/auth_controller.dart';
```

---

## 9. Constant Classes

- Collect related constants into static-only classes with no constructor:
  - `AppColors` — all `Color` values
  - `AppRoutes` — route strings
  - `AppKeys` — shared preferences keys
  - `AppIcons` — asset path strings
- Never reference magic strings or numbers directly in widget code. If a value appears more than once, it belongs in a constant class.

---

## 10. Forms and Text Fields

- Always declare and dispose `TextEditingController` and `FocusNode` in `StatefulWidget`.
- Dispose in this order inside `dispose()`: call `super.dispose()` first, then unfocus nodes, then dispose nodes and controllers.
- Always handle `onTapOutside` on every `TextField` to unfocus.
- Use `textInputAction: TextInputAction.next` for all fields except the last one, which gets `TextInputAction.done`.

```dart
@override
void dispose() {
  super.dispose();
  emailFocusNode.unfocus();
  emailFocusNode.dispose();
  emailController.dispose();
}
```

---

## 11. Loading and Empty States

### Skeleton Loading
- Use the `Skeletonizer` package for list items and tiles. Pass `isLoading: true` and dummy/null data to the same widget — do not build a separate skeleton widget.
- For initial full-screen loads, show a fixed count of skeleton tiles (e.g., 5 for a list, 3 for a card grid).

### Empty States
- Every list screen must handle three states explicitly in this order:
  1. **Error / Offline** — icon + title + description + error code badge + retry button.
  2. **Empty** — icon + title + description + contextual action button.
  3. **Data** — the list itself.
- Error code badges use `dmMono` font and the `AppColors.errorBg` / `AppColors.errorText` color pair.

---

## 12. Snackbars

- Always use `Get.rawSnackbar(...)` — never `ScaffoldMessenger` or `Get.snackbar`.
- Standard snackbar pattern:
  ```dart
  Get.rawSnackbar(
    snackPosition: SnackPosition.BOTTOM,
    duration: const Duration(seconds: 3),
    backgroundColor: AppColors.errorBg,  // or AppColors.blue for success
    borderRadius: 12,
    messageText: Text(
      'Your message here',
      style: GoogleFonts.dmSans(
        color: AppColors.errorText,  // or AppColors.white for success
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    ),
    barBlur: 50,
    margin: const EdgeInsets.all(12),
  );
  ```
- Error snackbars: `backgroundColor: AppColors.errorBg`, text `AppColors.errorText`.
- Success snackbars: `backgroundColor: AppColors.blue`, text `AppColors.white`.

---

## 13. Navigation

- Use named routes only → `Get.toNamed(AppRoutes.login)`, `Get.offAllNamed(AppRoutes.main)`.
- Never hardcode route strings at call sites → use `AppRoutes.*` constants.
- Pass arguments as a `Map`: `Get.toNamed(AppRoutes.detailedCity, arguments: {'city': city})`.

---

## 14. Code Readability Rules

- **No `print()` statements.** Not in development, not as debug aids — remove them.
- **No commented-out code blocks.** Delete unused code rather than commenting it out.
- **No dead imports.** Remove any import not referenced in the file.
- **Short `Obx` extractors.** Extract values to named local variables at the top of an `Obx` block rather than chaining `.value` calls inline throughout the widget tree.
- **Validate eagerly, return early.** In controller methods that validate input, check each condition and return early with an error message before making any API call.
- **Meaningful booleans.** Prefer `isSearchViaQuery` over `searchInputController.text.trim() != ''` at the point of use.

---

## 15. When to Extract a Widget

Extract a piece of UI into its own class when:
- The same visual pattern appears in more than one screen (e.g., `WeatherTile`, `FavoriteTile`).
- A widget has its own lifecycle or controller logic that would otherwise clutter the parent.
- A sub-tree is long enough to make the parent's `build` method hard to scan.

Do **not** extract when:
- The UI is used only once and is not logically complex.
- Extracting would require passing many parameters down just to avoid line count.

---

## 16. What NOT to Assume

The following are specific to this project and should **not** be imposed on future projects:
- **State management**: GetX is used here. Use whatever the project already uses.
- **Routing**: named routes via GetX are used here. Adapt to the project's router.
- **Folder structure**: `views/`, `widgets/`, `controllers/`, `models/`, `constants/`, `utils/` is this project's layout. Follow whichever structure the project already has.
- **API layer**: the `ApiController` pattern is specific to this project.
- **Packages**: `google_fonts`, `skeletonizer`, `phosphoricons_flutter`, etc. are this project's choices. Do not add them to other projects uninvited.

---

## Quick Reference Card

| Concern | Rule |
|---|---|
| Colors | Always `AppColors.*`, never inline hex |
| StatefulWidget | Only when `dispose()` is needed |
| `const` | Use on every eligible widget and value (omit on stateless widgets that hold `Get.find`) |
| `Get.find` | Always outside `build()`, even in `StatelessWidget` |
| Business logic | Keep inside Controllers, not inside widgets or `build()` |
| Controller return type | `void` unless UI needs success/failure signal |
| Private helpers | `_method()` class methods, not local functions in `build` |
| Snackbar | `Get.rawSnackbar` only |
| Navigation | `AppRoutes.*` named routes only |
| Print statements | Never |
| Commented-out code | Delete it |
| Import style | `package:` paths, dart first, then flutter, then third-party, then project |
