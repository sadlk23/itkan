import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:my_fridge/design/app_theme.dart';
import 'package:my_fridge/models/inventory.dart';
import 'package:my_fridge/models/recipe.dart';
import 'package:my_fridge/screens/home_screen.dart';
import 'package:my_fridge/screens/intake_screen.dart';
import 'package:my_fridge/screens/recipe_screen.dart';
import 'package:my_fridge/services/inventory_store.dart';
import 'package:my_fridge/widgets/inventory_browser.dart';

class _UxTestStore extends InventoryStore {
  final rows = demoInventory(DateTime.now());
  @override
  List<InventoryBatch> get batches => List.unmodifiable(rows);
  @override
  List<InventoryBatch> get activeBatches =>
      rows.where((b) => b.active).toList();

  @override
  Future<void> add(
    InventoryBatch batch, {
    String source = 'manual',
    String? requestId,
    bool? expectedDemo,
  }) async {
    rows.add(batch);
    notifyListeners();
  }

  @override
  Future<void> update(
    InventoryBatch batch, {
    String source = 'manual',
    String? requestId,
    bool? expectedDemo,
  }) async {
    final i = rows.indexWhere((b) => b.id == batch.id);
    if (i >= 0) {
      rows[i] = batch.copyWith(revision: rows[i].revision + 1);
      notifyListeners();
    }
  }

  @override
  Future<void> consume(
    String id,
    double amount, {
    bool discard = false,
    String source = 'manual',
    String? requestId,
    int? expectedRevision,
    bool? expectedDemo,
  }) async {
    final i = rows.indexWhere((b) => b.id == id);
    if (i >= 0) {
      final b = rows[i];
      rows[i] = b.copyWith(
        quantity: remainingQuantity(b.quantity, amount),
        revision: b.revision + 1,
      );
      notifyListeners();
    }
  }
}

void main() {
  testWidgets('chosung search matches Korean ingredients in InventoryBrowser', (
    tester,
  ) async {
    final store = _UxTestStore();
    addTearDown(store.dispose);

    await tester.pumpWidget(
      MaterialApp(
        theme: FridgeTheme.light,
        home: Scaffold(
          body: InventoryBrowser(store: store, onOpen: (_) {}, onAdd: () {}),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('inventory-search-toggle')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'ㄷㅂ');
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('item-tofu')), findsOneWidget);
    expect(find.byKey(const ValueKey('item-milk')), findsNothing);
  });

  testWidgets('quick action sheet adjusts quantity and supports eat all', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'kitchen_visited': true});
    final store = _UxTestStore();
    addTearDown(store.dispose);

    await tester.pumpWidget(
      MaterialApp(
        theme: FridgeTheme.light,
        home: HomeScreen(store: store),
      ),
    );
    await tester.pumpAndSettle();

    final before = store.activeBatches.firstWhere((b) => b.id == 'tofu').quantity;
    await tester.ensureVisible(find.byKey(const ValueKey('item-tofu')));
    await tester.tap(find.byKey(const ValueKey('item-tofu')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('quick-eat-all')), findsOneWidget);
    expect(find.byKey(const Key('quick-discard-all')), findsOneWidget);
    await tester.tap(find.byKey(const Key('quick-qty-minus')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('quick-qty-save')));
    await tester.pumpAndSettle();

    final after = store.activeBatches.firstWhere((b) => b.id == 'tofu').quantity;
    expect(after, lessThan(before));
  });

  testWidgets('inline recipe servings stepper scales displayed quantities', (
    tester,
  ) async {
    final store = _UxTestStore();
    addTearDown(store.dispose);

    final recipe = Recipe(
      id: 'r1',
      title: '두부조림',
      servings: 1,
      minutes: 15,
      reason: '간단한 반찬',
      ingredients: const [
        RecipeIngredient(name: '두부', quantity: 150, unit: 'g'),
      ],
      steps: const ['굽는다'],
      source: 'demo',
      generatedAt: DateTime(2026, 12, 8),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: FridgeTheme.light,
        home: RecipeScreen(recipe: recipe, store: store),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('150 g'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('recipe-servings-plus')));
    await tester.tap(find.byKey(const Key('recipe-servings-plus')));
    await tester.pumpAndSettle();
    expect(find.text('300 g'), findsOneWidget);
  });

  testWidgets('intake quick staple adds an ingredient in one tap', (
    tester,
  ) async {
    final store = _UxTestStore();
    addTearDown(store.dispose);

    await tester.pumpWidget(
      MaterialApp(
        theme: FridgeTheme.light,
        home: IntakeScreen(store: store),
      ),
    );
    await tester.pumpAndSettle();

    final before = store.activeBatches.length;
    await tester.ensureVisible(find.byKey(const Key('intake-quick-staples')));
    await tester.tap(find.text('계란'));
    await tester.pumpAndSettle();

    expect(store.activeBatches.length, before + 1);
  });
}
