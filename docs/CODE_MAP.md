# 잇칸 코드 지도 (CODE_MAP)

기준 커밋 `9be4d4d`. `lib/` 아래 모든 Dart 파일의 클래스·함수와 줄 번호입니다. 링크를 누르면 그 줄로 이동합니다.
저장소 검색이 안 될 때 파일을 찾는 용도로 만든 목록이며, 스크립트로 소스에서 자동 추출했습니다.

## 먼저 볼 것

| 질문 | 답 (파일 · 이름) |
|---|---|
| 앱 진입점 | `lib/main.dart` · `main()` → `runApp(const FridgeApp())` |
| 첫 화면 | `lib/screens/home_screen.dart` · `HomeScreen` (`FridgeApp`의 `FutureBuilder`가 `store.initialize()` 완료 후 표시) |
| 하단 탭 전환 | `HomeScreenState`의 `tab` 변수, `NavigationBar.onDestinationSelected` → `setState(() => tab = i)` |
| 상태관리 | `InventoryStore`·`ShoppingStore` (`ChangeNotifier`, 쓰기 후 `notifyListeners()`) + 화면의 `AnimatedBuilder(animation: store)` / 화면 안 값은 `setState` |
| 재고 저장 | `lib/services/inventory_store.dart` · `sqflite`, DB `my_fridge_v1.db` (테이블 inventory, changes, requests, settings, sessions, receipt_approvals) |
| 장보기·설정 저장 | `lib/services/shopping_store.dart` 등 · `shared_preferences` |
| AI 호출 | `lib/services/ai_service.dart` · `AiService.requestStructured` / `requestStructuredWithImage` (`http` POST → `tool/local_ai_proxy.mjs` → OpenAI Responses API) |
| 사진 Vision 입고 | `IntakeScreen`의 `scanVision()` → `IntakeAiService.parseImage` → `CandidateScreen` |
| 영수증 OCR·가림 | `intake_screen.dart`의 `_readReceipt` (`TextRecognizer`) → `lib/services/receipt_privacy.dart`의 `redactReceipt` → `CandidateScreen.structureReceipt()` |
| 복합 명령 | `AssistantScreen.submit()` → `AssistantService.planMultiStep` → `executePlan(card)` → `service.prepare` · `service.execute(approved: true)` |
| 레시피 추천 | `HomeScreenState.recommend()` → `AiService.recommend` |
| 조리 모드·음성 | `RecipeScreen` `_start` · `_readStep` (`flutter_tts`) · `_apply` → `store.applyCookingUsage` |
| 쇼핑몰 연결 | `ShoppingScreen.chooseMall()` → `searchCoupang()` (`MethodChannel('eatkan/device')`) / `openShoppingPage` (`url_launcher`) |
| Android 네이티브 | [`android/app/src/main/kotlin/com/itkan/my_fridge/MainActivity.kt`](../android/app/src/main/kotlin/com/itkan/my_fridge/MainActivity.kt) · `MethodChannel("eatkan/device")` |

## 파일별 클래스·함수

### [`lib/design/app_theme.dart`](../lib/design/app_theme.dart)


### [`lib/design/food_illustration.dart`](../lib/design/food_illustration.dart)

- **class [`FoodIllustration`](../lib/design/food_illustration.dart#L10)** : `StatelessWidget`
  - 메서드: [`_present()`](../lib/design/food_illustration.dart#L40)

- **class [`_LocalPhoto`](../lib/design/food_illustration.dart#L184)** : `StatefulWidget`
- **class [`_LocalPhotoState`](../lib/design/food_illustration.dart#L200)** : `State<_LocalPhoto>`
  - 메서드: [`didUpdateWidget()`](../lib/design/food_illustration.dart#L210)

- **class [`_CategoryArt`](../lib/design/food_illustration.dart#L248)** : `StatelessWidget`
- **class [`_FoodPainter`](../lib/design/food_illustration.dart#L347)** : `CustomPainter`
  - 메서드: [`paint()`](../lib/design/food_illustration.dart#L351) · [`shouldRepaint()`](../lib/design/food_illustration.dart#L784)

### [`lib/design/fridge_scene.dart`](../lib/design/fridge_scene.dart)

- **class [`FridgeScene`](../lib/design/fridge_scene.dart#L10)** : `StatelessWidget`
- **class [`_Shelf`](../lib/design/fridge_scene.dart#L188)** : `StatelessWidget`
- **class [`FridgeDoor`](../lib/design/fridge_scene.dart#L218)** : `StatefulWidget`
- **class [`_FridgeDoorState`](../lib/design/fridge_scene.dart#L226)** : `State<FridgeDoor>`
  - 메서드: [`_open()`](../lib/design/fridge_scene.dart#L235)

- **class [`_DoorSectionClipper`](../lib/design/fridge_scene.dart#L598)** : `CustomClipper<Rect>`
  - 메서드: [`getClip()`](../lib/design/fridge_scene.dart#L602) · [`shouldReclip()`](../lib/design/fridge_scene.dart#L606)

- **class [`PantryDoor`](../lib/design/fridge_scene.dart#L611)** : `StatefulWidget`
- **class [`_PantryDoorState`](../lib/design/fridge_scene.dart#L618)** : `State<PantryDoor>`
  - 메서드: [`_open()`](../lib/design/fridge_scene.dart#L625)

- **class [`_DoorInterior`](../lib/design/fridge_scene.dart#L778)** : `StatelessWidget`
- **class [`_CabinetDepth`](../lib/design/fridge_scene.dart#L837)** : `CustomPainter`
  - 메서드: [`paint()`](../lib/design/fridge_scene.dart#L842) · [`shouldRepaint()`](../lib/design/fridge_scene.dart#L920)

- **class [`_FlutedOakPainter`](../lib/design/fridge_scene.dart#L924)** : `CustomPainter`
  - 메서드: [`paint()`](../lib/design/fridge_scene.dart#L928) · [`shouldRepaint()`](../lib/design/fridge_scene.dart#L942)

- **class [`_Handle`](../lib/design/fridge_scene.dart#L945)** : `StatelessWidget`

### [`lib/design/ingredient_art_catalog.dart`](../lib/design/ingredient_art_catalog.dart)

- **class [`IngredientArt`](../lib/design/ingredient_art_catalog.dart#L3)**
  - 메서드: [`normalizeAlias()`](../lib/design/ingredient_art_catalog.dart#L118) · [`_unbranded()`](../lib/design/ingredient_art_catalog.dart#L124) · [`resolve()`](../lib/design/ingredient_art_catalog.dart#L215)

### [`lib/design/kitchen_motion.dart`](../lib/design/kitchen_motion.dart)

- **class [`TactilePress`](../lib/design/kitchen_motion.dart#L8)** : `StatefulWidget`
- **class [`_TactilePressState`](../lib/design/kitchen_motion.dart#L26)** : `State<TactilePress>`
  - 메서드: [`_setPressed()`](../lib/design/kitchen_motion.dart#L29)

- **class [`EmeraldGradientButton`](../lib/design/kitchen_motion.dart#L60)** : `StatelessWidget`
- **class [`FreshnessPill`](../lib/design/kitchen_motion.dart#L118)** : `StatelessWidget`
- **class [`AtelierHeroCard`](../lib/design/kitchen_motion.dart#L191)** : `StatelessWidget`
- **class [`GroundShadow`](../lib/design/kitchen_motion.dart#L245)** : `StatelessWidget`
- **class [`_GroundShadowPainter`](../lib/design/kitchen_motion.dart#L261)** : `CustomPainter`
  - 메서드: [`paint()`](../lib/design/kitchen_motion.dart#L268) · [`shouldRepaint()`](../lib/design/kitchen_motion.dart#L294)

### [`lib/design/recipe_ingredient_banner.dart`](../lib/design/recipe_ingredient_banner.dart)

- **class [`RecipeIngredientBanner`](../lib/design/recipe_ingredient_banner.dart#L7)** : `StatelessWidget`
- **class [`_TabletopPainter`](../lib/design/recipe_ingredient_banner.dart#L92)** : `CustomPainter`
  - 메서드: [`paint()`](../lib/design/recipe_ingredient_banner.dart#L96) · [`shouldRepaint()`](../lib/design/recipe_ingredient_banner.dart#L131)

### [`lib/design/storage_interior.dart`](../lib/design/storage_interior.dart)

- **class [`StorageInterior`](../lib/design/storage_interior.dart#L6)** : `StatelessWidget`
- **class [`_CabinetAmbientPainter`](../lib/design/storage_interior.dart#L107)** : `CustomPainter`
  - 메서드: [`paint()`](../lib/design/storage_interior.dart#L119) · [`shouldRepaint()`](../lib/design/storage_interior.dart#L178)

- **class [`GlassShelfLip`](../lib/design/storage_interior.dart#L185)** : `StatelessWidget`

### [`lib/main.dart`](../lib/main.dart)

- 함수 [`main()`](../lib/main.dart#L9)
- **class [`FridgeApp`](../lib/main.dart#L14)** : `StatefulWidget`
- **class [`_FridgeAppState`](../lib/main.dart#L21)** : `State<FridgeApp>`

### [`lib/models/assistant_command.dart`](../lib/models/assistant_command.dart)

- **enum [`AssistantIntent`](../lib/models/assistant_command.dart#L4)**
- **class [`AssistantCommand`](../lib/models/assistant_command.dart#L28)**
  - 메서드: [`withTarget()`](../lib/models/assistant_command.dart#L69) · [`toJson()`](../lib/models/assistant_command.dart#L88)

- **class [`PreparedAssistantAction`](../lib/models/assistant_command.dart#L239)**
- **class [`AssistantMemory`](../lib/models/assistant_command.dart#L262)**
  - 메서드: [`remember()`](../lib/models/assistant_command.dart#L274) · [`syncMode()`](../lib/models/assistant_command.dart#L282) · [`clear()`](../lib/models/assistant_command.dart#L289)

- **class [`AssistantPlanStep`](../lib/models/assistant_command.dart#L303)**
- **class [`AssistantActionPlan`](../lib/models/assistant_command.dart#L314)**

### [`lib/models/inventory.dart`](../lib/models/inventory.dart)

- **enum [`StorageType`](../lib/models/inventory.dart#L3)**
- **enum [`ExpiryStatus`](../lib/models/inventory.dart#L5)**
- **enum [`OpenedStatus`](../lib/models/inventory.dart#L7)**
- **enum [`QuantityMode`](../lib/models/inventory.dart#L9)**
- **enum [`StockLevel`](../lib/models/inventory.dart#L11)**
- **extension [`StorageTypeLabel`](../lib/models/inventory.dart#L13)**
- **extension [`ExpiryStatusLabel`](../lib/models/inventory.dart#L21)**
- **extension [`OpenedStatusLabel`](../lib/models/inventory.dart#L29)**
- **extension [`StockLevelLabel`](../lib/models/inventory.dart#L37)**
- **class [`InventoryBatch`](../lib/models/inventory.dart#L48)**
  - 메서드: [`availableForUseOn()`](../lib/models/inventory.dart#L98) · [`expiryLabel()`](../lib/models/inventory.dart#L118) · [`copyWith()`](../lib/models/inventory.dart#L129) · [`toJson()`](../lib/models/inventory.dart#L179) · [`hasSameSnapshot()`](../lib/models/inventory.dart#L235)

- **class [`InventoryChange`](../lib/models/inventory.dart#L239)**
  - 메서드: [`toJson()`](../lib/models/inventory.dart#L261) · [`withUndone()`](../lib/models/inventory.dart#L273)

- 함수 [`formatQuantity()`](../lib/models/inventory.dart#L310)
- 함수 [`addQuantities()`](../lib/models/inventory.dart#L337)
- 함수 [`remainingQuantity()`](../lib/models/inventory.dart#L351)
- 함수 [`_scaleDecimalByPowerOfTen()`](../lib/models/inventory.dart#L363)
- 함수 [`convertQuantity()`](../lib/models/inventory.dart#L373)
- 함수 [`compareBatchExpiry()`](../lib/models/inventory.dart#L389)

### [`lib/models/recipe.dart`](../lib/models/recipe.dart)

- 함수 [`ingredientKey()`](../lib/models/recipe.dart#L1)
- **class [`RecipeIngredient`](../lib/models/recipe.dart#L7)**
  - 메서드: [`toJson()`](../lib/models/recipe.dart#L19)

- **class [`Recipe`](../lib/models/recipe.dart#L51)**
  - 메서드: [`toJson()`](../lib/models/recipe.dart#L84)

### [`lib/models/shopping.dart`](../lib/models/shopping.dart)

- 함수 [`shoppingKeyFor()`](../lib/models/shopping.dart#L5)
- **class [`ShoppingItem`](../lib/models/shopping.dart#L9)**
- **class [`RecipeShoppingResult`](../lib/models/shopping.dart#L35)**
  - 메서드: [`matches()`](../lib/models/shopping.dart#L46)

- **class [`MealPlan`](../lib/models/shopping.dart#L54)**
  - 메서드: [`toJson()`](../lib/models/shopping.dart#L62)

- **class [`ManualShoppingEntry`](../lib/models/shopping.dart#L76)**
  - 메서드: [`toJson()`](../lib/models/shopping.dart#L85)

### [`lib/screens/assistant_screen.dart`](../lib/screens/assistant_screen.dart)

- **class [`OpenShoppingListIntent`](../lib/screens/assistant_screen.dart#L21)** : `Intent`
- **class [`AssistantScreen`](../lib/screens/assistant_screen.dart#L25)** : `StatefulWidget`
- **class [`_AssistantCard`](../lib/screens/assistant_screen.dart#L45)**
- **class [`_AssistantScreenState`](../lib/screens/assistant_screen.dart#L85)** : `State<AssistantScreen>`
  - 메서드: [`checkRequestContext()`](../lib/screens/assistant_screen.dart#L115) · [`_loadAiMode()`](../lib/screens/assistant_screen.dart#L169) · [`_loadAiStatus()`](../lib/screens/assistant_screen.dart#L183) · [`addCard()`](../lib/screens/assistant_screen.dart#L192) · [`saveDraft()`](../lib/screens/assistant_screen.dart#L238) · [`syncConversation()`](../lib/screens/assistant_screen.dart#L240) · [`rememberReply()`](../lib/screens/assistant_screen.dart#L262) · [`restoreConversation()`](../lib/screens/assistant_screen.dart#L269) · [`compose()`](../lib/screens/assistant_screen.dart#L282) · [`read()`](../lib/screens/assistant_screen.dart#L290) · [`listen()`](../lib/screens/assistant_screen.dart#L302) · [`submit()`](../lib/screens/assistant_screen.dart#L359) · [`dispatch()`](../lib/screens/assistant_screen.dart#L490) · [`execute()`](../lib/screens/assistant_screen.dart#L729) · [`executePlan()`](../lib/screens/assistant_screen.dart#L748) · [`recipeAt()`](../lib/screens/assistant_screen.dart#L1007) · [`askShoppingRecipe()`](../lib/screens/assistant_screen.dart#L1010) · [`recipeShoppingText()`](../lib/screens/assistant_screen.dart#L1026) · [`prepareRecipeShopping()`](../lib/screens/assistant_screen.dart#L1043) · [`addShopping()`](../lib/screens/assistant_screen.dart#L1069) · [`startCooking()`](../lib/screens/assistant_screen.dart#L1127) · [`cooking()`](../lib/screens/assistant_screen.dart#L1183) · [`safely()`](../lib/screens/assistant_screen.dart#L1237) · [`contextSummary()`](../lib/screens/assistant_screen.dart#L1278) · [`conversationOptions()`](../lib/screens/assistant_screen.dart#L1351) · [`_aiStatusPill()`](../lib/screens/assistant_screen.dart#L1799) · [`_planIntentLabel()`](../lib/screens/assistant_screen.dart#L1856) · [`_planActionBadge()`](../lib/screens/assistant_screen.dart#L1871) · [`cardWidget()`](../lib/screens/assistant_screen.dart#L1899)

### [`lib/screens/batch_form.dart`](../lib/screens/batch_form.dart)

- **class [`BatchForm`](../lib/screens/batch_form.dart#L13)** : `StatefulWidget`
- **class [`_BatchFormState`](../lib/screens/batch_form.dart#L35)** : `State<BatchForm>`
  - 메서드: [`requestLeave()`](../lib/screens/batch_form.dart#L78) · [`draftChanged()`](../lib/screens/batch_form.dart#L141) · [`loadDefaultStorage()`](../lib/screens/batch_form.dart#L145) · [`pickPhoto()`](../lib/screens/batch_form.dart#L163) · [`discardDraftPhotos()`](../lib/screens/batch_form.dart#L201) · [`save()`](../lib/screens/batch_form.dart#L553)

- 함수 [`storageLabel()`](../lib/screens/batch_form.dart#L632)
- 함수 [`expiryLabel()`](../lib/screens/batch_form.dart#L637)
- 함수 [`dateText()`](../lib/screens/batch_form.dart#L642)
- 함수 [`quantityText()`](../lib/screens/batch_form.dart#L644)
- 함수 [`dateSourceLabel()`](../lib/screens/batch_form.dart#L647)
- 함수 [`expiryText()`](../lib/screens/batch_form.dart#L654)

### [`lib/screens/capacity_screen.dart`](../lib/screens/capacity_screen.dart)

- **class [`CapacityScreen`](../lib/screens/capacity_screen.dart#L9)** : `StatefulWidget`
- **class [`_CapacityScreenState`](../lib/screens/capacity_screen.dart#L16)** : `State<CapacityScreen>`
  - 메서드: [`_load()`](../lib/screens/capacity_screen.dart#L29) · [`_place()`](../lib/screens/capacity_screen.dart#L45) · [`_number()`](../lib/screens/capacity_screen.dart#L46) · [`_save()`](../lib/screens/capacity_screen.dart#L47) · [`_copy()`](../lib/screens/capacity_screen.dart#L65) · [`_prepareDemo()`](../lib/screens/capacity_screen.dart#L345) · [`_editDimensions()`](../lib/screens/capacity_screen.dart#L391)

### [`lib/screens/guide_screen.dart`](../lib/screens/guide_screen.dart)

- **class [`GuideScreen`](../lib/screens/guide_screen.dart#L7)** : `StatefulWidget`
- **class [`_GuideScreenState`](../lib/screens/guide_screen.dart#L22)** : `State<GuideScreen>`
  - 메서드: [`open()`](../lib/screens/guide_screen.dart#L24) · [`source()`](../lib/screens/guide_screen.dart#L111)

### [`lib/screens/home_screen.dart`](../lib/screens/home_screen.dart)

- **class [`HomeScreen`](../lib/screens/home_screen.dart#L39)** : `StatefulWidget`
- **class [`HomeScreenState`](../lib/screens/home_screen.dart#L47)** : `State<HomeScreen>`
  - 메서드: [`conversationConditions()`](../lib/screens/home_screen.dart#L57) · [`shareRecommendationContext()`](../lib/screens/home_screen.dart#L75) · [`discussRecipe()`](../lib/screens/home_screen.dart#L90) · [`manageCookingPreferences()`](../lib/screens/home_screen.dart#L109) · [`_stamp()`](../lib/screens/home_screen.dart#L160) · [`inventoryChanged()`](../lib/screens/home_screen.dart#L171) · [`resetSelection()`](../lib/screens/home_screen.dart#L188) · [`cleanupRemovedPhotos()`](../lib/screens/home_screen.dart#L204) · [`toggleIngredient()`](../lib/screens/home_screen.dart#L219) · [`enterKitchen()`](../lib/screens/home_screen.dart#L229) · [`refreshAiStatus()`](../lib/screens/home_screen.dart#L264) · [`rescueExpiringItems()`](../lib/screens/home_screen.dart#L269) · [`didChangeAppLifecycleState()`](../lib/screens/home_screen.dart#L377) · [`loadPreferences()`](../lib/screens/home_screen.dart#L384) · [`saveRecipes()`](../lib/screens/home_screen.dart#L426) · [`resumeCooking()`](../lib/screens/home_screen.dart#L438) · [`run()`](../lib/screens/home_screen.dart#L508) · [`fridge()`](../lib/screens/home_screen.dart#L886) · [`add()`](../lib/screens/home_screen.dart#L917) · [`quickActionSheet()`](../lib/screens/home_screen.dart#L924) · [`detail()`](../lib/screens/home_screen.dart#L1236) · [`aiPage()`](../lib/screens/home_screen.dart#L1260) · [`_recipeOverlayPill()`](../lib/screens/home_screen.dart#L1770) · [`reviseRecipe()`](../lib/screens/home_screen.dart#L1796) · [`recommend()`](../lib/screens/home_screen.dart#L1980) · [`missingRecipeIngredients()`](../lib/screens/home_screen.dart#L2038) · [`purchasedIntake()`](../lib/screens/home_screen.dart#L2050) · [`openShoppingList()`](../lib/screens/home_screen.dart#L2089) · [`shoppingPage()`](../lib/screens/home_screen.dart#L2101) · [`openQuickAssistant()`](../lib/screens/home_screen.dart#L2108) · [`showInventorySummary()`](../lib/screens/home_screen.dart#L2114) · [`openPage()`](../lib/screens/home_screen.dart#L2219) · [`_settingsIcon()`](../lib/screens/home_screen.dart#L2222) · [`settings()`](../lib/screens/home_screen.dart#L2233) · [`editAllergies()`](../lib/screens/home_screen.dart#L2496)

- **class [`DetailScreen`](../lib/screens/home_screen.dart#L2535)** : `StatelessWidget`
  - 메서드: [`consume()`](../lib/screens/home_screen.dart#L2921)

- **class [`HistoryScreen`](../lib/screens/home_screen.dart#L2987)** : `StatelessWidget`
- **class [`_DetailFact`](../lib/screens/home_screen.dart#L3051)** : `StatelessWidget`

### [`lib/screens/household_screen.dart`](../lib/screens/household_screen.dart)

- **class [`HouseholdScreen`](../lib/screens/household_screen.dart#L9)** : `StatefulWidget`
- **class [`_HouseholdScreenState`](../lib/screens/household_screen.dart#L16)** : `State<HouseholdScreen>`
  - 메서드: [`_onStoreChanged()`](../lib/screens/household_screen.dart#L26) · [`load()`](../lib/screens/household_screen.dart#L37) · [`run()`](../lib/screens/household_screen.dart#L65) · [`toggle()`](../lib/screens/household_screen.dart#L87) · [`editMembers()`](../lib/screens/household_screen.dart#L117) · [`exportSnapshot()`](../lib/screens/household_screen.dart#L166) · [`importSnapshot()`](../lib/screens/household_screen.dart#L221)

### [`lib/screens/insights_screen.dart`](../lib/screens/insights_screen.dart)

- **class [`ConsumptionTotal`](../lib/screens/insights_screen.dart#L13)**
- 함수 [`calculateConsumption()`](../lib/screens/insights_screen.dart#L20)
- **class [`InsightsScreen`](../lib/screens/insights_screen.dart#L69)** : `StatefulWidget`
- **class [`_InsightsScreenState`](../lib/screens/insights_screen.dart#L77)** : `State<InsightsScreen>`
  - 메서드: [`_invalidateAi()`](../lib/screens/insights_screen.dart#L100) · [`_facts()`](../lib/screens/insights_screen.dart#L120) · [`_explain()`](../lib/screens/insights_screen.dart#L135) · [`_recommend()`](../lib/screens/insights_screen.dart#L161) · [`load()`](../lib/screens/insights_screen.dart#L197) · [`save()`](../lib/screens/insights_screen.dart#L215)

### [`lib/screens/intake_screen.dart`](../lib/screens/intake_screen.dart)

- 함수 [`cleanupIntakePhotos()`](../lib/screens/intake_screen.dart#L27)
- 함수 [`_readReceipt()`](../lib/screens/intake_screen.dart#L38)
  - 메서드: [`Function()`](../lib/screens/intake_screen.dart#L40) · [`recognize()`](../lib/screens/intake_screen.dart#L42)

- 함수 [`_reviewReceipt()`](../lib/screens/intake_screen.dart#L59)
- 함수 [`recoverPendingIntake()`](../lib/screens/intake_screen.dart#L84)
  - 메서드: [`Function()`](../lib/screens/intake_screen.dart#L89)

- 함수 [`_detectVisionMimeType()`](../lib/screens/intake_screen.dart#L212)
- **class [`IntakeScreen`](../lib/screens/intake_screen.dart#L261)** : `StatefulWidget`
- **class [`_IntakeScreenState`](../lib/screens/intake_screen.dart#L275)** : `State<IntakeScreen>`
  - 메서드: [`manual()`](../lib/screens/intake_screen.dart#L290) · [`scan()`](../lib/screens/intake_screen.dart#L322) · [`scanVision()`](../lib/screens/intake_screen.dart#L350) · [`_quickAddStaple()`](../lib/screens/intake_screen.dart#L441) · [`choice()`](../lib/screens/intake_screen.dart#L659)

- 함수 [`receiptCandidates()`](../lib/screens/intake_screen.dart#L792)
- **class [`CandidateScreen`](../lib/screens/intake_screen.dart#L847)** : `StatefulWidget`
- **class [`_CandidateScreenState`](../lib/screens/intake_screen.dart#L876)** : `State<CandidateScreen>`
  - 메서드: [`editCandidate()`](../lib/screens/intake_screen.dart#L932) · [`structureReceipt()`](../lib/screens/intake_screen.dart#L996) · [`save()`](../lib/screens/intake_screen.dart#L1220)

- 함수 [`localIntakeCandidates()`](../lib/screens/intake_screen.dart#L1313)
- **class [`VoiceScreen`](../lib/screens/intake_screen.dart#L1377)** : `StatefulWidget`
- **class [`_VoiceScreenState`](../lib/screens/intake_screen.dart#L1385)** : `State<VoiceScreen>`
  - 메서드: [`listen()`](../lib/screens/intake_screen.dart#L1401) · [`previewLocal()`](../lib/screens/intake_screen.dart#L1447) · [`previewAi()`](../lib/screens/intake_screen.dart#L1480)

### [`lib/screens/order_import_screen.dart`](../lib/screens/order_import_screen.dart)

- **class [`OrderLine`](../lib/screens/order_import_screen.dart#L11)**
  - 메서드: [`toJson()`](../lib/screens/order_import_screen.dart#L25)

- **class [`OrderPreview`](../lib/screens/order_import_screen.dart#L45)**
  - 메서드: [`toJson()`](../lib/screens/order_import_screen.dart#L55)

- 함수 [`parseOrderJson()`](../lib/screens/order_import_screen.dart#L82)
- 함수 [`admittedOrderQuantity()`](../lib/screens/order_import_screen.dart#L155)
- 함수 [`buildOrderAdmission()`](../lib/screens/order_import_screen.dart#L175)
- 함수 [`orderApprovalId()`](../lib/screens/order_import_screen.dart#L227)
- **class [`OrderImportScreen`](../lib/screens/order_import_screen.dart#L233)** : `StatefulWidget`
- **class [`_OrderImportScreenState`](../lib/screens/order_import_screen.dart#L240)** : `State<OrderImportScreen>`
  - 메서드: [`checkMode()`](../lib/screens/order_import_screen.dart#L247) · [`storeChanged()`](../lib/screens/order_import_screen.dart#L253) · [`load()`](../lib/screens/order_import_screen.dart#L270) · [`_saveMutation()`](../lib/screens/order_import_screen.dart#L291) · [`persist()`](../lib/screens/order_import_screen.dart#L312) · [`import()`](../lib/screens/order_import_screen.dart#L323) · [`paste()`](../lib/screens/order_import_screen.dart#L522) · [`edit()`](../lib/screens/order_import_screen.dart#L563) · [`approve()`](../lib/screens/order_import_screen.dart#L659)

### [`lib/screens/recipe_screen.dart`](../lib/screens/recipe_screen.dart)

- **class [`RecipeScreen`](../lib/screens/recipe_screen.dart#L15)** : `StatefulWidget`
- **class [`_RecipeScreenState`](../lib/screens/recipe_screen.dart#L29)** : `State<RecipeScreen>`
  - 메서드: [`_onStoreChanged()`](../lib/screens/recipe_screen.dart#L49) · [`_assistant()`](../lib/screens/recipe_screen.dart#L65) · [`_returnToDetail()`](../lib/screens/recipe_screen.dart#L139) · [`_run()`](../lib/screens/recipe_screen.dart#L159) · [`_session()`](../lib/screens/recipe_screen.dart#L183) · [`_save()`](../lib/screens/recipe_screen.dart#L191) · [`_start()`](../lib/screens/recipe_screen.dart#L204) · [`_move()`](../lib/screens/recipe_screen.dart#L273) · [`_matches()`](../lib/screens/recipe_screen.dart#L294) · [`_batches()`](../lib/screens/recipe_screen.dart#L301) · [`_availability()`](../lib/screens/recipe_screen.dart#L322) · [`_readStep()`](../lib/screens/recipe_screen.dart#L354) · [`_stopReading()`](../lib/screens/recipe_screen.dart#L399) · [`_sendMissing()`](../lib/screens/recipe_screen.dart#L408) · [`_prepareUsage()`](../lib/screens/recipe_screen.dart#L445) · [`_apply()`](../lib/screens/recipe_screen.dart#L484) · [`_end()`](../lib/screens/recipe_screen.dart#L538) · [`_details()`](../lib/screens/recipe_screen.dart#L696) · [`_cooking()`](../lib/screens/recipe_screen.dart#L924) · [`_usage()`](../lib/screens/recipe_screen.dart#L1103)

### [`lib/screens/reminder_settings_screen.dart`](../lib/screens/reminder_settings_screen.dart)

- **class [`ReminderSettingsScreen`](../lib/screens/reminder_settings_screen.dart#L8)** : `StatefulWidget`
- **class [`_ReminderSettingsScreenState`](../lib/screens/reminder_settings_screen.dart#L15)** : `State<ReminderSettingsScreen>`
  - 메서드: [`didChangeAppLifecycleState()`](../lib/screens/reminder_settings_screen.dart#L35) · [`refreshPermission()`](../lib/screens/reminder_settings_screen.dart#L39) · [`load()`](../lib/screens/reminder_settings_screen.dart#L50) · [`save()`](../lib/screens/reminder_settings_screen.dart#L82) · [`saveChange()`](../lib/screens/reminder_settings_screen.dart#L97)

### [`lib/screens/shopping_screen.dart`](../lib/screens/shopping_screen.dart)

- **enum [`_ShoppingMall`](../lib/screens/shopping_screen.dart#L15)**
  - 메서드: [`search()`](../lib/screens/shopping_screen.dart#L23)

- **class [`ShoppingScreen`](../lib/screens/shopping_screen.dart#L38)** : `StatefulWidget`
- **class [`_ShoppingScreenState`](../lib/screens/shopping_screen.dart#L54)** : `State<ShoppingScreen>`
  - 메서드: [`inventoryChanged()`](../lib/screens/shopping_screen.dart#L66) · [`load()`](../lib/screens/shopping_screen.dart#L77) · [`run()`](../lib/screens/shopping_screen.dart#L99) · [`purchaseIntake()`](../lib/screens/shopping_screen.dart#L462) · [`addManual()`](../lib/screens/shopping_screen.dart#L483) · [`chooseMall()`](../lib/screens/shopping_screen.dart#L561) · [`openShoppingPage()`](../lib/screens/shopping_screen.dart#L621) · [`searchCoupang()`](../lib/screens/shopping_screen.dart#L630) · [`linkIntake()`](../lib/screens/shopping_screen.dart#L655)

### [`lib/services/ai_service.dart`](../lib/services/ai_service.dart)

- **class [`AiConnectionStatus`](../lib/services/ai_service.dart#L9)**
- **class [`StorageRescueTip`](../lib/services/ai_service.dart#L31)**
- **class [`ExpiringRescueBrief`](../lib/services/ai_service.dart#L37)**
- **class [`AiService`](../lib/services/ai_service.dart#L50)**
  - 메서드: [`checkConnectionStatus()`](../lib/services/ai_service.dart#L107) · [`requestStructured()`](../lib/services/ai_service.dart#L177) · [`requestStructuredWithImage()`](../lib/services/ai_service.dart#L237) · [`_httpFailureMessage()`](../lib/services/ai_service.dart#L328) · [`rescueExpiring()`](../lib/services/ai_service.dart#L336) · [`_recommendationInventory()`](../lib/services/ai_service.dart#L404) · [`recommend()`](../lib/services/ai_service.dart#L457) · [`_extractPayload()`](../lib/services/ai_service.dart#L660) · [`_allergenTokens()`](../lib/services/ai_service.dart#L754) · [`_canonicalAllergen()`](../lib/services/ai_service.dart#L765) · [`nameMatchesAllergies()`](../lib/services/ai_service.dart#L772) · [`hasDeclaredAllergen()`](../lib/services/ai_service.dart#L800)

### [`lib/services/assistant_service.dart`](../lib/services/assistant_service.dart)

- **class [`AssistantService`](../lib/services/assistant_service.dart#L10)**
  - 메서드: [`selectRecipe()`](../lib/services/assistant_service.dart#L29) · [`nextId()`](../lib/services/assistant_service.dart#L32) · [`isMultiItemIntake()`](../lib/services/assistant_service.dart#L44) · [`_splitMultiStepClauses()`](../lib/services/assistant_service.dart#L88) · [`_actionFamily()`](../lib/services/assistant_service.dart#L119) · [`looksLikeMultiStep()`](../lib/services/assistant_service.dart#L160) · [`_normalizeLocalClause()`](../lib/services/assistant_service.dart#L183) · [`_stepLabel()`](../lib/services/assistant_service.dart#L230) · [`planMultiStep()`](../lib/services/assistant_service.dart#L255) · [`selectBatch()`](../lib/services/assistant_service.dart#L439) · [`startCooking()`](../lib/services/assistant_service.dart#L447) · [`interpret()`](../lib/services/assistant_service.dart#L467) · [`_explicitRecommendationBatches()`](../lib/services/assistant_service.dart#L590) · [`_pendingReply()`](../lib/services/assistant_service.dart#L628) · [`inventoryContext()`](../lib/services/assistant_service.dart#L700) · [`_promptInventory()`](../lib/services/assistant_service.dart#L723) · [`_boundedItems()`](../lib/services/assistant_service.dart#L780) · [`_recentTurns()`](../lib/services/assistant_service.dart#L792) · [`_commandContext()`](../lib/services/assistant_service.dart#L795) · [`_needsHistory()`](../lib/services/assistant_service.dart#L803) · [`_interpretationHistory()`](../lib/services/assistant_service.dart#L808) · [`_recipeContext()`](../lib/services/assistant_service.dart#L839) · [`recommendationConditions()`](../lib/services/assistant_service.dart#L871) · [`_recipeShoppingCommand()`](../lib/services/assistant_service.dart#L952) · [`_mentionedStorage()`](../lib/services/assistant_service.dart#L999) · [`parseLocal()`](../lib/services/assistant_service.dart#L1100) · [`search()`](../lib/services/assistant_service.dart#L1379) · [`expiring()`](../lib/services/assistant_service.dart#L1399) · [`_groundInventoryTarget()`](../lib/services/assistant_service.dart#L1414) · [`_matchingBatches()`](../lib/services/assistant_service.dart#L1457) · [`prepare()`](../lib/services/assistant_service.dart#L1468) · [`execute()`](../lib/services/assistant_service.dart#L1568) · [`coach()`](../lib/services/assistant_service.dart#L1620) · [`converse()`](../lib/services/assistant_service.dart#L1636)

### [`lib/services/capacity_service.dart`](../lib/services/capacity_service.dart)

- **class [`BoxDimensions`](../lib/services/capacity_service.dart#L8)**
  - 메서드: [`toJson()`](../lib/services/capacity_service.dart#L20)

- **class [`PackageMeasurement`](../lib/services/capacity_service.dart#L32)**
  - 메서드: [`matches()`](../lib/services/capacity_service.dart#L53) · [`toJson()`](../lib/services/capacity_service.dart#L61)

- **class [`CapacityEstimate`](../lib/services/capacity_service.dart#L90)**
- 함수 [`estimateCapacity()`](../lib/services/capacity_service.dart#L106)
- **class [`CapacityData`](../lib/services/capacity_service.dart#L136)**
  - 메서드: [`toJson()`](../lib/services/capacity_service.dart#L147)

- **class [`CapacityService`](../lib/services/capacity_service.dart#L171)**
  - 메서드: [`_key()`](../lib/services/capacity_service.dart#L172) · [`load()`](../lib/services/capacity_service.dart#L173) · [`save()`](../lib/services/capacity_service.dart#L182)

### [`lib/services/cooking_preferences.dart`](../lib/services/cooking_preferences.dart)

- **class [`CookingPreferences`](../lib/services/cooking_preferences.dart#L4)**
  - 메서드: [`_key()`](../lib/services/cooking_preferences.dart#L9) · [`load()`](../lib/services/cooking_preferences.dart#L12) · [`save()`](../lib/services/cooking_preferences.dart#L20) · [`clear()`](../lib/services/cooking_preferences.dart#L38)

### [`lib/services/household_service.dart`](../lib/services/household_service.dart)

- **class [`HouseholdSnapshot`](../lib/services/household_service.dart#L6)**
- **class [`HouseholdService`](../lib/services/household_service.dart#L21)**
  - 메서드: [`exportSnapshot()`](../lib/services/household_service.dart#L24) · [`preview()`](../lib/services/household_service.dart#L43) · [`alreadyImported()`](../lib/services/household_service.dart#L165) · [`importApproved()`](../lib/services/household_service.dart#L171)

- 함수 [`_strictDate()`](../lib/services/household_service.dart#L206)

### [`lib/services/ingredient_photo_service.dart`](../lib/services/ingredient_photo_service.dart)

- **class [`IngredientPhotoService`](../lib/services/ingredient_photo_service.dart#L15)**
  - 메서드: [`_folder()`](../lib/services/ingredient_photo_service.dart#L23) · [`pickGallery()`](../lib/services/ingredient_photo_service.dart#L36) · [`importPickedFile()`](../lib/services/ingredient_photo_service.dart#L45) · [`importFile()`](../lib/services/ingredient_photo_service.dart#L91) · [`_writePhoto()`](../lib/services/ingredient_photo_service.dart#L120) · [`resolvePath()`](../lib/services/ingredient_photo_service.dart#L139) · [`deleteDraft()`](../lib/services/ingredient_photo_service.dart#L151) · [`discardUnreferenced()`](../lib/services/ingredient_photo_service.dart#L158)

### [`lib/services/insight_ai_service.dart`](../lib/services/insight_ai_service.dart)

- **class [`InsightAdvice`](../lib/services/insight_ai_service.dart#L5)**
- **class [`InsightAiService`](../lib/services/insight_ai_service.dart#L13)**
  - 메서드: [`explain()`](../lib/services/insight_ai_service.dart#L17)

### [`lib/services/intake_ai_service.dart`](../lib/services/intake_ai_service.dart)

- **class [`IntakeCandidate`](../lib/services/intake_ai_service.dart#L8)**
- **class [`IntakeAiService`](../lib/services/intake_ai_service.dart#L20)**
  - 메서드: [`parse()`](../lib/services/intake_ai_service.dart#L24) · [`parseImage()`](../lib/services/intake_ai_service.dart#L66) · [`_canonicalUnit()`](../lib/services/intake_ai_service.dart#L103) · [`_parseCalendarDate()`](../lib/services/intake_ai_service.dart#L116) · [`decodeVision()`](../lib/services/intake_ai_service.dart#L133) · [`_normalizeWhitespace()`](../lib/services/intake_ai_service.dart#L218) · [`decode()`](../lib/services/intake_ai_service.dart#L221)

### [`lib/services/inventory_store.dart`](../lib/services/inventory_store.dart)

- **class [`DuplicateReceipt`](../lib/services/inventory_store.dart#L11)**
- **class [`InventoryStore`](../lib/services/inventory_store.dart#L18)** : `ChangeNotifier`
  - 메서드: [`_newId()`](../lib/services/inventory_store.dart#L58) · [`referencedPhotoFiles()`](../lib/services/inventory_store.dart#L62) · [`initialize()`](../lib/services/inventory_store.dart#L90) · [`_initialize()`](../lib/services/inventory_store.dart#L92) · [`_createReceiptTable()`](../lib/services/inventory_store.dart#L161) · [`_reload()`](../lib/services/inventory_store.dart#L166) · [`_serial()`](../lib/services/inventory_store.dart#L205) · [`_find()`](../lib/services/inventory_store.dart#L212) · [`_validate()`](../lib/services/inventory_store.dart#L217) · [`_alreadyApplied()`](../lib/services/inventory_store.dart#L240) · [`_write()`](../lib/services/inventory_store.dart#L249) · [`_checkMode()`](../lib/services/inventory_store.dart#L372) · [`add()`](../lib/services/inventory_store.dart#L378) · [`addMany()`](../lib/services/inventory_store.dart#L407) · [`addReceipt()`](../lib/services/inventory_store.dart#L418) · [`_addMany()`](../lib/services/inventory_store.dart#L436) · [`update()`](../lib/services/inventory_store.dart#L472) · [`delete()`](../lib/services/inventory_store.dart#L506) · [`consume()`](../lib/services/inventory_store.dart#L529) · [`_deduct()`](../lib/services/inventory_store.dart#L556) · [`applyUsage()`](../lib/services/inventory_store.dart#L570) · [`_applyUsage()`](../lib/services/inventory_store.dart#L581) · [`saveCookingSession()`](../lib/services/inventory_store.dart#L614) · [`saveCookingSessionIfCurrent()`](../lib/services/inventory_store.dart#L617) · [`_readCookingSession()`](../lib/services/inventory_store.dart#L628) · [`_persistCookingSession()`](../lib/services/inventory_store.dart#L640) · [`applyCookingUsage()`](../lib/services/inventory_store.dart#L673) · [`undo()`](../lib/services/inventory_store.dart#L708) · [`undoMany()`](../lib/services/inventory_store.dart#L760) · [`setDemoMode()`](../lib/services/inventory_store.dart#L835) · [`resetDemo()`](../lib/services/inventory_store.dart#L845) · [`clearAll()`](../lib/services/inventory_store.dart#L897) · [`close()`](../lib/services/inventory_store.dart#L924)

- 함수 [`demoInventory()`](../lib/services/inventory_store.dart#L946)
  - 메서드: [`item()`](../lib/services/inventory_store.dart#L948)

### [`lib/services/pending_image_picker.dart`](../lib/services/pending_image_picker.dart)

- **enum [`IntakePhotoUse`](../lib/services/pending_image_picker.dart#L14)**
- **class [`CandidatePhotoContext`](../lib/services/pending_image_picker.dart#L17)**
  - 메서드: [`toJson()`](../lib/services/pending_image_picker.dart#L36)

- **class [`IntakePhotoRequest`](../lib/services/pending_image_picker.dart#L63)**
  - 메서드: [`toJson()`](../lib/services/pending_image_picker.dart#L120)

- **class [`PendingImagePicker`](../lib/services/pending_image_picker.dart#L145)**
  - 메서드: [`_appIsResumed()`](../lib/services/pending_image_picker.dart#L163) · [`_lostResult()`](../lib/services/pending_image_picker.dart#L167) · [`_ownedPickerFile()`](../lib/services/pending_image_picker.dart#L187) · [`_deleteReturnedFile()`](../lib/services/pending_image_picker.dart#L214) · [`select()`](../lib/services/pending_image_picker.dart#L232) · [`recover()`](../lib/services/pending_image_picker.dart#L299)

### [`lib/services/receipt_privacy.dart`](../lib/services/receipt_privacy.dart)

- 함수 [`receiptFingerprint()`](../lib/services/receipt_privacy.dart#L6)
- 함수 [`redactReceipt()`](../lib/services/receipt_privacy.dart#L34)

### [`lib/services/reminder_service.dart`](../lib/services/reminder_service.dart)

- 함수 [`expirySchedule()`](../lib/services/reminder_service.dart#L9)
- **class [`ReminderService`](../lib/services/reminder_service.dart#L73)**
  - 메서드: [`clearPostedNotifications()`](../lib/services/reminder_service.dart#L76) · [`attach()`](../lib/services/reminder_service.dart#L89) · [`refresh()`](../lib/services/reminder_service.dart#L100) · [`sync()`](../lib/services/reminder_service.dart#L105)

### [`lib/services/shopping_store.dart`](../lib/services/shopping_store.dart)

- **class [`ShoppingStore`](../lib/services/shopping_store.dart#L11)** : `ChangeNotifier`
  - 메서드: [`beginUndoChain()`](../lib/services/shopping_store.dart#L36) · [`endUndoChain()`](../lib/services/shopping_store.dart#L41) · [`initialize()`](../lib/services/shopping_store.dart#L108) · [`reload()`](../lib/services/shopping_store.dart#L109) · [`_reloadNow()`](../lib/services/shopping_store.dart#L120) · [`_encoded()`](../lib/services/shopping_store.dart#L214) · [`_save()`](../lib/services/shopping_store.dart#L228) · [`_change()`](../lib/services/shopping_store.dart#L233) · [`addManual()`](../lib/services/shopping_store.dart#L323) · [`previewRecipeShopping()`](../lib/services/shopping_store.dart#L354) · [`addRecipeToPlan()`](../lib/services/shopping_store.dart#L359) · [`removePlan()`](../lib/services/shopping_store.dart#L453) · [`removeRecipe()`](../lib/services/shopping_store.dart#L455) · [`_startPurchase()`](../lib/services/shopping_store.dart#L470) · [`_reference()`](../lib/services/shopping_store.dart#L477) · [`_forgetPurchase()`](../lib/services/shopping_store.dart#L480) · [`_retireReceivedManual()`](../lib/services/shopping_store.dart#L498) · [`setPurchased()`](../lib/services/shopping_store.dart#L518) · [`removeItem()`](../lib/services/shopping_store.dart#L534) · [`linkableIntakes()`](../lib/services/shopping_store.dart#L566) · [`markIntakeLinked()`](../lib/services/shopping_store.dart#L578) · [`clear()`](../lib/services/shopping_store.dart#L591) · [`undoLast()`](../lib/services/shopping_store.dart#L602) · [`_calculate()`](../lib/services/shopping_store.dart#L631) · [`_normalizedName()`](../lib/services/shopping_store.dart#L738) · [`_sameName()`](../lib/services/shopping_store.dart#L739) · [`_invalidateReceiptIndex()`](../lib/services/shopping_store.dart#L742) · [`_indexReceipts()`](../lib/services/shopping_store.dart#L749) · [`_recordedAmounts()`](../lib/services/shopping_store.dart#L809) · [`hasIntake()`](../lib/services/shopping_store.dart#L845) · [`_fullyIntakeLinked()`](../lib/services/shopping_store.dart#L846) · [`markPurchasedIntakeLinked()`](../lib/services/shopping_store.dart#L850)

### [`lib/services/storage_preferences.dart`](../lib/services/storage_preferences.dart)

- 함수 [`preferredStorage()`](../lib/services/storage_preferences.dart#L5)

### [`lib/widgets/ai_status_banner.dart`](../lib/widgets/ai_status_banner.dart)

- **class [`AiStatusBadge`](../lib/widgets/ai_status_banner.dart#L10)** : `StatelessWidget`
- **class [`ExpiringRescueCard`](../lib/widgets/ai_status_banner.dart#L116)** : `StatelessWidget`

### [`lib/widgets/common.dart`](../lib/widgets/common.dart)

- 함수 [`informUndo()`](../lib/widgets/common.dart#L6)
- 함수 [`inform()`](../lib/widgets/common.dart#L45)
- 함수 [`confirm()`](../lib/widgets/common.dart#L50)
- **class [`InfoBox`](../lib/widgets/common.dart#L75)** : `StatelessWidget`

### [`lib/widgets/coupang_search_options.dart`](../lib/widgets/coupang_search_options.dart)

- **class [`CoupangSearchOptions`](../lib/widgets/coupang_search_options.dart#L4)** : `StatefulWidget`
- **class [`_CoupangSearchOptionsState`](../lib/widgets/coupang_search_options.dart#L20)** : `State<CoupangSearchOptions>`
  - 메서드: [`open()`](../lib/widgets/coupang_search_options.dart#L24) · [`copy()`](../lib/widgets/coupang_search_options.dart#L38)

### [`lib/widgets/inventory_browser.dart`](../lib/widgets/inventory_browser.dart)

- **enum [`_Order`](../lib/widgets/inventory_browser.dart#L10)**
- **enum [`_ExpiryFilter`](../lib/widgets/inventory_browser.dart#L12)**
- **class [`InventoryBrowser`](../lib/widgets/inventory_browser.dart#L17)** : `StatefulWidget`
- **class [`_InventoryBrowserState`](../lib/widgets/inventory_browser.dart#L46)** : `State<InventoryBrowser>`
  - 메서드: [`didUpdateWidget()`](../lib/widgets/inventory_browser.dart#L73) · [`_openOrSelect()`](../lib/widgets/inventory_browser.dart#L78) · [`_place()`](../lib/widgets/inventory_browser.dart#L92) · [`_shelf()`](../lib/widgets/inventory_browser.dart#L93) · [`_shelfName()`](../lib/widgets/inventory_browser.dart#L98) · [`_toChosung()`](../lib/widgets/inventory_browser.dart#L110) · [`_matchesQuery()`](../lib/widgets/inventory_browser.dart#L122) · [`_results()`](../lib/widgets/inventory_browser.dart#L130) · [`_inventorySliver()`](../lib/widgets/inventory_browser.dart#L684) · [`_empty()`](../lib/widgets/inventory_browser.dart#L845) · [`_listTile()`](../lib/widgets/inventory_browser.dart#L882) · [`_tile()`](../lib/widgets/inventory_browser.dart#L991) · [`_draggable()`](../lib/widgets/inventory_browser.dart#L1118) · [`_selectionFrame()`](../lib/widgets/inventory_browser.dart#L1171) · [`_target()`](../lib/widgets/inventory_browser.dart#L1206) · [`_dropTray()`](../lib/widgets/inventory_browser.dart#L1228) · [`_chooseMove()`](../lib/widgets/inventory_browser.dart#L1294) · [`_move()`](../lib/widgets/inventory_browser.dart#L1367) · [`_message()`](../lib/widgets/inventory_browser.dart#L1446)
