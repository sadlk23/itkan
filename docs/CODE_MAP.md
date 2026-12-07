# 잇칸 코드 지도 (CODE_MAP)

기준 커밋 `15535c6`. `lib/` 아래 모든 Dart 파일의 클래스·변수(필드)·함수와 줄 번호입니다. 링크를 누르면 그 줄로 이동합니다.
저장소 검색이 안 될 때 파일을 찾는 용도로 만든 목록이며, 스크립트로 소스에서 자동 추출했습니다.

## 먼저 볼 것

| 질문 | 답 (파일 · 이름) |
|---|---|
| 앱 진입점 | `lib/main.dart` · `main()` → `runApp(const FridgeApp())` |
| 첫 화면 | `lib/screens/home_screen.dart` · `HomeScreen` (`FridgeApp`의 `FutureBuilder`가 `store.initialize()` 완료 후 표시) |
| 하단 탭 전환 | `HomeScreenState`의 `tab` 변수, `NavigationBar.onDestinationSelected` → `setState(() => tab = i)` |
| 상태관리 | `InventoryStore` (`ChangeNotifier`, 쓰기 후 `notifyListeners()`) → 화면의 `AnimatedBuilder(animation: store)` 또는 `store.addListener` / `ShoppingStore`도 `ChangeNotifier`지만 `_ShoppingScreenState`는 작업 뒤 `setState`로 다시 그림 / 화면 안 값은 `setState` |
| 재고 저장 | `lib/services/inventory_store.dart` · `sqflite`, DB `my_fridge_v1.db` (테이블 inventory, changes, requests, settings, sessions, receipt_approvals) |
| 장보기·설정 저장 | `lib/services/shopping_store.dart` 등 · `shared_preferences` |
| AI 호출 | `lib/services/ai_service.dart` · `AiService.requestStructured` / `requestStructuredWithImage` (`http` POST → `tool/local_ai_proxy.mjs` → OpenAI Responses API) |
| 사진 Vision 입고 | `_IntakeScreenState.scanVision()` → `IntakeAiService.parseImage` → `CandidateScreen` 화면 |
| 영수증 OCR·가림 | `intake_screen.dart`의 최상위 함수 `_readReceipt` (`TextRecognizer`) → `lib/services/receipt_privacy.dart`의 `redactReceipt` → `_CandidateScreenState.structureReceipt()` |
| 복합 명령 | `_AssistantScreenState.submit()` → `AssistantService.planMultiStep` → `_AssistantScreenState.executePlan(card)` → 재고 단계는 `service.prepare` · `service.execute(prepared, approved: true)` |
| 레시피 추천 | `HomeScreenState.recommend()` → `AiService.recommend` |
| 조리 모드·음성 | `_RecipeScreenState`의 `_start` · `_readStep` (`flutter_tts`) · `_apply` → `store.applyCookingUsage` |
| 쇼핑몰 연결 | `_ShoppingScreenState.chooseMall()` → `searchCoupang()` (`MethodChannel('eatkan/device')`) / 실패 시 `CoupangSearchOptions` 시트, `openShoppingPage` (`url_launcher`) |
| Android 네이티브 | [`android/app/src/main/kotlin/com/itkan/my_fridge/MainActivity.kt`](../android/app/src/main/kotlin/com/itkan/my_fridge/MainActivity.kt) · `MethodChannel("eatkan/device")` |

## 수업 개념 ↔ 잇칸 코드

수업 실습(lab01·lab02·lab03·app04·app05)에서 다룬 개념이 잇칸의 어디에 쓰였는지 정리한 표입니다. 파일 링크를 누르면 그 줄로 이동합니다. 실습 열: 01 프로필 카드, 02 주문 할인, 03 캠퍼스 대시보드, 04 할 일 관리, 05 AI 명언.

| 개념 | 실습 | 잇칸 파일·이름·줄 | 한 줄 설명 |
|---|---|---|---|
| `main()`과 `runApp()` | 01 `lib/main.dart:3–4` | [`lib/main.dart:9–11`](../lib/main.dart#L9-L11) · `main()` | Flutter 바인딩을 초기화하고 `FridgeApp`을 루트 위젯으로 실행한다. |
| `MaterialApp`, `home`, 테마 | 01 `lib/main.dart:12–20` | [`lib/main.dart:34–39`](../lib/main.dart#L34-L39), `:51` · `_FridgeAppState.build()` | 앱 전역 테마에 `FridgeTheme.light`를 적용하고 홈에 초기화 대기 위젯을 둔다. |
| `StatelessWidget`, `build()` | 01 `lib/main.dart:25–31` | [`lib/widgets/common.dart:75–80`](../lib/widgets/common.dart#L75-L80) · `InfoBox.build()` | 별도 `State` 없이 전달받은 안내 문구를 렌더링한다. |
| `Scaffold`, `AppBar`, `Text`, `Icon` | 01 `lib/main.dart:32–39`, `:132–134` | [`lib/screens/home_screen.dart:738–745`](../lib/screens/home_screen.dart#L738-L745), `:786–793` · `HomeScreenState.build()` | 본문과 상단 바를 구성하고 탭 제목과 재료 등록 아이콘을 표시한다. |
| `Row`·`Column`·`Expanded` | 01 `lib/main.dart:44`, `:147–151`, 03 `lib/main.dart:85–102` | [`lib/screens/shopping_screen.dart:321–327`](../lib/screens/shopping_screen.dart#L321-L327) · `_ShoppingScreenState.build()` | `Column` 속 `Row`에서 `Expanded`가 구매 체크 타일에 남는 가로 공간을 준다. |
| `Padding`·`SizedBox`·`Card` | 01 `lib/main.dart:55–61`, 03 `lib/main.dart:80–97` | [`lib/screens/shopping_screen.dart:235`](../lib/screens/shopping_screen.dart#L235), `:318–321` · `_ShoppingScreenState.build()` | 간격, 카드 경계, 카드 안쪽 여백을 각각 구성한다. |
| `Image.asset` | 01 `lib/main.dart:46–52`, 03 `lib/main.dart:166–170` | [`lib/design/food_illustration.dart:112`](../lib/design/food_illustration.dart#L112), `:125–137` · `FoodIllustration.build()` | 대표 재료에 대응하는 앱 번들 그림을 표시하고 로딩 실패 시 벡터 그림으로 대체한다. |
| `ClipRRect`, `BoxFit.cover` | 01 `lib/main.dart:46–52`, 03 `lib/main.dart:155–170` | [`lib/design/recipe_ingredient_banner.dart:36–38`](../lib/design/recipe_ingredient_banner.dart#L36-L38) · `RecipeIngredientBanner.build()`, [`lib/design/food_illustration.dart:218`](../lib/design/food_illustration.dart#L218), `:227–234` · `_LocalPhotoState.build()` | 둥근 경계로 배경을 자르고, 로컬 사진은 비율을 유지하며 표시 영역을 채운다. |
| 버튼 이벤트와 `SnackBar` | 01 `lib/main.dart:96–105` | [`lib/screens/intake_screen.dart:310–313`](../lib/screens/intake_screen.dart#L310-L313) · `_IntakeScreenState.manual()`, [`lib/widgets/common.dart:45–47`](../lib/widgets/common.dart#L45-L47) · `inform()` | 수동 입고 저장 성공 시 `inform()`이 메시지를 잠시 표시한다. |
| 변수·타입·`final`·문자열 보간 | 02 `step01` | [`lib/models/inventory.dart:73–76`](../lib/models/inventory.dart#L73-L76), `:102–104` · `InventoryBatch.quantity`, `InventoryBatch.unit`, `InventoryBatch.quantityLabel` | `double` 수량과 `String` 단위를 저장하고 표시 문자열에 값을 삽입한다. |
| `const` | 02 `step01`, `step06` | [`lib/models/inventory.dart:239–245`](../lib/models/inventory.dart#L239-L245) · `const InventoryChange(...)`; [`lib/main.dart:11`](../lib/main.dart#L11) · `const FridgeApp()` | 상수 생성자를 선언하고, 상수 인수로 상수 위젯을 생성할 수 있다. |
| 조건 분기 `if`·`else if`·`switch` | 02 `step02a`, `lib/main.dart:143–145` | [`lib/screens/batch_form.dart:553–562`](../lib/screens/batch_form.dart#L553-L562) · `_BatchFormState.save()`, [`lib/screens/batch_form.dart:632–636`](../lib/screens/batch_form.dart#L632-L636) · `storageLabel()` | 저장 전 조건별로 중단할 수 있고 `switch`로 보관 종류마다 표시명을 고른다. |
| `for` / `for-in` | 02 `step02b` | [`lib/screens/home_screen.dart:2005–2010`](../lib/screens/home_screen.dart#L2005-L2010) · `HomeScreenState.recommend()`의 `result` | 새 추천 목록을 순회하며 레시피별 조건과 대화 맥락을 기록한다. |
| `List<T>`와 `Map<K, V>` | 02 `step03a`·`step03b`, 05 `lecture-map:8` | [`lib/models/shopping.dart:60–65`](../lib/models/shopping.dart#L60-L65) · `MealPlan.recipes`, `MealPlan.toJson()` | 레시피 목록은 순서가 있는 `List<Recipe>`, 직렬화 결과는 문자열 키의 `Map<String, dynamic>`이다. |
| 함수, 반환값, `=>` | 02 `step04`·`step07` | [`lib/models/inventory.dart:373–385`](../lib/models/inventory.dart#L373-L385) · `convertQuantity()`, [`lib/services/inventory_store.dart:90`](../lib/services/inventory_store.dart#L90) · `InventoryStore.initialize()` | 환산 함수는 수량을 반환하고 `=>` 함수는 한 식의 값을 반환한다. |
| 이름 있는 인수·`required`·기본값 | 02 `step05` | [`lib/models/inventory.dart:49–59`](../lib/models/inventory.dart#L49-L59) · `InventoryBatch()` | `id`, `name`, `quantity`, `unit`은 필수이고 `storageType` 기본값은 `StorageType.fridge`다. |
| 클래스·객체·생성자·`this` | 02 `step06`, 03 `lib/main.dart:4–25`, 04 `lib/main.dart:7` | [`lib/models/inventory.dart:48–75`](../lib/models/inventory.dart#L48-L75) · `InventoryBatch()` | 한 재고 배치의 관련 값을 객체로 묶고 `this.name` 같은 매개변수로 필드를 초기화한다. |
| 계산 getter | 02 `step06` | [`lib/models/inventory.dart:94–104`](../lib/models/inventory.dart#L94-L104) · `InventoryBatch.active`, `InventoryBatch.quantityLabel` | 보유 상태나 수량 표시 문자열을 계산하고 괄호 없이 속성처럼 읽는다. |
| 함수 전달·익명 콜백 | 02 `step07`·`step07a`, `lib/main.dart:276–288` | [`lib/screens/assistant_screen.dart:1774–1776`](../lib/screens/assistant_screen.dart#L1774-L1776) · `AssistantScreen`의 명령 보내기 버튼 `onPressed`; [`lib/screens/home_screen.dart:848–855`](../lib/screens/home_screen.dart#L848-L855) · `HomeScreen`의 `NavigationBar.onDestinationSelected` | 이름 있는 `submit`을 전달하거나 이벤트 인수 `i`를 받는 익명 함수를 전달한다. |
| `SafeArea`, `SingleChildScrollView` | 03 `lib/main.dart:51–56`, 05 `lib/main.dart:128–129` | [`lib/screens/home_screen.dart:798–803`](../lib/screens/home_screen.dart#L798-L803), `:1260` · `HomeScreenState.build()` / `aiPage()` | 시스템 영역을 피하고 AI 요리 본문을 세로 스크롤할 수 있게 한다. |
| `Stack`, `Positioned`, 그라데이션 | 03 `lib/main.dart:152–190`, CP1 헤더 | [`lib/design/recipe_ingredient_banner.dart:32–54`](../lib/design/recipe_ingredient_banner.dart#L32-L54) · `RecipeIngredientBanner.build()` | `Positioned.fill`로 그라데이션 배경을 채우고 재료 그림 행을 그 위에 배치한다. |
| `Wrap`과 칩 위젯 | 01 `lib/main.dart:78–87`, 03 `lib/main.dart:239–242` | [`lib/widgets/inventory_browser.dart:566–583`](../lib/widgets/inventory_browser.dart#L566-L583) · `_InventoryBrowserState.build()` | 위치 필터 `ChoiceChip`들을 가로로 배치하며 공간이 모자라면 다음 줄로 넘긴다. |
| 데이터에서 반복 UI 만들기 (`map`·`...`) | 03 `lib/main.dart:64–75` | [`lib/screens/shopping_screen.dart:125–129`](../lib/screens/shopping_screen.dart#L125-L129), `:302–318` · `_ShoppingScreenState.build()` | `items.map(...)`으로 항목별 `Card`를 만들고 `ListView.children`에 펼친다. |
| `StatefulWidget`, `State`, `setState()` | 02 `lib/main.dart:95–110`, `:139–146`; 04 README 91행 | [`lib/screens/home_screen.dart:39–47`](../lib/screens/home_screen.dart#L39-L47), `:244`, `:848–855` · `HomeScreen`, `HomeScreenState.tab` | 가변 탭 인덱스를 `State`에 보관하고 `setState()`로 탭 변경을 화면에 반영한다. |
| `initState()` / `dispose()` | 04 `lib/main.dart:250–262` | [`lib/screens/assistant_screen.dart:131–145`](../lib/screens/assistant_screen.dart#L131-L145), `:155–166` · `_AssistantScreenState.initState()` / `dispose()` | 진입 시 입력과 리스너를 준비하고 종료 시 리스너와 컨트롤러를 해제한다. |
| `TextField`, `TextEditingController` | 04 `lib/main.dart:69–77`, `:246–261` | [`lib/screens/assistant_screen.dart:91`](../lib/screens/assistant_screen.dart#L91), `:366`, `:1745–1746` · `_AssistantScreenState.input` | 명령 입력창의 텍스트를 컨트롤러에서 읽는다. |
| `Form`, `TextFormField`, `validator` | 04 README 93–94행, CP2 `checkpoint_2_add_form.dart:74–90` | [`lib/screens/batch_form.dart:36`](../lib/screens/batch_form.dart#L36), `:235–249`, `:553–559` · `_BatchFormState.form`, `_BatchFormState.save()`, `BatchForm`의 재료 이름 입력칸 `validator` | `validate()`가 필드별 콜백을 호출하며 재료 이름이 비어 있으면 저장 흐름을 멈춘다. |
| 체크박스와 불리언 상태 | 04 `lib/main.dart:199–207` | [`lib/screens/shopping_screen.dart:327–330`](../lib/screens/shopping_screen.dart#L327-L330), `:347–354` · `ShoppingScreen`의 `CheckboxListTile.onChanged`; [`lib/services/shopping_store.dart:518`](../lib/services/shopping_store.dart#L518) · `ShoppingStore.setPurchased()` | `item.purchased`로 체크를 표시하며 변경된 값을 저장소에 전달한다. |
| `ListView.builder` | 04 `lib/main.dart:188–194`, CP1 `checkpoint_1_state_list.dart:67–82` | **없음.** [`lib/screens/shopping_screen.dart:127`](../lib/screens/shopping_screen.dart#L127), `:302` · `_ShoppingScreenState.build()` | `lib/` 전체에서 호출이 확인되지 않았고 장보기 목록은 `ListView(children: ...)`에 `items.map(...)`을 펼친다. |
| `AlertDialog`와 `bool` 반환 | 04 `lib/main.dart:133–158`, CP3 삭제 확인 | [`lib/screens/batch_form.dart:78–102`](../lib/screens/batch_form.dart#L78-L102) · `_BatchFormState.requestLeave()`의 `discard` | ‘버리고 나가기’가 `true`를 반환하면 폼 종료를 진행한다. |
| `Navigator.push<T>()` / `Navigator.pop(context, result)` | 04 `lib/main.dart:168–177`, `:265–267` | [`lib/screens/intake_screen.dart:290–310`](../lib/screens/intake_screen.dart#L290-L310) · `_IntakeScreenState.manual()`의 `draft`; [`lib/screens/batch_form.dart:625–626`](../lib/screens/batch_form.dart#L625-L626) · `_BatchFormState.save()` | 폼이 `InventoryBatch`를 반환하면 호출자가 그 결과를 받아 재고에 저장한다. |
| `Future<T>`·`async`·`await` | 05 `lecture-map:7`, `lib/main.dart:94–103` | [`lib/services/ai_service.dart:177–180`](../lib/services/ai_service.dart#L177-L180), `:215–233` · `AiService.requestStructured()` | HTTP 응답을 비동기로 기다린 뒤 검증한 `Map<String, dynamic>`을 돌려준다. |
| HTTP/REST, GET·POST, `import ... as` | 05 `lecture-map:6–8`, `:14`, `:31` | [`lib/services/ai_service.dart:4`](../lib/services/ai_service.dart#L4), `:107–137`, `:215–225` · `http`, `AiService.checkConnectionStatus()` / `requestStructured()` | `http` 별칭의 클라이언트로 `GET /health`를 호출하고 JSON 요청을 POST한다. |
| JSON 인코딩·디코딩·타입 확인 | 05 `lecture-map:8`, `:14`, `lib/ai_service.dart:69–80` | [`lib/services/ai_service.dart:211`](../lib/services/ai_service.dart#L211), `:229–233` · `AiService.requestStructured()` | 요청 `Map`을 JSON/UTF-8로 보내고 응답 바이트를 디코딩해 결과가 `Map`인지 검사한다. |
| 상태 코드와 예외 | 05 `lib/api_error.dart:20`, CP4 `main_cp04_quote_screen.dart:104–111` | [`lib/services/ai_service.dart:225–227`](../lib/services/ai_service.dart#L225-L227) · `AiService.requestStructured()` | 2xx 범위 밖의 응답은 상태 코드에 따른 `StateError`로 처리한다. |
| 프롬프트와 현재 상태 | 05 `lecture-map:10`, `lib/main.dart:69` | [`lib/services/ai_service.dart:505`](../lib/services/ai_service.dart#L505), `:515–535` · `AiService.recommend()`의 `prompt` | 현재 재고와 선호 조건 등을 프롬프트에 포함한 뒤 요청한다. |
| Responses의 `output` 순회 | 05 `lecture-map:9`, `:38` | [`lib/services/ai_service.dart:660`](../lib/services/ai_service.dart#L660), `:683–698` · `AiService._extractPayload()`; [`tool/local_ai_proxy.mjs:171–174`](../tool/local_ai_proxy.mjs#L171-L174) · 프록시 응답 처리 | 직접 `response` 모드에서는 Flutter가 `message`/`output_text`를 순회하고, 프록시 모드에서는 Node가 상류 텍스트를 추출한다. |
| `mounted` 검사 | 05 `lib/main.dart:75–86`, `:103–116` | [`lib/screens/assistant_screen.dart:359–365`](../lib/screens/assistant_screen.dart#L359-L365), `:470–486` · `_AssistantScreenState.submit()` | `await` 뒤나 예외 처리 중 아직 살아 있는 화면에서만 상태를 조작한다. |
| 로딩·오류·버튼 비활성화, `try/catch/finally` | 05 `lecture-map:11–12`, `lib/main.dart:58–90`, `:144–159` | [`lib/screens/assistant_screen.dart:370–378`](../lib/screens/assistant_screen.dart#L370-L378), `:470–486`, `:1479–1529`, `:1774–1776` · `_AssistantScreenState.submit()` / `build()`의 `busy`, `error` | 요청 중 진행 표시와 버튼 잠금을 적용하고, 실패 시 메시지를 설정한 뒤 `finally`에서 잠금을 푼다. |
| 직접 호출·중계와 API 키 위치 | 05 `lecture-map:13`, README 53–62행 | [`lib/services/ai_service.dart:59–76`](../lib/services/ai_service.dart#L59-L76), `:215–223` · `AiService._apiKey`, `AiService._proxyToken`; [`tool/local_ai_proxy.mjs:127–130`](../tool/local_ai_proxy.mjs#L127-L130), `:157–159` · `config.AI_API_KEY` | 로컬 중계 경로의 OpenAI 인증은 Node에서 맡으며 Flutter의 프록시용 헤더는 `x-itkan-client`다. |
| GraphQL·SOAP | 05 `lecture-map:15`, `:27–34`의 비교 설명 | **없음.** [`lib/services/ai_service.dart:130–137`](../lib/services/ai_service.dart#L130-L137), `:211–233` · `AiService` | 잇칸 AI 통신은 HTTP GET과 JSON POST로 구현한다. |

**실습 자료에서는 확인되지 않았지만 잇칸에 있는 개념**

| 개념 | 실습 | 잇칸 파일·이름·줄 | 한 줄 설명 |
|---|---|---|---|
| `FutureBuilder` | 실습 등장 미확인 | [`lib/main.dart:24–26`](../lib/main.dart#L24-L26), `:51–83` · `_FridgeAppState.ready` / `build()` | 저장소 준비 중에는 진행 표시, 실패하면 재시도, 성공하면 `HomeScreen`을 표시한다. |
| `shared_preferences` | 실습 등장 미확인 | [`lib/services/shopping_store.dart:120–124`](../lib/services/shopping_store.dart#L120-L124), `:214–230` · `ShoppingStore._reloadNow()` / `_encoded()` / `_save()` | 장보기 상태를 JSON 문자열로 저장하고 키로 다시 읽는다. |
| `ChangeNotifier`와 `AnimatedBuilder` | 실습 등장 미확인 | [`lib/services/inventory_store.dart:18`](../lib/services/inventory_store.dart#L18), `:202` · `InventoryStore`; [`lib/screens/home_screen.dart:535–536`](../lib/screens/home_screen.dart#L535-L536) · `HomeScreenState.build()` | 저장소의 알림을 구독해서 홈 UI를 다시 그린다. |

## 파일별 클래스·변수·함수

### [`lib/design/app_theme.dart`](../lib/design/app_theme.dart)

- **class [`FridgeTheme`](../lib/design/app_theme.dart#L4)**
  - 변수: [`fontFamily`](../lib/design/app_theme.dart#L5) · [`ink`](../lib/design/app_theme.dart#L7) (Color) · [`sage`](../lib/design/app_theme.dart#L8) (Color) · [`emeraldDeep`](../lib/design/app_theme.dart#L9) (Color) · [`emeraldMid`](../lib/design/app_theme.dart#L10) (Color) · [`sageSoft`](../lib/design/app_theme.dart#L11) (Color) · [`cream`](../lib/design/app_theme.dart#L12) (Color) · [`ivory`](../lib/design/app_theme.dart#L13) (Color) · [`champagne`](../lib/design/app_theme.dart#L14) (Color) · [`muted`](../lib/design/app_theme.dart#L15) (Color) · [`line`](../lib/design/app_theme.dart#L16) (Color) · [`terracotta`](../lib/design/app_theme.dart#L17) (Color) · [`terracottaSoft`](../lib/design/app_theme.dart#L18) (Color) · [`amber`](../lib/design/app_theme.dart#L19) (Color) · [`amberSoft`](../lib/design/app_theme.dart#L20) (Color) · [`frost`](../lib/design/app_theme.dart#L21) (Color) · [`frostSoft`](../lib/design/app_theme.dart#L22) (Color) · [`surfaceElevated`](../lib/design/app_theme.dart#L23) (Color) · [`shadow`](../lib/design/app_theme.dart#L24) (Color) · [`light`](../lib/design/app_theme.dart#L26) (getter)


### [`lib/design/food_illustration.dart`](../lib/design/food_illustration.dart)

- **class [`FoodIllustration`](../lib/design/food_illustration.dart#L10)** : `StatelessWidget`
  - 변수: [`name`](../lib/design/food_illustration.dart#L20) (String) · [`size`](../lib/design/food_illustration.dart#L21) (double) · [`artKey`](../lib/design/food_illustration.dart#L22) (String category,) · [`photoFile`](../lib/design/food_illustration.dart#L23) (String?) · [`shelfPresentation`](../lib/design/food_illustration.dart#L24) (bool) · [`_studioAssets`](../lib/design/food_illustration.dart#L26)
  - 메서드: [`_present()`](../lib/design/food_illustration.dart#L40)

- **class [`_LocalPhoto`](../lib/design/food_illustration.dart#L184)** : `StatefulWidget`
  - 변수: [`basename`](../lib/design/food_illustration.dart#L191) (String) · [`size`](../lib/design/food_illustration.dart#L192) (double) · [`fallback`](../lib/design/food_illustration.dart#L193) (Widget)

- **class [`_LocalPhotoState`](../lib/design/food_illustration.dart#L200)** : `State<_LocalPhoto>`
  - 변수: [`_path`](../lib/design/food_illustration.dart#L201) (Future<String?>)
  - 메서드: [`didUpdateWidget()`](../lib/design/food_illustration.dart#L210)

- **class [`_CategoryArt`](../lib/design/food_illustration.dart#L248)** : `StatelessWidget`
  - 변수: [`name`](../lib/design/food_illustration.dart#L255) (String category,) · [`size`](../lib/design/food_illustration.dart#L256) (double) · [`shelfPresentation`](../lib/design/food_illustration.dart#L257) (bool)

- **class [`_FoodPainter`](../lib/design/food_illustration.dart#L347)** : `CustomPainter`
  - 변수: [`name`](../lib/design/food_illustration.dart#L349) (String)
  - 메서드: [`paint()`](../lib/design/food_illustration.dart#L351) · [`shouldRepaint()`](../lib/design/food_illustration.dart#L784)


### [`lib/design/fridge_scene.dart`](../lib/design/fridge_scene.dart)

- **class [`FridgeScene`](../lib/design/fridge_scene.dart#L10)** : `StatelessWidget`
  - 변수: [`children`](../lib/design/fridge_scene.dart#L16) (List<Widget>) · [`storageLabel`](../lib/design/fridge_scene.dart#L17) (String)

- **class [`_Shelf`](../lib/design/fridge_scene.dart#L188)** : `StatelessWidget`
  - 변수: [`child`](../lib/design/fridge_scene.dart#L190) (Widget) · [`pantry`](../lib/design/fridge_scene.dart#L191) (bool)

- **class [`FridgeDoor`](../lib/design/fridge_scene.dart#L218)** : `StatefulWidget`
  - 변수: [`onOpen`](../lib/design/fridge_scene.dart#L220) (VoidCallback) · [`onOpenStorage`](../lib/design/fridge_scene.dart#L221) (ValueChanged<StorageType>?)

- **class [`_FridgeDoorState`](../lib/design/fridge_scene.dart#L226)** : `State<FridgeDoor>`
  - 변수: [`_controller`](../lib/design/fridge_scene.dart#L228) (AnimationController) · [`_opening`](../lib/design/fridge_scene.dart#L232) (bool) · [`_selected`](../lib/design/fridge_scene.dart#L233) (StorageType)
  - 메서드: [`_open()`](../lib/design/fridge_scene.dart#L235)

- **class [`_DoorSectionClipper`](../lib/design/fridge_scene.dart#L598)** : `CustomClipper<Rect>`
  - 변수: [`upper`](../lib/design/fridge_scene.dart#L600) (bool)
  - 메서드: [`getClip()`](../lib/design/fridge_scene.dart#L602) · [`shouldReclip()`](../lib/design/fridge_scene.dart#L606)

- **class [`PantryDoor`](../lib/design/fridge_scene.dart#L611)** : `StatefulWidget`
  - 변수: [`onOpen`](../lib/design/fridge_scene.dart#L613) (VoidCallback)

- **class [`_PantryDoorState`](../lib/design/fridge_scene.dart#L618)** : `State<PantryDoor>`
  - 변수: [`_controller`](../lib/design/fridge_scene.dart#L620) (AnimationController) · [`_opening`](../lib/design/fridge_scene.dart#L624) (bool)
  - 메서드: [`_open()`](../lib/design/fridge_scene.dart#L625)

- **class [`_DoorInterior`](../lib/design/fridge_scene.dart#L778)** : `StatelessWidget`
  - 변수: [`width`](../lib/design/fridge_scene.dart#L780) (double) · [`opening`](../lib/design/fridge_scene.dart#L781) (double)

- **class [`_CabinetDepth`](../lib/design/fridge_scene.dart#L837)** : `CustomPainter`
  - 변수: [`opening`](../lib/design/fridge_scene.dart#L839) (double)
  - 메서드: [`paint()`](../lib/design/fridge_scene.dart#L842) · [`shouldRepaint()`](../lib/design/fridge_scene.dart#L920)

- **class [`_FlutedOakPainter`](../lib/design/fridge_scene.dart#L924)** : `CustomPainter`
  - 메서드: [`paint()`](../lib/design/fridge_scene.dart#L928) · [`shouldRepaint()`](../lib/design/fridge_scene.dart#L942)

- **class [`_Handle`](../lib/design/fridge_scene.dart#L945)** : `StatelessWidget`
  - 변수: [`height`](../lib/design/fridge_scene.dart#L947) (double)


### [`lib/design/ingredient_art_catalog.dart`](../lib/design/ingredient_art_catalog.dart)

- **class [`IngredientArt`](../lib/design/ingredient_art_catalog.dart#L3)**
  - 변수: [`key`](../lib/design/ingredient_art_catalog.dart#L10) (String) · [`representativeName`](../lib/design/ingredient_art_catalog.dart#L11) (String?) · [`category`](../lib/design/ingredient_art_catalog.dart#L12) (String) · [`isRepresentative`](../lib/design/ingredient_art_catalog.dart#L13) (bool)

- **class [`IngredientArtCatalog`](../lib/design/ingredient_art_catalog.dart#L16)**
  - 변수: [`categories`](../lib/design/ingredient_art_catalog.dart#L17) · [`_art`](../lib/design/ingredient_art_catalog.dart#L31) · [`_aliases`](../lib/design/ingredient_art_catalog.dart#L44) · [`_genericNames`](../lib/design/ingredient_art_catalog.dart#L107)
  - 메서드: [`normalizeAlias()`](../lib/design/ingredient_art_catalog.dart#L118) · [`_unbranded()`](../lib/design/ingredient_art_catalog.dart#L124) · [`resolve()`](../lib/design/ingredient_art_catalog.dart#L215)


### [`lib/design/kitchen_motion.dart`](../lib/design/kitchen_motion.dart)

- **class [`TactilePress`](../lib/design/kitchen_motion.dart#L8)** : `StatefulWidget`
  - 변수: [`child`](../lib/design/kitchen_motion.dart#L17) (Widget) · [`enabled`](../lib/design/kitchen_motion.dart#L18) (bool) · [`scaleDown`](../lib/design/kitchen_motion.dart#L19) (double) · [`haptic`](../lib/design/kitchen_motion.dart#L20) (bool)

- **class [`_TactilePressState`](../lib/design/kitchen_motion.dart#L26)** : `State<TactilePress>`
  - 변수: [`_down`](../lib/design/kitchen_motion.dart#L27) (bool)
  - 메서드: [`_setPressed()`](../lib/design/kitchen_motion.dart#L29)

- **class [`EmeraldGradientButton`](../lib/design/kitchen_motion.dart#L60)** : `StatelessWidget`
  - 변수: [`onPressed`](../lib/design/kitchen_motion.dart#L71) (VoidCallback?) · [`label`](../lib/design/kitchen_motion.dart#L72) (Widget) · [`icon`](../lib/design/kitchen_motion.dart#L73) (Widget?) · [`minHeight`](../lib/design/kitchen_motion.dart#L74) (double) · [`radius`](../lib/design/kitchen_motion.dart#L75) (double) · [`padding`](../lib/design/kitchen_motion.dart#L76) (EdgeInsetsGeometry?)

- **class [`FreshnessPill`](../lib/design/kitchen_motion.dart#L118)** : `StatelessWidget`
  - 변수: [`label`](../lib/design/kitchen_motion.dart#L126) (String) · [`daysRemaining`](../lib/design/kitchen_motion.dart#L127) (int?) · [`compact`](../lib/design/kitchen_motion.dart#L128) (bool)

- **class [`AtelierHeroCard`](../lib/design/kitchen_motion.dart#L191)** : `StatelessWidget`
  - 변수: [`child`](../lib/design/kitchen_motion.dart#L201) (Widget) · [`radius`](../lib/design/kitchen_motion.dart#L202) (double) · [`padding`](../lib/design/kitchen_motion.dart#L203) (EdgeInsetsGeometry?) · [`onTap`](../lib/design/kitchen_motion.dart#L204) (VoidCallback?) · [`enabled`](../lib/design/kitchen_motion.dart#L205) (bool)

- **class [`GroundShadow`](../lib/design/kitchen_motion.dart#L245)** : `StatelessWidget`
  - 변수: [`opacity`](../lib/design/kitchen_motion.dart#L252) (double) · [`color`](../lib/design/kitchen_motion.dart#L253) (Color)

- **class [`_GroundShadowPainter`](../lib/design/kitchen_motion.dart#L261)** : `CustomPainter`
  - 변수: [`opacity`](../lib/design/kitchen_motion.dart#L264) (double) · [`color`](../lib/design/kitchen_motion.dart#L265) (Color)
  - 메서드: [`paint()`](../lib/design/kitchen_motion.dart#L268) · [`shouldRepaint()`](../lib/design/kitchen_motion.dart#L294)


### [`lib/design/recipe_ingredient_banner.dart`](../lib/design/recipe_ingredient_banner.dart)

- **class [`RecipeIngredientBanner`](../lib/design/recipe_ingredient_banner.dart#L7)** : `StatelessWidget`
  - 변수: [`names`](../lib/design/recipe_ingredient_banner.dart#L13) (List<String>) · [`height`](../lib/design/recipe_ingredient_banner.dart#L14) (double)

- **class [`_TabletopPainter`](../lib/design/recipe_ingredient_banner.dart#L92)** : `CustomPainter`
  - 메서드: [`paint()`](../lib/design/recipe_ingredient_banner.dart#L96) · [`shouldRepaint()`](../lib/design/recipe_ingredient_banner.dart#L131)


### [`lib/design/storage_interior.dart`](../lib/design/storage_interior.dart)

- **class [`StorageInterior`](../lib/design/storage_interior.dart#L6)** : `StatelessWidget`
  - 변수: [`storage`](../lib/design/storage_interior.dart#L14) (StorageType) · [`children`](../lib/design/storage_interior.dart#L15) (List<Widget>) · [`lastSegment`](../lib/design/storage_interior.dart#L16) (bool firstSegment,)

- **class [`_CabinetAmbientPainter`](../lib/design/storage_interior.dart#L107)** : `CustomPainter`
  - 변수: [`storage`](../lib/design/storage_interior.dart#L114) (StorageType) · [`firstSegment`](../lib/design/storage_interior.dart#L115) (bool) · [`back`](../lib/design/storage_interior.dart#L116) (Color)
  - 메서드: [`paint()`](../lib/design/storage_interior.dart#L119) · [`shouldRepaint()`](../lib/design/storage_interior.dart#L178)

- **class [`GlassShelfLip`](../lib/design/storage_interior.dart#L185)** : `StatelessWidget`
  - 변수: [`highlighted`](../lib/design/storage_interior.dart#L191) (bool pantry,)


### [`lib/main.dart`](../lib/main.dart)

- 함수 [`main()`](../lib/main.dart#L9)
- **class [`FridgeApp`](../lib/main.dart#L14)** : `StatefulWidget`
  - 변수: [`store`](../lib/main.dart#L16) (InventoryStore?)

- **class [`_FridgeAppState`](../lib/main.dart#L21)** : `State<FridgeApp>`
  - 변수: [`homeKey`](../lib/main.dart#L22) (GlobalKey<HomeScreenState>) · [`store`](../lib/main.dart#L23) · [`ready`](../lib/main.dart#L24) (Future<void>)


### [`lib/models/assistant_command.dart`](../lib/models/assistant_command.dart)

- **enum [`AssistantIntent`](../lib/models/assistant_command.dart#L4)**
- **class [`AssistantCommand`](../lib/models/assistant_command.dart#L28)**
  - 변수: [`intent`](../lib/models/assistant_command.dart#L48) (AssistantIntent) · [`item`](../lib/models/assistant_command.dart#L49) (String) · [`unit`](../lib/models/assistant_command.dart#L50) (String? batchId,) · [`quantity`](../lib/models/assistant_command.dart#L51) (double?) · [`storage`](../lib/models/assistant_command.dart#L52) (StorageType?) · [`maxMinutes`](../lib/models/assistant_command.dart#L53) (int days, servings,) · [`recipeIndex`](../lib/models/assistant_command.dart#L54) (int?) · [`question`](../lib/models/assistant_command.dart#L55) (String) · [`batchIds`](../lib/models/assistant_command.dart#L56) (List<String>) · [`excludedIngredients`](../lib/models/assistant_command.dart#L57) (List<String>) · [`equipment`](../lib/models/assistant_command.dart#L58) (String preferences,) · [`refineRecommendation`](../lib/models/assistant_command.dart#L59) (bool) · [`suppliedFields`](../lib/models/assistant_command.dart#L60) (Set<String>) · [`changesQuantity`](../lib/models/assistant_command.dart#L61) (getter) · [`changesInventory`](../lib/models/assistant_command.dart#L67) (getter)
  - 메서드: [`withTarget()`](../lib/models/assistant_command.dart#L69) · [`toJson()`](../lib/models/assistant_command.dart#L88)

- **class [`PreparedAssistantAction`](../lib/models/assistant_command.dart#L239)**
  - 변수: [`command`](../lib/models/assistant_command.dart#L251) (AssistantCommand) · [`originalText`](../lib/models/assistant_command.dart#L252) (String requestId,) · [`isDemo`](../lib/models/assistant_command.dart#L253) (bool) · [`memoryRevision`](../lib/models/assistant_command.dart#L254) (int?) · [`after`](../lib/models/assistant_command.dart#L255) (InventoryBatch? before,) · [`clarification`](../lib/models/assistant_command.dart#L256) (String?) · [`candidates`](../lib/models/assistant_command.dart#L257) (List<InventoryBatch>) · [`canExecute`](../lib/models/assistant_command.dart#L258) (getter) · [`needsApproval`](../lib/models/assistant_command.dart#L259) (getter)

- **class [`AssistantMemory`](../lib/models/assistant_command.dart#L262)**
  - 변수: [`instance`](../lib/models/assistant_command.dart#L263) (AssistantMemory) · [`lastBatchId`](../lib/models/assistant_command.dart#L264) (String? lastItem,) · [`pending`](../lib/models/assistant_command.dart#L265) (AssistantCommand?) · [`recommendation`](../lib/models/assistant_command.dart#L266) (AssistantCommand?) · [`demo`](../lib/models/assistant_command.dart#L267) (bool?) · [`revision`](../lib/models/assistant_command.dart#L268) (int) · [`draft`](../lib/models/assistant_command.dart#L269) (String) · [`recipes`](../lib/models/assistant_command.dart#L270) (List<Recipe>) · [`selectedRecipe`](../lib/models/assistant_command.dart#L271) (Recipe?) · [`resultBatchIds`](../lib/models/assistant_command.dart#L272) (List<String>) · [`turns`](../lib/models/assistant_command.dart#L273) (List<Map<String, String>>)
  - 메서드: [`remember()`](../lib/models/assistant_command.dart#L274) · [`syncMode()`](../lib/models/assistant_command.dart#L282) · [`clear()`](../lib/models/assistant_command.dart#L289)

- **class [`AssistantPlanStep`](../lib/models/assistant_command.dart#L303)**
  - 변수: [`title`](../lib/models/assistant_command.dart#L309) (String) · [`command`](../lib/models/assistant_command.dart#L310) (AssistantCommand) · [`reason`](../lib/models/assistant_command.dart#L311) (String)

- **class [`AssistantActionPlan`](../lib/models/assistant_command.dart#L314)**
  - 변수: [`summary`](../lib/models/assistant_command.dart#L322) (String) · [`steps`](../lib/models/assistant_command.dart#L323) (List<AssistantPlanStep>) · [`originalText`](../lib/models/assistant_command.dart#L324) (String) · [`isDemo`](../lib/models/assistant_command.dart#L325) (bool) · [`memoryRevision`](../lib/models/assistant_command.dart#L326) (int)


### [`lib/models/inventory.dart`](../lib/models/inventory.dart)

- **enum [`StorageType`](../lib/models/inventory.dart#L3)**
- **enum [`ExpiryStatus`](../lib/models/inventory.dart#L5)**
- **enum [`OpenedStatus`](../lib/models/inventory.dart#L7)**
- **enum [`QuantityMode`](../lib/models/inventory.dart#L9)**
- **enum [`StockLevel`](../lib/models/inventory.dart#L11)**
- **extension [`StorageTypeLabel`](../lib/models/inventory.dart#L13)**
  - 변수: [`label`](../lib/models/inventory.dart#L14) (getter)

- **extension [`ExpiryStatusLabel`](../lib/models/inventory.dart#L21)**
  - 변수: [`label`](../lib/models/inventory.dart#L22) (getter)

- **extension [`OpenedStatusLabel`](../lib/models/inventory.dart#L29)**
  - 변수: [`label`](../lib/models/inventory.dart#L30) (getter)

- **extension [`StockLevelLabel`](../lib/models/inventory.dart#L37)**
  - 변수: [`label`](../lib/models/inventory.dart#L38) (getter)

- **class [`InventoryBatch`](../lib/models/inventory.dart#L48)**
  - 변수: [`id`](../lib/models/inventory.dart#L73) (String) · [`name`](../lib/models/inventory.dart#L74) (String) · [`quantity`](../lib/models/inventory.dart#L75) (double) · [`unit`](../lib/models/inventory.dart#L76) (String) · [`storageType`](../lib/models/inventory.dart#L77) (StorageType) · [`expiryDate`](../lib/models/inventory.dart#L78) (DateTime?) · [`expiryStatus`](../lib/models/inventory.dart#L79) (ExpiryStatus) · [`expirySource`](../lib/models/inventory.dart#L80) (String) · [`openedStatus`](../lib/models/inventory.dart#L81) (OpenedStatus) · [`quantityMode`](../lib/models/inventory.dart#L82) (QuantityMode) · [`stockLevel`](../lib/models/inventory.dart#L83) (StockLevel) · [`ingredientId`](../lib/models/inventory.dart#L84) (String?) · [`category`](../lib/models/inventory.dart#L85) (String) · [`shelfId`](../lib/models/inventory.dart#L86) (String?) · [`slotId`](../lib/models/inventory.dart#L87) (String?) · [`artKey`](../lib/models/inventory.dart#L88) (String) · [`photoFile`](../lib/models/inventory.dart#L89) (String?) · [`createdAt`](../lib/models/inventory.dart#L90) (DateTime) · [`updatedAt`](../lib/models/inventory.dart#L91) (DateTime) · [`revision`](../lib/models/inventory.dart#L92) (int) · [`active`](../lib/models/inventory.dart#L94) (getter) · [`isAvailableForUse`](../lib/models/inventory.dart#L100) (getter) · [`quantityLabel`](../lib/models/inventory.dart#L102) (getter)
  - 메서드: [`availableForUseOn()`](../lib/models/inventory.dart#L98) · [`expiryLabel()`](../lib/models/inventory.dart#L118) · [`copyWith()`](../lib/models/inventory.dart#L129) · [`toJson()`](../lib/models/inventory.dart#L179) · [`hasSameSnapshot()`](../lib/models/inventory.dart#L235)

- **class [`InventoryChange`](../lib/models/inventory.dart#L239)**
  - 변수: [`id`](../lib/models/inventory.dart#L251) (String) · [`label`](../lib/models/inventory.dart#L252) (String) · [`createdAt`](../lib/models/inventory.dart#L253) (DateTime) · [`before`](../lib/models/inventory.dart#L254) (List<InventoryBatch>) · [`after`](../lib/models/inventory.dart#L255) (List<InventoryBatch>) · [`action`](../lib/models/inventory.dart#L256) (String) · [`source`](../lib/models/inventory.dart#L257) (String) · [`requestId`](../lib/models/inventory.dart#L258) (String?) · [`undone`](../lib/models/inventory.dart#L259) (bool)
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
  - 변수: [`name`](../lib/models/recipe.dart#L14) (String) · [`quantity`](../lib/models/recipe.dart#L15) (double?) · [`unit`](../lib/models/recipe.dart#L16) (String) · [`optional`](../lib/models/recipe.dart#L17) (bool)
  - 메서드: [`toJson()`](../lib/models/recipe.dart#L19)

- **class [`Recipe`](../lib/models/recipe.dart#L51)**
  - 변수: [`_autoIdSequence`](../lib/models/recipe.dart#L52) (int) · [`id`](../lib/models/recipe.dart#L68) (String) · [`title`](../lib/models/recipe.dart#L69) (String) · [`source`](../lib/models/recipe.dart#L70) (String) · [`servings`](../lib/models/recipe.dart#L71) (int) · [`minutes`](../lib/models/recipe.dart#L72) (int) · [`ingredients`](../lib/models/recipe.dart#L73) (List<RecipeIngredient>) · [`steps`](../lib/models/recipe.dart#L74) (List<String>) · [`generatedAt`](../lib/models/recipe.dart#L75) (DateTime) · [`reason`](../lib/models/recipe.dart#L76) (String) · [`allergens`](../lib/models/recipe.dart#L77) (List<String>) · [`allergensKnown`](../lib/models/recipe.dart#L78) (bool) · [`preferredBatchIds`](../lib/models/recipe.dart#L79) (List<String>) · [`isDemo`](../lib/models/recipe.dart#L80) (getter) · [`youtubeSearch`](../lib/models/recipe.dart#L81) (getter)
  - 메서드: [`toJson()`](../lib/models/recipe.dart#L84)


### [`lib/models/shopping.dart`](../lib/models/shopping.dart)

- 함수 [`shoppingKeyFor()`](../lib/models/shopping.dart#L5)
- **class [`ShoppingItem`](../lib/models/shopping.dart#L9)**
  - 변수: [`unit`](../lib/models/shopping.dart#L25) (String id, name,) · [`quantity`](../lib/models/shopping.dart#L26) (double?) · [`manualQuantity`](../lib/models/shopping.dart#L27) (double?) · [`planQuantity`](../lib/models/shopping.dart#L28) (double) · [`planQuantityUnknown`](../lib/models/shopping.dart#L29) (bool) · [`intakeLinked`](../lib/models/shopping.dart#L30) (bool purchased,) · [`purchaseBatchId`](../lib/models/shopping.dart#L31) (String? intakeChangeId, purchaseReference,) · [`contributors`](../lib/models/shopping.dart#L32) (List<String>)

- **class [`RecipeShoppingResult`](../lib/models/shopping.dart#L35)**
  - 변수: [`alreadyPlanned`](../lib/models/shopping.dart#L41) (bool) · [`unknown`](../lib/models/shopping.dart#L43) (List<String>) · [`hasMissing`](../lib/models/shopping.dart#L44) (getter)
  - 메서드: [`matches()`](../lib/models/shopping.dart#L46)

- **class [`MealPlan`](../lib/models/shopping.dart#L54)**
  - 변수: [`title`](../lib/models/shopping.dart#L60) (String id,) · [`recipes`](../lib/models/shopping.dart#L61) (List<Recipe>)
  - 메서드: [`toJson()`](../lib/models/shopping.dart#L62)

- **class [`ManualShoppingEntry`](../lib/models/shopping.dart#L76)**
  - 변수: [`unit`](../lib/models/shopping.dart#L82) (String name,) · [`quantity`](../lib/models/shopping.dart#L83) (double?) · [`id`](../lib/models/shopping.dart#L84) (getter)
  - 메서드: [`toJson()`](../lib/models/shopping.dart#L85)


### [`lib/screens/assistant_screen.dart`](../lib/screens/assistant_screen.dart)

- **class [`OpenShoppingListIntent`](../lib/screens/assistant_screen.dart#L21)** : `Intent`
- **class [`AssistantScreen`](../lib/screens/assistant_screen.dart#L25)** : `StatefulWidget`
  - 변수: [`store`](../lib/screens/assistant_screen.dart#L35) (InventoryStore) · [`selectedBatchId`](../lib/screens/assistant_screen.dart#L36) (String?) · [`recipe`](../lib/screens/assistant_screen.dart#L37) (Recipe?) · [`recipeStep`](../lib/screens/assistant_screen.dart#L38) (int?) · [`initialText`](../lib/screens/assistant_screen.dart#L39) (String?) · [`aiService`](../lib/screens/assistant_screen.dart#L40) (AiService?)

- **class [`_AssistantCard`](../lib/screens/assistant_screen.dart#L45)**
  - 변수: [`text`](../lib/screens/assistant_screen.dart#L60) (String) · [`batches`](../lib/screens/assistant_screen.dart#L61) (List<InventoryBatch>) · [`recipes`](../lib/screens/assistant_screen.dart#L62) (List<Recipe>) · [`proposal`](../lib/screens/assistant_screen.dart#L63) (PreparedAssistantAction?) · [`plan`](../lib/screens/assistant_screen.dart#L64) (AssistantActionPlan?) · [`planStepEnabled`](../lib/screens/assistant_screen.dart#L65) (List<bool>) · [`lightCommand`](../lib/screens/assistant_screen.dart#L69) (AssistantCommand?) · [`shoppingRecipe`](../lib/screens/assistant_screen.dart#L70) (Recipe?) · [`shoppingPreview`](../lib/screens/assistant_screen.dart#L71) (RecipeShoppingResult?) · [`choosingShoppingRecipe`](../lib/screens/assistant_screen.dart#L72) (getter) · [`original`](../lib/screens/assistant_screen.dart#L75) (String) · [`voice`](../lib/screens/assistant_screen.dart#L76) (bool) · [`guideItem`](../lib/screens/assistant_screen.dart#L77) (String?) · [`cookingRecipe`](../lib/screens/assistant_screen.dart#L78) (Recipe?) · [`closed`](../lib/screens/assistant_screen.dart#L79) (bool) · [`undoId`](../lib/screens/assistant_screen.dart#L80) (String?) · [`planUndoIds`](../lib/screens/assistant_screen.dart#L81) (List<String>) · [`shoppingUndoRevision`](../lib/screens/assistant_screen.dart#L82) (int?)

- **class [`_AssistantScreenState`](../lib/screens/assistant_screen.dart#L85)** : `State<AssistantScreen>`
  - 변수: [`service`](../lib/screens/assistant_screen.dart#L86) (AssistantService) · [`shopping`](../lib/screens/assistant_screen.dart#L90) (ShoppingStore) · [`input`](../lib/screens/assistant_screen.dart#L91) (TextEditingController) · [`inputFocus`](../lib/screens/assistant_screen.dart#L92) (FocusNode) · [`scroll`](../lib/screens/assistant_screen.dart#L93) (ScrollController) · [`speech`](../lib/screens/assistant_screen.dart#L94) (SpeechToText) · [`tts`](../lib/screens/assistant_screen.dart#L95) (FlutterTts) · [`cards`](../lib/screens/assistant_screen.dart#L96) · [`busy`](../lib/screens/assistant_screen.dart#L97) (bool) · [`_lastCookingActive`](../lib/screens/assistant_screen.dart#L103) (bool) · [`_aiPreference`](../lib/screens/assistant_screen.dart#L104) · [`_privacyReady`](../lib/screens/assistant_screen.dart#L105) (Future<void>) · [`_preferences`](../lib/screens/assistant_screen.dart#L106) (SharedPreferences?) · [`_savingAiMode`](../lib/screens/assistant_screen.dart#L107) (bool) · [`_aiStatus`](../lib/screens/assistant_screen.dart#L108) (AiConnectionStatus?) · [`error`](../lib/screens/assistant_screen.dart#L109) (String?) · [`failedInput`](../lib/screens/assistant_screen.dart#L110) (String?) · [`failedVoice`](../lib/screens/assistant_screen.dart#L111) (bool) · [`requestContext`](../lib/screens/assistant_screen.dart#L112) (String?) · [`memoryRevision`](../lib/screens/assistant_screen.dart#L113) (int) · [`progress`](../lib/screens/assistant_screen.dart#L114) (String) · [`selectedRecipe`](../lib/screens/assistant_screen.dart#L121) (Recipe?) · [`hasActiveCookingSession`](../lib/screens/assistant_screen.dart#L122) (getter) · [`selectedRecipeStep`](../lib/screens/assistant_screen.dart#L128) (getter) · [`followups`](../lib/screens/assistant_screen.dart#L1256) (getter)
  - 메서드: [`checkRequestContext()`](../lib/screens/assistant_screen.dart#L115) · [`_loadAiMode()`](../lib/screens/assistant_screen.dart#L169) · [`_loadAiStatus()`](../lib/screens/assistant_screen.dart#L183) · [`addCard()`](../lib/screens/assistant_screen.dart#L192) · [`saveDraft()`](../lib/screens/assistant_screen.dart#L238) · [`syncConversation()`](../lib/screens/assistant_screen.dart#L240) · [`rememberReply()`](../lib/screens/assistant_screen.dart#L262) · [`restoreConversation()`](../lib/screens/assistant_screen.dart#L269) · [`compose()`](../lib/screens/assistant_screen.dart#L282) · [`read()`](../lib/screens/assistant_screen.dart#L290) · [`listen()`](../lib/screens/assistant_screen.dart#L302) · [`submit()`](../lib/screens/assistant_screen.dart#L359) · [`dispatch()`](../lib/screens/assistant_screen.dart#L490) · [`execute()`](../lib/screens/assistant_screen.dart#L729) · [`executePlan()`](../lib/screens/assistant_screen.dart#L748) · [`recipeAt()`](../lib/screens/assistant_screen.dart#L1007) · [`askShoppingRecipe()`](../lib/screens/assistant_screen.dart#L1010) · [`recipeShoppingText()`](../lib/screens/assistant_screen.dart#L1026) · [`prepareRecipeShopping()`](../lib/screens/assistant_screen.dart#L1043) · [`addShopping()`](../lib/screens/assistant_screen.dart#L1069) · [`startCooking()`](../lib/screens/assistant_screen.dart#L1127) · [`cooking()`](../lib/screens/assistant_screen.dart#L1183) · [`safely()`](../lib/screens/assistant_screen.dart#L1237) · [`contextSummary()`](../lib/screens/assistant_screen.dart#L1278) · [`conversationOptions()`](../lib/screens/assistant_screen.dart#L1351) · [`_aiStatusPill()`](../lib/screens/assistant_screen.dart#L1799) · [`_planIntentLabel()`](../lib/screens/assistant_screen.dart#L1856) · [`_planActionBadge()`](../lib/screens/assistant_screen.dart#L1871) · [`cardWidget()`](../lib/screens/assistant_screen.dart#L1899)


### [`lib/screens/batch_form.dart`](../lib/screens/batch_form.dart)

- **class [`BatchForm`](../lib/screens/batch_form.dart#L13)** : `StatefulWidget`
  - 변수: [`initial`](../lib/screens/batch_form.dart#L24) (InventoryBatch?) · [`confirmSave`](../lib/screens/batch_form.dart#L25) (bool) · [`store`](../lib/screens/batch_form.dart#L26) (InventoryStore?) · [`candidate`](../lib/screens/batch_form.dart#L27) (CandidatePhotoContext?) · [`restoration`](../lib/screens/batch_form.dart#L28) (IntakePhotoRequest?) · [`recoveredPhoto`](../lib/screens/batch_form.dart#L29) (String?) · [`photoService`](../lib/screens/batch_form.dart#L30) (IngredientPhotoService?)

- **class [`_BatchFormState`](../lib/screens/batch_form.dart#L35)** : `State<BatchForm>`
  - 변수: [`form`](../lib/screens/batch_form.dart#L36) (GlobalKey<FormState>) · [`name`](../lib/screens/batch_form.dart#L37) (TextEditingController) · [`quantity`](../lib/screens/batch_form.dart#L38) (TextEditingController) · [`unit`](../lib/screens/batch_form.dart#L41) (String) · [`storage`](../lib/screens/batch_form.dart#L42) (StorageType) · [`status`](../lib/screens/batch_form.dart#L43) (ExpiryStatus) · [`date`](../lib/screens/batch_form.dart#L45) (DateTime?) · [`openedStatus`](../lib/screens/batch_form.dart#L46) (OpenedStatus) · [`quantityMode`](../lib/screens/batch_form.dart#L48) (QuantityMode) · [`stockLevel`](../lib/screens/batch_form.dart#L50) (StockLevel) · [`category`](../lib/screens/batch_form.dart#L51) (String) · [`saving`](../lib/screens/batch_form.dart#L52) (bool) · [`pickingPhoto`](../lib/screens/batch_form.dart#L53) (bool) · [`photoFile`](../lib/screens/batch_form.dart#L54) (String?) · [`photos`](../lib/screens/batch_form.dart#L55) · [`initialMode`](../lib/screens/batch_form.dart#L56) (bool?) · [`draftPhotos`](../lib/screens/batch_form.dart#L57) · [`storageEdited`](../lib/screens/batch_form.dart#L59) (bool) · [`allowExit`](../lib/screens/batch_form.dart#L60) (bool) · [`askingToLeave`](../lib/screens/batch_form.dart#L61) (bool) · [`initialDraft`](../lib/screens/batch_form.dart#L62) (Map<String, Object?>) · [`draftState`](../lib/screens/batch_form.dart#L63) (getter) · [`hasChanges`](../lib/screens/batch_form.dart#L76) (getter)
  - 메서드: [`requestLeave()`](../lib/screens/batch_form.dart#L78) · [`draftChanged()`](../lib/screens/batch_form.dart#L141) · [`loadDefaultStorage()`](../lib/screens/batch_form.dart#L145) · [`pickPhoto()`](../lib/screens/batch_form.dart#L163) · [`discardDraftPhotos()`](../lib/screens/batch_form.dart#L201) · [`save()`](../lib/screens/batch_form.dart#L553)

- 함수 [`storageLabel()`](../lib/screens/batch_form.dart#L632)
- 함수 [`expiryLabel()`](../lib/screens/batch_form.dart#L637)
- 함수 [`dateText()`](../lib/screens/batch_form.dart#L642)
- 함수 [`quantityText()`](../lib/screens/batch_form.dart#L644)
- 함수 [`dateSourceLabel()`](../lib/screens/batch_form.dart#L647)
- 함수 [`expiryText()`](../lib/screens/batch_form.dart#L654)

### [`lib/screens/capacity_screen.dart`](../lib/screens/capacity_screen.dart)

- **class [`CapacityScreen`](../lib/screens/capacity_screen.dart#L9)** : `StatefulWidget`
  - 변수: [`store`](../lib/screens/capacity_screen.dart#L11) (InventoryStore)

- **class [`_CapacityScreenState`](../lib/screens/capacity_screen.dart#L16)** : `State<CapacityScreen>`
  - 변수: [`_service`](../lib/screens/capacity_screen.dart#L17) (CapacityService) · [`_demo`](../lib/screens/capacity_screen.dart#L18) (bool) · [`_data`](../lib/screens/capacity_screen.dart#L19) (CapacityData?) · [`_storage`](../lib/screens/capacity_screen.dart#L20) (StorageType) · [`_busy`](../lib/screens/capacity_screen.dart#L21) (bool) · [`_error`](../lib/screens/capacity_screen.dart#L22) (String?)
  - 메서드: [`_load()`](../lib/screens/capacity_screen.dart#L29) · [`_place()`](../lib/screens/capacity_screen.dart#L45) · [`_number()`](../lib/screens/capacity_screen.dart#L46) · [`_save()`](../lib/screens/capacity_screen.dart#L47) · [`_copy()`](../lib/screens/capacity_screen.dart#L65) · [`_prepareDemo()`](../lib/screens/capacity_screen.dart#L345) · [`_editDimensions()`](../lib/screens/capacity_screen.dart#L391)


### [`lib/screens/guide_screen.dart`](../lib/screens/guide_screen.dart)

- **class [`GuideScreen`](../lib/screens/guide_screen.dart#L7)** : `StatefulWidget`
  - 변수: [`store`](../lib/screens/guide_screen.dart#L15) (InventoryStore) · [`itemName`](../lib/screens/guide_screen.dart#L16) (String? batchId,) · [`onRecipes`](../lib/screens/guide_screen.dart#L17) (VoidCallback?)

- **class [`_GuideScreenState`](../lib/screens/guide_screen.dart#L22)** : `State<GuideScreen>`
  - 변수: [`region`](../lib/screens/guide_screen.dart#L23) (String) · [`part`](../lib/screens/guide_screen.dart#L23) (String)
  - 메서드: [`open()`](../lib/screens/guide_screen.dart#L24) · [`source()`](../lib/screens/guide_screen.dart#L111)


### [`lib/screens/home_screen.dart`](../lib/screens/home_screen.dart)

- **class [`HomeScreen`](../lib/screens/home_screen.dart#L39)** : `StatefulWidget`
  - 변수: [`store`](../lib/screens/home_screen.dart#L41) (InventoryStore) · [`aiService`](../lib/screens/home_screen.dart#L42) (AiService?)

- **class [`HomeScreenState`](../lib/screens/home_screen.dart#L47)** : `State<HomeScreen>`
  - 변수: [`reminders`](../lib/screens/home_screen.dart#L48) (ReminderService) · [`quickInput`](../lib/screens/home_screen.dart#L49) (TextEditingController) · [`servings`](../lib/screens/home_screen.dart#L50) (int) · [`maxMinutes`](../lib/screens/home_screen.dart#L50) (int) · [`preferences`](../lib/screens/home_screen.dart#L51) (String) · [`equipment`](../lib/screens/home_screen.dart#L52) (String) · [`preferenceVersion`](../lib/screens/home_screen.dart#L53) (int) · [`resultConditions`](../lib/screens/home_screen.dart#L54) (Map<String, String>) · [`resultConversation`](../lib/screens/home_screen.dart#L55) (Map<String, AssistantCommand>) · [`currentConditions`](../lib/screens/home_screen.dart#L98) (getter) · [`selectedBatchIds`](../lib/screens/home_screen.dart#L154) (Set<String>) · [`selectingIngredients`](../lib/screens/home_screen.dart#L155) (bool) · [`useSelectedIngredients`](../lib/screens/home_screen.dart#L155) (bool) · [`selectionDemo`](../lib/screens/home_screen.dart#L156) (bool?) · [`recommendationEpoch`](../lib/screens/home_screen.dart#L157) (int) · [`inventoryStamp`](../lib/screens/home_screen.dart#L158) (String) · [`defaultStorage`](../lib/screens/home_screen.dart#L159) (StorageType) · [`selectedBatches`](../lib/screens/home_screen.dart#L212) (getter) · [`selectedIngredient`](../lib/screens/home_screen.dart#L215) (getter) · [`opened`](../lib/screens/home_screen.dart#L242) (bool) · [`list`](../lib/screens/home_screen.dart#L242) (bool) · [`busy`](../lib/screens/home_screen.dart#L242) (bool) · [`networkBusy`](../lib/screens/home_screen.dart#L243) (bool) · [`tab`](../lib/screens/home_screen.dart#L244) (int) · [`_shoppingViewKey`](../lib/screens/home_screen.dart#L245) (Key?) · [`storage`](../lib/screens/home_screen.dart#L246) (StorageType) · [`query`](../lib/screens/home_screen.dart#L247) (String) · [`aiError`](../lib/screens/home_screen.dart#L247) (String) · [`recipes`](../lib/screens/home_screen.dart#L248) (List<Recipe>) · [`allergies`](../lib/screens/home_screen.dart#L249) (List<String>) · [`_ownedAi`](../lib/screens/home_screen.dart#L250) (AiService?) · [`ai`](../lib/screens/home_screen.dart#L251) (getter) · [`_aiStatus`](../lib/screens/home_screen.dart#L252) (AiConnectionStatus?) · [`rescueBrief`](../lib/screens/home_screen.dart#L253) (ExpiringRescueBrief?) · [`rescueError`](../lib/screens/home_screen.dart#L254) (String) · [`expiringSoonBatches`](../lib/screens/home_screen.dart#L256) (getter) · [`store`](../lib/screens/home_screen.dart#L350) (getter) · [`recipesKey`](../lib/screens/home_screen.dart#L351) (getter)
  - 메서드: [`conversationConditions()`](../lib/screens/home_screen.dart#L57) · [`shareRecommendationContext()`](../lib/screens/home_screen.dart#L75) · [`discussRecipe()`](../lib/screens/home_screen.dart#L90) · [`manageCookingPreferences()`](../lib/screens/home_screen.dart#L109) · [`_stamp()`](../lib/screens/home_screen.dart#L160) · [`inventoryChanged()`](../lib/screens/home_screen.dart#L171) · [`resetSelection()`](../lib/screens/home_screen.dart#L188) · [`cleanupRemovedPhotos()`](../lib/screens/home_screen.dart#L204) · [`toggleIngredient()`](../lib/screens/home_screen.dart#L219) · [`enterKitchen()`](../lib/screens/home_screen.dart#L229) · [`refreshAiStatus()`](../lib/screens/home_screen.dart#L264) · [`rescueExpiringItems()`](../lib/screens/home_screen.dart#L269) · [`didChangeAppLifecycleState()`](../lib/screens/home_screen.dart#L377) · [`loadPreferences()`](../lib/screens/home_screen.dart#L384) · [`saveRecipes()`](../lib/screens/home_screen.dart#L426) · [`resumeCooking()`](../lib/screens/home_screen.dart#L438) · [`run()`](../lib/screens/home_screen.dart#L508) · [`fridge()`](../lib/screens/home_screen.dart#L886) · [`add()`](../lib/screens/home_screen.dart#L917) · [`quickActionSheet()`](../lib/screens/home_screen.dart#L924) · [`detail()`](../lib/screens/home_screen.dart#L1236) · [`aiPage()`](../lib/screens/home_screen.dart#L1260) · [`_recipeOverlayPill()`](../lib/screens/home_screen.dart#L1770) · [`reviseRecipe()`](../lib/screens/home_screen.dart#L1796) · [`recommend()`](../lib/screens/home_screen.dart#L1980) · [`missingRecipeIngredients()`](../lib/screens/home_screen.dart#L2038) · [`purchasedIntake()`](../lib/screens/home_screen.dart#L2050) · [`openShoppingList()`](../lib/screens/home_screen.dart#L2089) · [`shoppingPage()`](../lib/screens/home_screen.dart#L2101) · [`openQuickAssistant()`](../lib/screens/home_screen.dart#L2108) · [`showInventorySummary()`](../lib/screens/home_screen.dart#L2114) · [`openPage()`](../lib/screens/home_screen.dart#L2219) · [`_settingsIcon()`](../lib/screens/home_screen.dart#L2222) · [`settings()`](../lib/screens/home_screen.dart#L2233) · [`editAllergies()`](../lib/screens/home_screen.dart#L2496)

- **class [`DetailScreen`](../lib/screens/home_screen.dart#L2535)** : `StatelessWidget`
  - 변수: [`store`](../lib/screens/home_screen.dart#L2542) (InventoryStore) · [`batchId`](../lib/screens/home_screen.dart#L2543) (String) · [`onRecipes`](../lib/screens/home_screen.dart#L2544) (VoidCallback?)
  - 메서드: [`consume()`](../lib/screens/home_screen.dart#L2921)

- **class [`HistoryScreen`](../lib/screens/home_screen.dart#L2987)** : `StatelessWidget`
  - 변수: [`store`](../lib/screens/home_screen.dart#L2989) (InventoryStore)

- **class [`_DetailFact`](../lib/screens/home_screen.dart#L3051)** : `StatelessWidget`
  - 변수: [`value`](../lib/screens/home_screen.dart#L3053) (String label,)


### [`lib/screens/household_screen.dart`](../lib/screens/household_screen.dart)

- **class [`HouseholdScreen`](../lib/screens/household_screen.dart#L9)** : `StatefulWidget`
  - 변수: [`store`](../lib/screens/household_screen.dart#L11) (InventoryStore)

- **class [`_HouseholdScreenState`](../lib/screens/household_screen.dart#L16)** : `State<HouseholdScreen>`
  - 변수: [`service`](../lib/screens/household_screen.dart#L17) (HouseholdService) · [`members`](../lib/screens/household_screen.dart#L18) (List<String>) · [`selected`](../lib/screens/household_screen.dart#L19) (int) · [`enabled`](../lib/screens/household_screen.dart#L20) (bool) · [`busy`](../lib/screens/household_screen.dart#L20) (bool) · [`result`](../lib/screens/household_screen.dart#L21) (String? error,) · [`input`](../lib/screens/household_screen.dart#L22) (TextEditingController) · [`preview`](../lib/screens/household_screen.dart#L23) (HouseholdSnapshot?) · [`_demo`](../lib/screens/household_screen.dart#L24) (bool) · [`key`](../lib/screens/household_screen.dart#L25) (getter)
  - 메서드: [`_onStoreChanged()`](../lib/screens/household_screen.dart#L26) · [`load()`](../lib/screens/household_screen.dart#L37) · [`run()`](../lib/screens/household_screen.dart#L65) · [`toggle()`](../lib/screens/household_screen.dart#L87) · [`editMembers()`](../lib/screens/household_screen.dart#L117) · [`exportSnapshot()`](../lib/screens/household_screen.dart#L166) · [`importSnapshot()`](../lib/screens/household_screen.dart#L221)


### [`lib/screens/insights_screen.dart`](../lib/screens/insights_screen.dart)

- **class [`ConsumptionTotal`](../lib/screens/insights_screen.dart#L13)**
  - 변수: [`unit`](../lib/screens/insights_screen.dart#L15) (String name,) · [`consumed`](../lib/screens/insights_screen.dart#L16) (double) · [`wasted`](../lib/screens/insights_screen.dart#L16) (double) · [`wasteEvents`](../lib/screens/insights_screen.dart#L17) (int)

- 함수 [`calculateConsumption()`](../lib/screens/insights_screen.dart#L20)
- **class [`InsightsScreen`](../lib/screens/insights_screen.dart#L69)** : `StatefulWidget`
  - 변수: [`store`](../lib/screens/insights_screen.dart#L71) (InventoryStore) · [`aiService`](../lib/screens/insights_screen.dart#L72) (AiService?)

- **class [`_InsightsScreenState`](../lib/screens/insights_screen.dart#L77)** : `State<InsightsScreen>`
  - 변수: [`_ai`](../lib/screens/insights_screen.dart#L78) (AiService) · [`_aiBusy`](../lib/screens/insights_screen.dart#L79) (bool) · [`_requestEpoch`](../lib/screens/insights_screen.dart#L80) (int) · [`_aiError`](../lib/screens/insights_screen.dart#L81) (String?) · [`_advice`](../lib/screens/insights_screen.dart#L82) (InsightAdvice?) · [`_adviceFacts`](../lib/screens/insights_screen.dart#L83) (List<Map<String, Object>>) · [`_recipes`](../lib/screens/insights_screen.dart#L84) (List<Recipe>) · [`showSuggestions`](../lib/screens/insights_screen.dart#L85) (bool) · [`dailyAllowed`](../lib/screens/insights_screen.dart#L85) (bool) · [`frequency`](../lib/screens/insights_screen.dart#L86) (String) · [`todayKey`](../lib/screens/insights_screen.dart#L87) (getter)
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
  - 변수: [`store`](../lib/screens/intake_screen.dart#L268) (InventoryStore) · [`aiService`](../lib/screens/intake_screen.dart#L269) (AiService?)

- **class [`_IntakeScreenState`](../lib/screens/intake_screen.dart#L275)** : `State<IntakeScreen>`
  - 변수: [`_ownedAi`](../lib/screens/intake_screen.dart#L276) (AiService?) · [`ai`](../lib/screens/intake_screen.dart#L277) (getter) · [`busy`](../lib/screens/intake_screen.dart#L278) (bool) · [`visionScanning`](../lib/screens/intake_screen.dart#L279) (bool) · [`error`](../lib/screens/intake_screen.dart#L280) (String) · [`createdPhotos`](../lib/screens/intake_screen.dart#L281) · [`_quickStaples`](../lib/screens/intake_screen.dart#L430)
  - 메서드: [`manual()`](../lib/screens/intake_screen.dart#L290) · [`scan()`](../lib/screens/intake_screen.dart#L322) · [`scanVision()`](../lib/screens/intake_screen.dart#L350) · [`_quickAddStaple()`](../lib/screens/intake_screen.dart#L441) · [`choice()`](../lib/screens/intake_screen.dart#L659)

- 함수 [`receiptCandidates()`](../lib/screens/intake_screen.dart#L792)
- **class [`CandidateScreen`](../lib/screens/intake_screen.dart#L847)** : `StatefulWidget`
  - 변수: [`store`](../lib/screens/intake_screen.dart#L862) (InventoryStore) · [`source`](../lib/screens/intake_screen.dart#L863) (String rawText,) · [`drafts`](../lib/screens/intake_screen.dart#L864) (List<InventoryBatch>?) · [`candidates`](../lib/screens/intake_screen.dart#L865) (List<IntakeCandidate>?) · [`returnChangeId`](../lib/screens/intake_screen.dart#L866) (bool) · [`receiptDigest`](../lib/screens/intake_screen.dart#L867) (String?) · [`aiService`](../lib/screens/intake_screen.dart#L868) (AiService?) · [`restoration`](../lib/screens/intake_screen.dart#L869) (IntakePhotoRequest?) · [`recoveredPhoto`](../lib/screens/intake_screen.dart#L870) (String?) · [`photoService`](../lib/screens/intake_screen.dart#L871) (IngredientPhotoService?)

- **class [`_CandidateScreenState`](../lib/screens/intake_screen.dart#L876)** : `State<CandidateScreen>`
  - 변수: [`_ownedAi`](../lib/screens/intake_screen.dart#L877) (AiService?) · [`ai`](../lib/screens/intake_screen.dart#L878) (getter) · [`sourceText`](../lib/screens/intake_screen.dart#L879) (TextEditingController) · [`allowExit`](../lib/screens/intake_screen.dart#L880) (bool) · [`exitPrompt`](../lib/screens/intake_screen.dart#L881) (bool) · [`drafts`](../lib/screens/intake_screen.dart#L882) (List<InventoryBatch>) · [`chosen`](../lib/screens/intake_screen.dart#L887) (Set<String>) · [`initialMode`](../lib/screens/intake_screen.dart#L888) (bool) · [`createdPhotos`](../lib/screens/intake_screen.dart#L910) · [`busy`](../lib/screens/intake_screen.dart#L926) (bool) · [`evidence`](../lib/screens/intake_screen.dart#L927) · [`needsReview`](../lib/screens/intake_screen.dart#L928) · [`aiMessage`](../lib/screens/intake_screen.dart#L929) (String) · [`aiParsing`](../lib/screens/intake_screen.dart#L930) (bool)
  - 메서드: [`editCandidate()`](../lib/screens/intake_screen.dart#L932) · [`structureReceipt()`](../lib/screens/intake_screen.dart#L996) · [`save()`](../lib/screens/intake_screen.dart#L1220)

- 함수 [`localIntakeCandidates()`](../lib/screens/intake_screen.dart#L1313)
- **class [`VoiceScreen`](../lib/screens/intake_screen.dart#L1377)** : `StatefulWidget`
  - 변수: [`store`](../lib/screens/intake_screen.dart#L1379) (InventoryStore) · [`initialText`](../lib/screens/intake_screen.dart#L1380) (String)

- **class [`_VoiceScreenState`](../lib/screens/intake_screen.dart#L1385)** : `State<VoiceScreen>`
  - 변수: [`speech`](../lib/screens/intake_screen.dart#L1386) (SpeechToText) · [`ai`](../lib/screens/intake_screen.dart#L1387) (AiService) · [`text`](../lib/screens/intake_screen.dart#L1388) (TextEditingController) · [`busy`](../lib/screens/intake_screen.dart#L1389) (bool) · [`listening`](../lib/screens/intake_screen.dart#L1390) (bool) · [`_startingListen`](../lib/screens/intake_screen.dart#L1391) (bool) · [`message`](../lib/screens/intake_screen.dart#L1392) (String)
  - 메서드: [`listen()`](../lib/screens/intake_screen.dart#L1401) · [`previewLocal()`](../lib/screens/intake_screen.dart#L1447) · [`previewAi()`](../lib/screens/intake_screen.dart#L1480)


### [`lib/screens/order_import_screen.dart`](../lib/screens/order_import_screen.dart)

- **class [`OrderLine`](../lib/screens/order_import_screen.dart#L11)**
  - 변수: [`id`](../lib/screens/order_import_screen.dart#L21) (String) · [`unit`](../lib/screens/order_import_screen.dart#L22) (String name,) · [`received`](../lib/screens/order_import_screen.dart#L23) (double? ordered,) · [`cancelled`](../lib/screens/order_import_screen.dart#L24) (bool selected,)
  - 메서드: [`toJson()`](../lib/screens/order_import_screen.dart#L25)

- **class [`OrderPreview`](../lib/screens/order_import_screen.dart#L45)**
  - 변수: [`source`](../lib/screens/order_import_screen.dart#L52) (String id,) · [`status`](../lib/screens/order_import_screen.dart#L53) (String) · [`lines`](../lib/screens/order_import_screen.dart#L54) (List<OrderLine>)
  - 메서드: [`toJson()`](../lib/screens/order_import_screen.dart#L55)

- 함수 [`parseOrderJson()`](../lib/screens/order_import_screen.dart#L82)
- 함수 [`admittedOrderQuantity()`](../lib/screens/order_import_screen.dart#L155)
- 함수 [`buildOrderAdmission()`](../lib/screens/order_import_screen.dart#L175)
- 함수 [`orderApprovalId()`](../lib/screens/order_import_screen.dart#L227)
- **class [`OrderImportScreen`](../lib/screens/order_import_screen.dart#L233)** : `StatefulWidget`
  - 변수: [`store`](../lib/screens/order_import_screen.dart#L235) (InventoryStore)

- **class [`_OrderImportScreenState`](../lib/screens/order_import_screen.dart#L240)** : `State<OrderImportScreen>`
  - 변수: [`screenDemo`](../lib/screens/order_import_screen.dart#L241) (bool) · [`pending`](../lib/screens/order_import_screen.dart#L242) (List<OrderPreview>) · [`busy`](../lib/screens/order_import_screen.dart#L243) (bool) · [`physicallyReceived`](../lib/screens/order_import_screen.dart#L243) (bool) · [`error`](../lib/screens/order_import_screen.dart#L244) (String?) · [`selected`](../lib/screens/order_import_screen.dart#L245) (OrderPreview?) · [`key`](../lib/screens/order_import_screen.dart#L246) (getter)
  - 메서드: [`checkMode()`](../lib/screens/order_import_screen.dart#L247) · [`storeChanged()`](../lib/screens/order_import_screen.dart#L253) · [`load()`](../lib/screens/order_import_screen.dart#L270) · [`_saveMutation()`](../lib/screens/order_import_screen.dart#L291) · [`persist()`](../lib/screens/order_import_screen.dart#L312) · [`import()`](../lib/screens/order_import_screen.dart#L323) · [`paste()`](../lib/screens/order_import_screen.dart#L522) · [`edit()`](../lib/screens/order_import_screen.dart#L563) · [`approve()`](../lib/screens/order_import_screen.dart#L659)


### [`lib/screens/recipe_screen.dart`](../lib/screens/recipe_screen.dart)

- **class [`RecipeScreen`](../lib/screens/recipe_screen.dart#L15)** : `StatefulWidget`
  - 변수: [`recipe`](../lib/screens/recipe_screen.dart#L22) (Recipe) · [`store`](../lib/screens/recipe_screen.dart#L23) (InventoryStore) · [`autoResume`](../lib/screens/recipe_screen.dart#L24) (bool)

- **class [`_RecipeScreenState`](../lib/screens/recipe_screen.dart#L29)** : `State<RecipeScreen>`
  - 변수: [`_mode`](../lib/screens/recipe_screen.dart#L30) (String) · [`_sessionId`](../lib/screens/recipe_screen.dart#L31) (String?) · [`_step`](../lib/screens/recipe_screen.dart#L32) (int) · [`_busy`](../lib/screens/recipe_screen.dart#L33) (bool) · [`_paused`](../lib/screens/recipe_screen.dart#L34) (bool) · [`_error`](../lib/screens/recipe_screen.dart#L35) (String?) · [`_amounts`](../lib/screens/recipe_screen.dart#L36) (Map<String, TextEditingController>) · [`_usageRevisions`](../lib/screens/recipe_screen.dart#L37) (Map<String, int>) · [`_tts`](../lib/screens/recipe_screen.dart#L38) (FlutterTts) · [`_speaking`](../lib/screens/recipe_screen.dart#L39) (bool) · [`_startingTts`](../lib/screens/recipe_screen.dart#L40) (bool) · [`_sessionRecipe`](../lib/screens/recipe_screen.dart#L41) (Recipe?) · [`_displayServings`](../lib/screens/recipe_screen.dart#L42) (int?) · [`recipe`](../lib/screens/recipe_screen.dart#L43) (getter) · [`_currentServings`](../lib/screens/recipe_screen.dart#L44) (getter) · [`_servingScale`](../lib/screens/recipe_screen.dart#L46) (getter) · [`_canResume`](../lib/screens/recipe_screen.dart#L196) (getter)
  - 메서드: [`_onStoreChanged()`](../lib/screens/recipe_screen.dart#L49) · [`_assistant()`](../lib/screens/recipe_screen.dart#L65) · [`_returnToDetail()`](../lib/screens/recipe_screen.dart#L139) · [`_run()`](../lib/screens/recipe_screen.dart#L159) · [`_session()`](../lib/screens/recipe_screen.dart#L183) · [`_save()`](../lib/screens/recipe_screen.dart#L191) · [`_start()`](../lib/screens/recipe_screen.dart#L204) · [`_move()`](../lib/screens/recipe_screen.dart#L273) · [`_matches()`](../lib/screens/recipe_screen.dart#L294) · [`_batches()`](../lib/screens/recipe_screen.dart#L301) · [`_availability()`](../lib/screens/recipe_screen.dart#L322) · [`_readStep()`](../lib/screens/recipe_screen.dart#L354) · [`_stopReading()`](../lib/screens/recipe_screen.dart#L399) · [`_sendMissing()`](../lib/screens/recipe_screen.dart#L408) · [`_prepareUsage()`](../lib/screens/recipe_screen.dart#L445) · [`_apply()`](../lib/screens/recipe_screen.dart#L484) · [`_end()`](../lib/screens/recipe_screen.dart#L538) · [`_details()`](../lib/screens/recipe_screen.dart#L696) · [`_cooking()`](../lib/screens/recipe_screen.dart#L924) · [`_usage()`](../lib/screens/recipe_screen.dart#L1103)


### [`lib/screens/reminder_settings_screen.dart`](../lib/screens/reminder_settings_screen.dart)

- **class [`ReminderSettingsScreen`](../lib/screens/reminder_settings_screen.dart#L8)** : `StatefulWidget`
  - 변수: [`store`](../lib/screens/reminder_settings_screen.dart#L10) (InventoryStore)

- **class [`_ReminderSettingsScreenState`](../lib/screens/reminder_settings_screen.dart#L15)** : `State<ReminderSettingsScreen>`
  - 변수: [`enabled`](../lib/screens/reminder_settings_screen.dart#L17) (bool) · [`allowed`](../lib/screens/reminder_settings_screen.dart#L17) (bool) · [`busy`](../lib/screens/reminder_settings_screen.dart#L17) (bool) · [`scheduleFailed`](../lib/screens/reminder_settings_screen.dart#L18) (bool) · [`days`](../lib/screens/reminder_settings_screen.dart#L19) (int) · [`time`](../lib/screens/reminder_settings_screen.dart#L20) (TimeOfDay)
  - 메서드: [`didChangeAppLifecycleState()`](../lib/screens/reminder_settings_screen.dart#L35) · [`refreshPermission()`](../lib/screens/reminder_settings_screen.dart#L39) · [`load()`](../lib/screens/reminder_settings_screen.dart#L50) · [`save()`](../lib/screens/reminder_settings_screen.dart#L82) · [`saveChange()`](../lib/screens/reminder_settings_screen.dart#L97)


### [`lib/screens/shopping_screen.dart`](../lib/screens/shopping_screen.dart)

- **enum [`_ShoppingMall`](../lib/screens/shopping_screen.dart#L15)**
  - 변수: [`label`](../lib/screens/shopping_screen.dart#L21) (String) · [`cart`](../lib/screens/shopping_screen.dart#L31) (getter)
  - 메서드: [`search()`](../lib/screens/shopping_screen.dart#L23)

- **class [`ShoppingScreen`](../lib/screens/shopping_screen.dart#L38)** : `StatefulWidget`
  - 변수: [`store`](../lib/screens/shopping_screen.dart#L46) (InventoryStore) · [`onIntake`](../lib/screens/shopping_screen.dart#L47) (VoidCallback)

- **class [`_ShoppingScreenState`](../lib/screens/shopping_screen.dart#L54)** : `State<ShoppingScreen>`
  - 변수: [`shopping`](../lib/screens/shopping_screen.dart#L55) (ShoppingStore) · [`busy`](../lib/screens/shopping_screen.dart#L56) (bool) · [`loading`](../lib/screens/shopping_screen.dart#L56) (bool) · [`error`](../lib/screens/shopping_screen.dart#L57) (String?) · [`demo`](../lib/screens/shopping_screen.dart#L58) (bool)
  - 메서드: [`inventoryChanged()`](../lib/screens/shopping_screen.dart#L66) · [`load()`](../lib/screens/shopping_screen.dart#L77) · [`run()`](../lib/screens/shopping_screen.dart#L99) · [`purchaseIntake()`](../lib/screens/shopping_screen.dart#L462) · [`addManual()`](../lib/screens/shopping_screen.dart#L483) · [`chooseMall()`](../lib/screens/shopping_screen.dart#L561) · [`openShoppingPage()`](../lib/screens/shopping_screen.dart#L621) · [`searchCoupang()`](../lib/screens/shopping_screen.dart#L630) · [`linkIntake()`](../lib/screens/shopping_screen.dart#L655)


### [`lib/services/ai_service.dart`](../lib/services/ai_service.dart)

- **class [`AiConnectionStatus`](../lib/services/ai_service.dart#L9)**
  - 변수: [`configured`](../lib/services/ai_service.dart#L17) (bool) · [`reachable`](../lib/services/ai_service.dart#L18) (bool) · [`model`](../lib/services/ai_service.dart#L19) (String?) · [`upstreamStatus`](../lib/services/ai_service.dart#L20) (String) · [`supportsVision`](../lib/services/ai_service.dart#L21) (bool) · [`badgeLabel`](../lib/services/ai_service.dart#L23) (getter)

- **class [`StorageRescueTip`](../lib/services/ai_service.dart#L31)**
  - 변수: [`item`](../lib/services/ai_service.dart#L33) (String) · [`tip`](../lib/services/ai_service.dart#L34) (String)

- **class [`ExpiringRescueBrief`](../lib/services/ai_service.dart#L37)**
  - 변수: [`summary`](../lib/services/ai_service.dart#L43) (String) · [`suggestedPreference`](../lib/services/ai_service.dart#L44) (String) · [`storageTips`](../lib/services/ai_service.dart#L45) (List<StorageRescueTip>)

- **class [`AiService`](../lib/services/ai_service.dart#L50)**
  - 변수: [`_recipeSequence`](../lib/services/ai_service.dart#L51) (int) · [`maxVisionImageBytes`](../lib/services/ai_service.dart#L52) (int) · [`allowedVisionMimes`](../lib/services/ai_service.dart#L53) (Set<String>) · [`_client`](../lib/services/ai_service.dart#L74) (http.Client) · [`_format`](../lib/services/ai_service.dart#L75) (String _baseUrl, _apiKey, _model,) · [`_proxyToken`](../lib/services/ai_service.dart#L76) (String) · [`isConfigured`](../lib/services/ai_service.dart#L77) (getter) · [`configuredModel`](../lib/services/ai_service.dart#L78) (getter) · [`isLoopbackProxy`](../lib/services/ai_service.dart#L79) (getter) · [`initialStatus`](../lib/services/ai_service.dart#L85) (getter) · [`_allergenGroups`](../lib/services/ai_service.dart#L724) (Map<String, Set<String>>) · [`demoRecipes`](../lib/services/ai_service.dart#L806) (getter)
  - 메서드: [`checkConnectionStatus()`](../lib/services/ai_service.dart#L107) · [`requestStructured()`](../lib/services/ai_service.dart#L177) · [`requestStructuredWithImage()`](../lib/services/ai_service.dart#L237) · [`_httpFailureMessage()`](../lib/services/ai_service.dart#L328) · [`rescueExpiring()`](../lib/services/ai_service.dart#L336) · [`_recommendationInventory()`](../lib/services/ai_service.dart#L404) · [`recommend()`](../lib/services/ai_service.dart#L457) · [`_extractPayload()`](../lib/services/ai_service.dart#L660) · [`_allergenTokens()`](../lib/services/ai_service.dart#L754) · [`_canonicalAllergen()`](../lib/services/ai_service.dart#L765) · [`nameMatchesAllergies()`](../lib/services/ai_service.dart#L772) · [`hasDeclaredAllergen()`](../lib/services/ai_service.dart#L800)


### [`lib/services/assistant_service.dart`](../lib/services/assistant_service.dart)

- **class [`AssistantService`](../lib/services/assistant_service.dart#L10)**
  - 변수: [`store`](../lib/services/assistant_service.dart#L19) (InventoryStore) · [`ai`](../lib/services/assistant_service.dart#L20) (AiService) · [`memory`](../lib/services/assistant_service.dart#L21) (AssistantMemory) · [`_executed`](../lib/services/assistant_service.dart#L22) (Set<String>) · [`lastRecipes`](../lib/services/assistant_service.dart#L23) (getter) · [`_sequence`](../lib/services/assistant_service.dart#L30) (int) · [`_disposed`](../lib/services/assistant_service.dart#L31) (bool) · [`_shoppingDestination`](../lib/services/assistant_service.dart#L39) (RegExp) · [`_missingIngredients`](../lib/services/assistant_service.dart#L40) (RegExp) · [`_clauseSplitter`](../lib/services/assistant_service.dart#L57) (RegExp) · [`_nonVerbalGoWords`](../lib/services/assistant_service.dart#L61) (Set<String>) · [`_allowedPlanIntents`](../lib/services/assistant_service.dart#L74) (Set<AssistantIntent>) · [`requestContext`](../lib/services/assistant_service.dart#L862) (getter) · [`_protectedKoreanNouns`](../lib/services/assistant_service.dart#L1021) (Set<String>)
  - 메서드: [`selectRecipe()`](../lib/services/assistant_service.dart#L29) · [`nextId()`](../lib/services/assistant_service.dart#L32) · [`isMultiItemIntake()`](../lib/services/assistant_service.dart#L44) · [`_splitMultiStepClauses()`](../lib/services/assistant_service.dart#L88) · [`_actionFamily()`](../lib/services/assistant_service.dart#L119) · [`looksLikeMultiStep()`](../lib/services/assistant_service.dart#L160) · [`_normalizeLocalClause()`](../lib/services/assistant_service.dart#L183) · [`_stepLabel()`](../lib/services/assistant_service.dart#L230) · [`planMultiStep()`](../lib/services/assistant_service.dart#L255) · [`selectBatch()`](../lib/services/assistant_service.dart#L439) · [`startCooking()`](../lib/services/assistant_service.dart#L447) · [`interpret()`](../lib/services/assistant_service.dart#L467) · [`_explicitRecommendationBatches()`](../lib/services/assistant_service.dart#L590) · [`_pendingReply()`](../lib/services/assistant_service.dart#L628) · [`inventoryContext()`](../lib/services/assistant_service.dart#L700) · [`_promptInventory()`](../lib/services/assistant_service.dart#L723) · [`_boundedItems()`](../lib/services/assistant_service.dart#L780) · [`_recentTurns()`](../lib/services/assistant_service.dart#L792) · [`_commandContext()`](../lib/services/assistant_service.dart#L795) · [`_needsHistory()`](../lib/services/assistant_service.dart#L803) · [`_interpretationHistory()`](../lib/services/assistant_service.dart#L808) · [`_recipeContext()`](../lib/services/assistant_service.dart#L839) · [`recommendationConditions()`](../lib/services/assistant_service.dart#L871) · [`_recipeShoppingCommand()`](../lib/services/assistant_service.dart#L952) · [`_mentionedStorage()`](../lib/services/assistant_service.dart#L999) · [`parseLocal()`](../lib/services/assistant_service.dart#L1100) · [`search()`](../lib/services/assistant_service.dart#L1379) · [`expiring()`](../lib/services/assistant_service.dart#L1399) · [`_groundInventoryTarget()`](../lib/services/assistant_service.dart#L1414) · [`_matchingBatches()`](../lib/services/assistant_service.dart#L1457) · [`prepare()`](../lib/services/assistant_service.dart#L1468) · [`execute()`](../lib/services/assistant_service.dart#L1568) · [`coach()`](../lib/services/assistant_service.dart#L1620) · [`converse()`](../lib/services/assistant_service.dart#L1636)


### [`lib/services/capacity_service.dart`](../lib/services/capacity_service.dart)

- **class [`BoxDimensions`](../lib/services/capacity_service.dart#L8)**
  - 변수: [`depthCm`](../lib/services/capacity_service.dart#L14) (double widthCm, heightCm,) · [`valid`](../lib/services/capacity_service.dart#L15) (getter) · [`litres`](../lib/services/capacity_service.dart#L19) (getter)
  - 메서드: [`toJson()`](../lib/services/capacity_service.dart#L20)

- **class [`PackageMeasurement`](../lib/services/capacity_service.dart#L32)**
  - 변수: [`batchId`](../lib/services/capacity_service.dart#L43) (String) · [`box`](../lib/services/capacity_service.dart#L44) (BoxDimensions) · [`packages`](../lib/services/capacity_service.dart#L45) (int) · [`quantityAtMeasurement`](../lib/services/capacity_service.dart#L46) (double) · [`unitAtMeasurement`](../lib/services/capacity_service.dart#L47) (String) · [`source`](../lib/services/capacity_service.dart#L48) (String) · [`quantityModeAtMeasurement`](../lib/services/capacity_service.dart#L49) (QuantityMode?) · [`stockLevelAtMeasurement`](../lib/services/capacity_service.dart#L50) (StockLevel?) · [`litres`](../lib/services/capacity_service.dart#L51) (getter) · [`valid`](../lib/services/capacity_service.dart#L52) (getter)
  - 메서드: [`matches()`](../lib/services/capacity_service.dart#L53) · [`toJson()`](../lib/services/capacity_service.dart#L61)

- **class [`CapacityEstimate`](../lib/services/capacity_service.dart#L90)**
  - 변수: [`knownLitres`](../lib/services/capacity_service.dart#L98) (double capacityLitres,) · [`staleCount`](../lib/services/capacity_service.dart#L99) (int totalCount, measuredCount,) · [`unknownCount`](../lib/services/capacity_service.dart#L100) (getter) · [`coverage`](../lib/services/capacity_service.dart#L101) (getter) · [`ratio`](../lib/services/capacity_service.dart#L102) (getter) · [`arithmeticRemaining`](../lib/services/capacity_service.dart#L103) (getter)

- 함수 [`estimateCapacity()`](../lib/services/capacity_service.dart#L106)
- **class [`CapacityData`](../lib/services/capacity_service.dart#L136)**
  - 변수: [`spaces`](../lib/services/capacity_service.dart#L144) (Map<StorageType, BoxDimensions>) · [`spaceSources`](../lib/services/capacity_service.dart#L145) (Map<StorageType, String>) · [`measurements`](../lib/services/capacity_service.dart#L146) (Map<String, PackageMeasurement>)
  - 메서드: [`toJson()`](../lib/services/capacity_service.dart#L147)

- **class [`CapacityService`](../lib/services/capacity_service.dart#L171)**
  - 메서드: [`_key()`](../lib/services/capacity_service.dart#L172) · [`load()`](../lib/services/capacity_service.dart#L173) · [`save()`](../lib/services/capacity_service.dart#L182)


### [`lib/services/cooking_preferences.dart`](../lib/services/cooking_preferences.dart)

- **class [`CookingPreferences`](../lib/services/cooking_preferences.dart#L4)**
  - 변수: [`preferences`](../lib/services/cooking_preferences.dart#L6) (String) · [`equipment`](../lib/services/cooking_preferences.dart#L7) (String)
  - 메서드: [`_key()`](../lib/services/cooking_preferences.dart#L9) · [`load()`](../lib/services/cooking_preferences.dart#L12) · [`save()`](../lib/services/cooking_preferences.dart#L20) · [`clear()`](../lib/services/cooking_preferences.dart#L38)


### [`lib/services/household_service.dart`](../lib/services/household_service.dart)

- **class [`HouseholdSnapshot`](../lib/services/household_service.dart#L6)**
  - 변수: [`id`](../lib/services/household_service.dart#L13) (String) · [`generatedAt`](../lib/services/household_service.dart#L14) (DateTime) · [`batches`](../lib/services/household_service.dart#L15) (List<InventoryBatch>) · [`targetDemo`](../lib/services/household_service.dart#L16) (bool) · [`requestId`](../lib/services/household_service.dart#L17) (getter)

- **class [`HouseholdService`](../lib/services/household_service.dart#L21)**
  - 변수: [`store`](../lib/services/household_service.dart#L23) (InventoryStore)
  - 메서드: [`exportSnapshot()`](../lib/services/household_service.dart#L24) · [`preview()`](../lib/services/household_service.dart#L43) · [`alreadyImported()`](../lib/services/household_service.dart#L165) · [`importApproved()`](../lib/services/household_service.dart#L171)

- 함수 [`_strictDate()`](../lib/services/household_service.dart#L206)

### [`lib/services/ingredient_photo_service.dart`](../lib/services/ingredient_photo_service.dart)

- **class [`IngredientPhotoService`](../lib/services/ingredient_photo_service.dart#L15)**
  - 변수: [`directory`](../lib/services/ingredient_photo_service.dart#L17) (Directory?) · [`picker`](../lib/services/ingredient_photo_service.dart#L18) (PendingImagePicker?) · [`_validName`](../lib/services/ingredient_photo_service.dart#L19) (RegExp)
  - 메서드: [`_folder()`](../lib/services/ingredient_photo_service.dart#L23) · [`pickGallery()`](../lib/services/ingredient_photo_service.dart#L36) · [`importPickedFile()`](../lib/services/ingredient_photo_service.dart#L45) · [`importFile()`](../lib/services/ingredient_photo_service.dart#L91) · [`_writePhoto()`](../lib/services/ingredient_photo_service.dart#L120) · [`resolvePath()`](../lib/services/ingredient_photo_service.dart#L139) · [`deleteDraft()`](../lib/services/ingredient_photo_service.dart#L151) · [`discardUnreferenced()`](../lib/services/ingredient_photo_service.dart#L158)


### [`lib/services/insight_ai_service.dart`](../lib/services/insight_ai_service.dart)

- **class [`InsightAdvice`](../lib/services/insight_ai_service.dart#L5)**
  - 변수: [`text`](../lib/services/insight_ai_service.dart#L7) (String) · [`evidenceIds`](../lib/services/insight_ai_service.dart#L8) (List<String>)

- **class [`InsightAiService`](../lib/services/insight_ai_service.dart#L13)**
  - 변수: [`ai`](../lib/services/insight_ai_service.dart#L15) (AiService)
  - 메서드: [`explain()`](../lib/services/insight_ai_service.dart#L17)


### [`lib/services/intake_ai_service.dart`](../lib/services/intake_ai_service.dart)

- **class [`IntakeCandidate`](../lib/services/intake_ai_service.dart#L8)**
  - 변수: [`batch`](../lib/services/intake_ai_service.dart#L14) (InventoryBatch) · [`evidence`](../lib/services/intake_ai_service.dart#L15) (String) · [`needsQuantityReview`](../lib/services/intake_ai_service.dart#L16) (bool)

- **class [`IntakeAiService`](../lib/services/intake_ai_service.dart#L20)**
  - 변수: [`ai`](../lib/services/intake_ai_service.dart#L22) (AiService) · [`_allowedCategories`](../lib/services/intake_ai_service.dart#L49) · [`_allowedUnits`](../lib/services/intake_ai_service.dart#L64)
  - 메서드: [`parse()`](../lib/services/intake_ai_service.dart#L24) · [`parseImage()`](../lib/services/intake_ai_service.dart#L66) · [`_canonicalUnit()`](../lib/services/intake_ai_service.dart#L103) · [`_parseCalendarDate()`](../lib/services/intake_ai_service.dart#L116) · [`decodeVision()`](../lib/services/intake_ai_service.dart#L133) · [`_normalizeWhitespace()`](../lib/services/intake_ai_service.dart#L218) · [`decode()`](../lib/services/intake_ai_service.dart#L221)


### [`lib/services/inventory_store.dart`](../lib/services/inventory_store.dart)

- **class [`DuplicateReceipt`](../lib/services/inventory_store.dart#L11)**
  - 변수: [`previousChange`](../lib/services/inventory_store.dart#L13) (InventoryChange)

- **class [`InventoryStore`](../lib/services/inventory_store.dart#L18)** : `ChangeNotifier`
  - 변수: [`_factory`](../lib/services/inventory_store.dart#L26) (DatabaseFactory?) · [`databasePath`](../lib/services/inventory_store.dart#L27) (String?) · [`_db`](../lib/services/inventory_store.dart#L29) (Database?) · [`_initializing`](../lib/services/inventory_store.dart#L30) (Future<void>?) · [`_queue`](../lib/services/inventory_store.dart#L31) (Future<void>) · [`_batches`](../lib/services/inventory_store.dart#L32) (List<InventoryBatch>) · [`_history`](../lib/services/inventory_store.dart#L33) (List<InventoryChange>) · [`_cookingSession`](../lib/services/inventory_store.dart#L34) (Map<String, dynamic>?) · [`_isDemo`](../lib/services/inventory_store.dart#L35) (bool) · [`_disposed`](../lib/services/inventory_store.dart#L36) (bool) · [`_counter`](../lib/services/inventory_store.dart#L37) (int) · [`_instanceId`](../lib/services/inventory_store.dart#L38) (int) · [`batches`](../lib/services/inventory_store.dart#L40) (getter) · [`history`](../lib/services/inventory_store.dart#L41) (getter) · [`activeBatches`](../lib/services/inventory_store.dart#L42) (getter) · [`isDemo`](../lib/services/inventory_store.dart#L44) (getter) · [`now`](../lib/services/inventory_store.dart#L45) (getter) · [`isInitialized`](../lib/services/inventory_store.dart#L46) (getter) · [`canUndo`](../lib/services/inventory_store.dart#L47) (getter) · [`cookingSession`](../lib/services/inventory_store.dart#L51) (getter) · [`_mode`](../lib/services/inventory_store.dart#L56) (getter) · [`_database`](../lib/services/inventory_store.dart#L57) (getter)
  - 메서드: [`_newId()`](../lib/services/inventory_store.dart#L58) · [`referencedPhotoFiles()`](../lib/services/inventory_store.dart#L62) · [`initialize()`](../lib/services/inventory_store.dart#L90) · [`_initialize()`](../lib/services/inventory_store.dart#L92) · [`_createReceiptTable()`](../lib/services/inventory_store.dart#L161) · [`_reload()`](../lib/services/inventory_store.dart#L166) · [`_serial()`](../lib/services/inventory_store.dart#L205) · [`_find()`](../lib/services/inventory_store.dart#L212) · [`_validate()`](../lib/services/inventory_store.dart#L217) · [`_alreadyApplied()`](../lib/services/inventory_store.dart#L240) · [`_write()`](../lib/services/inventory_store.dart#L249) · [`_checkMode()`](../lib/services/inventory_store.dart#L372) · [`add()`](../lib/services/inventory_store.dart#L378) · [`addMany()`](../lib/services/inventory_store.dart#L407) · [`addReceipt()`](../lib/services/inventory_store.dart#L418) · [`_addMany()`](../lib/services/inventory_store.dart#L436) · [`update()`](../lib/services/inventory_store.dart#L472) · [`delete()`](../lib/services/inventory_store.dart#L506) · [`consume()`](../lib/services/inventory_store.dart#L529) · [`_deduct()`](../lib/services/inventory_store.dart#L556) · [`applyUsage()`](../lib/services/inventory_store.dart#L570) · [`_applyUsage()`](../lib/services/inventory_store.dart#L581) · [`saveCookingSession()`](../lib/services/inventory_store.dart#L614) · [`saveCookingSessionIfCurrent()`](../lib/services/inventory_store.dart#L617) · [`_readCookingSession()`](../lib/services/inventory_store.dart#L628) · [`_persistCookingSession()`](../lib/services/inventory_store.dart#L640) · [`applyCookingUsage()`](../lib/services/inventory_store.dart#L673) · [`undo()`](../lib/services/inventory_store.dart#L708) · [`undoMany()`](../lib/services/inventory_store.dart#L760) · [`setDemoMode()`](../lib/services/inventory_store.dart#L835) · [`resetDemo()`](../lib/services/inventory_store.dart#L845) · [`clearAll()`](../lib/services/inventory_store.dart#L897) · [`close()`](../lib/services/inventory_store.dart#L924)

- 함수 [`demoInventory()`](../lib/services/inventory_store.dart#L946)
  - 메서드: [`item()`](../lib/services/inventory_store.dart#L948)


### [`lib/services/pending_image_picker.dart`](../lib/services/pending_image_picker.dart)

- **enum [`IntakePhotoUse`](../lib/services/pending_image_picker.dart#L14)**
- **class [`CandidatePhotoContext`](../lib/services/pending_image_picker.dart#L17)**
  - 변수: [`text`](../lib/services/pending_image_picker.dart#L29) (String source,) · [`batches`](../lib/services/pending_image_picker.dart#L30) (List<InventoryBatch>) · [`createdPhotos`](../lib/services/pending_image_picker.dart#L31) (Set<String> chosen, needsReview,) · [`evidence`](../lib/services/pending_image_picker.dart#L32) (Map<String, String>) · [`editIndex`](../lib/services/pending_image_picker.dart#L33) (int?) · [`receiptDigest`](../lib/services/pending_image_picker.dart#L34) (String?)
  - 메서드: [`toJson()`](../lib/services/pending_image_picker.dart#L36)

- **class [`IntakePhotoRequest`](../lib/services/pending_image_picker.dart#L63)**
  - 변수: [`use`](../lib/services/pending_image_picker.dart#L72) (IntakePhotoUse) · [`demo`](../lib/services/pending_image_picker.dart#L73) (bool) · [`original`](../lib/services/pending_image_picker.dart#L74) (InventoryBatch?) · [`form`](../lib/services/pending_image_picker.dart#L75) (Map<String, dynamic>?) · [`draftPhotos`](../lib/services/pending_image_picker.dart#L76) (Set<String>) · [`candidate`](../lib/services/pending_image_picker.dart#L77) (CandidatePhotoContext?) · [`temporaryPhotos`](../lib/services/pending_image_picker.dart#L79) (getter) · [`hasValidContext`](../lib/services/pending_image_picker.dart#L83) (getter)
  - 메서드: [`toJson()`](../lib/services/pending_image_picker.dart#L120)

- **class [`PendingImagePicker`](../lib/services/pending_image_picker.dart#L145)**
  - 변수: [`instance`](../lib/services/pending_image_picker.dart#L156) (PendingImagePicker) · [`preferenceKey`](../lib/services/pending_image_picker.dart#L157) · [`_picker`](../lib/services/pending_image_picker.dart#L158) (ImagePicker) · [`_android`](../lib/services/pending_image_picker.dart#L159) (bool) · [`_active`](../lib/services/pending_image_picker.dart#L162) (bool) · [`_device`](../lib/services/pending_image_picker.dart#L165) (MethodChannel) · [`_uuid`](../lib/services/pending_image_picker.dart#L179) · [`_galleryFolder`](../lib/services/pending_image_picker.dart#L181) (RegExp) · [`_cameraFile`](../lib/services/pending_image_picker.dart#L182) (RegExp)
  - 메서드: [`_appIsResumed()`](../lib/services/pending_image_picker.dart#L163) · [`_lostResult()`](../lib/services/pending_image_picker.dart#L167) · [`_ownedPickerFile()`](../lib/services/pending_image_picker.dart#L187) · [`_deleteReturnedFile()`](../lib/services/pending_image_picker.dart#L214) · [`select()`](../lib/services/pending_image_picker.dart#L232) · [`recover()`](../lib/services/pending_image_picker.dart#L299)


### [`lib/services/receipt_privacy.dart`](../lib/services/receipt_privacy.dart)

- 함수 [`receiptFingerprint()`](../lib/services/receipt_privacy.dart#L6)
- 함수 [`redactReceipt()`](../lib/services/receipt_privacy.dart#L34)

### [`lib/services/reminder_service.dart`](../lib/services/reminder_service.dart)

- 함수 [`expirySchedule()`](../lib/services/reminder_service.dart#L9)
- **class [`ReminderService`](../lib/services/reminder_service.dart#L73)**
  - 변수: [`channel`](../lib/services/reminder_service.dart#L74) (MethodChannel) · [`store`](../lib/services/reminder_service.dart#L84) (InventoryStore) · [`_timer`](../lib/services/reminder_service.dart#L86) (Timer?) · [`_queue`](../lib/services/reminder_service.dart#L87) (Future<void>) · [`_disposed`](../lib/services/reminder_service.dart#L88) (bool)
  - 메서드: [`clearPostedNotifications()`](../lib/services/reminder_service.dart#L76) · [`attach()`](../lib/services/reminder_service.dart#L89) · [`refresh()`](../lib/services/reminder_service.dart#L100) · [`sync()`](../lib/services/reminder_service.dart#L105)


### [`lib/services/shopping_store.dart`](../lib/services/shopping_store.dart)

- **class [`ShoppingStore`](../lib/services/shopping_store.dart#L11)** : `ChangeNotifier`
  - 변수: [`inventory`](../lib/services/shopping_store.dart#L15) (InventoryStore) · [`_queues`](../lib/services/shopping_store.dart#L16) (Map<String, Future<void>>) · [`_manual`](../lib/services/shopping_store.dart#L17) (List<ManualShoppingEntry>) · [`_plans`](../lib/services/shopping_store.dart#L18) (List<MealPlan>) · [`_purchased`](../lib/services/shopping_store.dart#L19) (Set<String>) · [`_purchaseAmounts`](../lib/services/shopping_store.dart#L20) (Map<String, double?>) · [`_purchaseRefs`](../lib/services/shopping_store.dart#L21) (Map<String, String>) · [`_closedAdmissions`](../lib/services/shopping_store.dart#L22) (Map<String, Set<String>>) · [`_activeAdds`](../lib/services/shopping_store.dart#L23) (Map<String, InventoryChange>?) · [`_addsByPurchase`](../lib/services/shopping_store.dart#L24) (Map<String, List<InventoryChange>>) · [`_purchaseWrites`](../lib/services/shopping_store.dart#L25) (Map<String, int>) · [`_sequence`](../lib/services/shopping_store.dart#L26) (int) · [`_intakeAdmissions`](../lib/services/shopping_store.dart#L27) (Map<String, Map<String, double>>) · [`_disposed`](../lib/services/shopping_store.dart#L28) (bool) · [`_undoReceiptIds`](../lib/services/shopping_store.dart#L29) (String? _undoBefore, _undoAfter, _undoKey,) · [`_undoRevision`](../lib/services/shopping_store.dart#L30) (int) · [`_undoPurchaseRefs`](../lib/services/shopping_store.dart#L31) (Set<String>) · [`_undoChain`](../lib/services/shopping_store.dart#L33) (bool) · [`_undoChainStarted`](../lib/services/shopping_store.dart#L33) (bool) · [`_currentPurchaseRefs`](../lib/services/shopping_store.dart#L42) (getter) · [`canUndo`](../lib/services/shopping_store.dart#L45) (getter) · [`undoRevision`](../lib/services/shopping_store.dart#L49) (getter) · [`_mode`](../lib/services/shopping_store.dart#L50) (getter) · [`storageKey`](../lib/services/shopping_store.dart#L51) (getter) · [`plans`](../lib/services/shopping_store.dart#L52) (getter) · [`items`](../lib/services/shopping_store.dart#L53) (getter) · [`purchasedForIntake`](../lib/services/shopping_store.dart#L56) (getter) · [`unquantifiedIngredients`](../lib/services/shopping_store.dart#L74) (getter) · [`expiredPlanBatches`](../lib/services/shopping_store.dart#L92) (getter) · [`_legacyPurchaseId`](../lib/services/shopping_store.dart#L564) (RegExp) · [`_additions`](../lib/services/shopping_store.dart#L744) (getter) · [`_activePurchaseReceiptIds`](../lib/services/shopping_store.dart#L771) (getter)
  - 메서드: [`beginUndoChain()`](../lib/services/shopping_store.dart#L36) · [`endUndoChain()`](../lib/services/shopping_store.dart#L41) · [`initialize()`](../lib/services/shopping_store.dart#L108) · [`reload()`](../lib/services/shopping_store.dart#L109) · [`_reloadNow()`](../lib/services/shopping_store.dart#L120) · [`_encoded()`](../lib/services/shopping_store.dart#L214) · [`_save()`](../lib/services/shopping_store.dart#L228) · [`_change()`](../lib/services/shopping_store.dart#L233) · [`addManual()`](../lib/services/shopping_store.dart#L323) · [`previewRecipeShopping()`](../lib/services/shopping_store.dart#L354) · [`addRecipeToPlan()`](../lib/services/shopping_store.dart#L359) · [`removePlan()`](../lib/services/shopping_store.dart#L453) · [`removeRecipe()`](../lib/services/shopping_store.dart#L455) · [`_startPurchase()`](../lib/services/shopping_store.dart#L470) · [`_reference()`](../lib/services/shopping_store.dart#L477) · [`_forgetPurchase()`](../lib/services/shopping_store.dart#L480) · [`_retireReceivedManual()`](../lib/services/shopping_store.dart#L498) · [`setPurchased()`](../lib/services/shopping_store.dart#L518) · [`removeItem()`](../lib/services/shopping_store.dart#L534) · [`linkableIntakes()`](../lib/services/shopping_store.dart#L566) · [`markIntakeLinked()`](../lib/services/shopping_store.dart#L578) · [`clear()`](../lib/services/shopping_store.dart#L591) · [`undoLast()`](../lib/services/shopping_store.dart#L602) · [`_calculate()`](../lib/services/shopping_store.dart#L631) · [`_normalizedName()`](../lib/services/shopping_store.dart#L738) · [`_sameName()`](../lib/services/shopping_store.dart#L739) · [`_invalidateReceiptIndex()`](../lib/services/shopping_store.dart#L742) · [`_indexReceipts()`](../lib/services/shopping_store.dart#L749) · [`_recordedAmounts()`](../lib/services/shopping_store.dart#L809) · [`hasIntake()`](../lib/services/shopping_store.dart#L845) · [`_fullyIntakeLinked()`](../lib/services/shopping_store.dart#L846) · [`markPurchasedIntakeLinked()`](../lib/services/shopping_store.dart#L850)


### [`lib/services/storage_preferences.dart`](../lib/services/storage_preferences.dart)

- 함수 [`preferredStorage()`](../lib/services/storage_preferences.dart#L5)

### [`lib/widgets/ai_status_banner.dart`](../lib/widgets/ai_status_banner.dart)

- **class [`AiStatusBadge`](../lib/widgets/ai_status_banner.dart#L10)** : `StatelessWidget`
  - 변수: [`status`](../lib/widgets/ai_status_banner.dart#L12) (AiConnectionStatus) · [`onRefresh`](../lib/widgets/ai_status_banner.dart#L13) (VoidCallback?)

- **class [`ExpiringRescueCard`](../lib/widgets/ai_status_banner.dart#L116)** : `StatelessWidget`
  - 변수: [`expiringBatches`](../lib/widgets/ai_status_banner.dart#L127) (List<InventoryBatch>) · [`aiConfigured`](../lib/widgets/ai_status_banner.dart#L128) (bool) · [`busy`](../lib/widgets/ai_status_banner.dart#L129) (bool) · [`brief`](../lib/widgets/ai_status_banner.dart#L130) (ExpiringRescueBrief?) · [`error`](../lib/widgets/ai_status_banner.dart#L131) (String) · [`onRescue`](../lib/widgets/ai_status_banner.dart#L132) (VoidCallback)


### [`lib/widgets/common.dart`](../lib/widgets/common.dart)

- 함수 [`informUndo()`](../lib/widgets/common.dart#L6)
- 함수 [`inform()`](../lib/widgets/common.dart#L45)
- 함수 [`confirm()`](../lib/widgets/common.dart#L50)
- **class [`InfoBox`](../lib/widgets/common.dart#L75)** : `StatelessWidget`
  - 변수: [`text`](../lib/widgets/common.dart#L77) (String) · [`icon`](../lib/widgets/common.dart#L78) (IconData)


### [`lib/widgets/coupang_search_options.dart`](../lib/widgets/coupang_search_options.dart)

- **class [`CoupangSearchOptions`](../lib/widgets/coupang_search_options.dart#L4)** : `StatefulWidget`
  - 변수: [`ingredient`](../lib/widgets/coupang_search_options.dart#L12) (String) · [`searchLink`](../lib/widgets/coupang_search_options.dart#L13) (Uri)

- **class [`_CoupangSearchOptionsState`](../lib/widgets/coupang_search_options.dart#L20)** : `State<CoupangSearchOptions>`
  - 변수: [`opening`](../lib/widgets/coupang_search_options.dart#L21) (bool) · [`feedback`](../lib/widgets/coupang_search_options.dart#L22) (String?)
  - 메서드: [`open()`](../lib/widgets/coupang_search_options.dart#L24) · [`copy()`](../lib/widgets/coupang_search_options.dart#L38)


### [`lib/widgets/inventory_browser.dart`](../lib/widgets/inventory_browser.dart)

- **enum [`_Order`](../lib/widgets/inventory_browser.dart#L10)**
- **enum [`_ExpiryFilter`](../lib/widgets/inventory_browser.dart#L12)**
- **class [`InventoryBrowser`](../lib/widgets/inventory_browser.dart#L17)** : `StatefulWidget`
  - 변수: [`store`](../lib/widgets/inventory_browser.dart#L31) (InventoryStore) · [`initialStorage`](../lib/widgets/inventory_browser.dart#L32) (StorageType) · [`onStorageChanged`](../lib/widgets/inventory_browser.dart#L33) (ValueChanged<StorageType>?) · [`onOpen`](../lib/widgets/inventory_browser.dart#L34) (ValueChanged<InventoryBatch>) · [`onAdd`](../lib/widgets/inventory_browser.dart#L35) (VoidCallback) · [`onAddToShopping`](../lib/widgets/inventory_browser.dart#L36) (ValueChanged<String>?) · [`selectedIds`](../lib/widgets/inventory_browser.dart#L37) (Set<String>) · [`onToggleSelection`](../lib/widgets/inventory_browser.dart#L38) (ValueChanged<InventoryBatch>?) · [`selecting`](../lib/widgets/inventory_browser.dart#L39) (bool) · [`onSelectionModeChanged`](../lib/widgets/inventory_browser.dart#L40) (VoidCallback?)

- **class [`_InventoryBrowserState`](../lib/widgets/inventory_browser.dart#L46)** : `State<InventoryBrowser>`
  - 변수: [`_search`](../lib/widgets/inventory_browser.dart#L47) (TextEditingController) · [`_storage`](../lib/widgets/inventory_browser.dart#L48) (StorageType) · [`_searchStorage`](../lib/widgets/inventory_browser.dart#L56) (StorageType?) · [`_category`](../lib/widgets/inventory_browser.dart#L57) (String) · [`_order`](../lib/widgets/inventory_browser.dart#L58) (_Order) · [`_expiry`](../lib/widgets/inventory_browser.dart#L59) (_ExpiryFilter) · [`_list`](../lib/widgets/inventory_browser.dart#L60) (bool) · [`_organizing`](../lib/widgets/inventory_browser.dart#L61) (bool) · [`_filtersExpanded`](../lib/widgets/inventory_browser.dart#L62) (bool) · [`_searchExpanded`](../lib/widgets/inventory_browser.dart#L63) (bool) · [`_saving`](../lib/widgets/inventory_browser.dart#L64) (bool) · [`_dragging`](../lib/widgets/inventory_browser.dart#L65) (InventoryBatch?) · [`_dragMode`](../lib/widgets/inventory_browser.dart#L66) (bool?) · [`_dragRequest`](../lib/widgets/inventory_browser.dart#L67) (String?) · [`_shelves`](../lib/widgets/inventory_browser.dart#L69) · [`_shelfNames`](../lib/widgets/inventory_browser.dart#L70) · [`_activeFilters`](../lib/widgets/inventory_browser.dart#L99) (getter) · [`_searching`](../lib/widgets/inventory_browser.dart#L103) (getter) · [`_chosung`](../lib/widgets/inventory_browser.dart#L105)
  - 메서드: [`didUpdateWidget()`](../lib/widgets/inventory_browser.dart#L73) · [`_openOrSelect()`](../lib/widgets/inventory_browser.dart#L78) · [`_place()`](../lib/widgets/inventory_browser.dart#L92) · [`_shelf()`](../lib/widgets/inventory_browser.dart#L93) · [`_shelfName()`](../lib/widgets/inventory_browser.dart#L98) · [`_toChosung()`](../lib/widgets/inventory_browser.dart#L110) · [`_matchesQuery()`](../lib/widgets/inventory_browser.dart#L122) · [`_results()`](../lib/widgets/inventory_browser.dart#L130) · [`_inventorySliver()`](../lib/widgets/inventory_browser.dart#L684) · [`_empty()`](../lib/widgets/inventory_browser.dart#L845) · [`_listTile()`](../lib/widgets/inventory_browser.dart#L882) · [`_tile()`](../lib/widgets/inventory_browser.dart#L991) · [`_draggable()`](../lib/widgets/inventory_browser.dart#L1118) · [`_selectionFrame()`](../lib/widgets/inventory_browser.dart#L1171) · [`_target()`](../lib/widgets/inventory_browser.dart#L1206) · [`_dropTray()`](../lib/widgets/inventory_browser.dart#L1228) · [`_chooseMove()`](../lib/widgets/inventory_browser.dart#L1294) · [`_move()`](../lib/widgets/inventory_browser.dart#L1367) · [`_message()`](../lib/widgets/inventory_browser.dart#L1446)

