# testovoe_zadanie
В проекте не написал сам ни строчки кода, пользовался codex, использую файлы agents.md и т.д.

Flutter-приложение с демонстрационным onboarding/paywall flow.

Проект показывает базовый сценарий доступа к основному экрану через условную подписку:
новый пользователь видит onboarding, затем paywall, после покупки или закрытия paywall
попадает на главный экран. Приложение отдельно хранит факт прохождения onboarding и
факт активной подписки через `shared_preferences`.

## Возможности

- onboarding-экран для первого входа;
- paywall с выбором месячного или годового тарифа;
- имитация покупки подписки без реального платежного провайдера;
- сохранение признака пройденного onboarding между запусками приложения;
- сохранение признака активной подписки между запусками приложения;
- повторный запуск с пройденным onboarding, но без подписки сразу открывает paywall;
- главный экран показывает разное состояние для активной и неоформленной подписки;
- widget-тесты для основных пользовательских сценариев.

## Структура проекта

```text
lib/
├── main.dart
├── data/
│   ├── onboarding/
│   │   ├── onboarding_repository.dart
│   │   └── onboarding_repository_impl.dart
│   └── subscription/
│       ├── subscription_repository.dart
│       └── subscription_repository_impl.dart
├── features/
│   ├── app_flow/
│   │   ├── app_cubit.dart
│   │   ├── app_flow_view.dart
│   │   └── app_state.dart
│   ├── home/
│   │   ├── home_cubit.dart
│   │   ├── home_state.dart
│   │   └── home_page.dart
│   ├── onboarding/
│   │   ├── onboarding_cubit.dart
│   │   ├── onboarding_state.dart
│   │   └── onboarding_page.dart
│   └── paywall/
│       ├── models/
│       │   └── subscription_plan.dart
│       ├── paywall_cubit.dart
│       ├── widgets/
│       │   └── subscription_option_card.dart
│       ├── paywall_state.dart
│       └── paywall_page.dart
└── services/
    ├── onboarding/
    │   └── onboarding_service.dart
    └── subscription/
        └── subscription_service.dart

test/
└── widget_test.dart

android/    Android-проект Flutter
ios/        iOS-проект Flutter
```

## Архитектура

Приложение построено вокруг простого feature-first подхода:

- `features/` содержит пользовательские экраны и Cubit/State конкретных сценариев;
- `services/` содержит слой бизнес-операций, который скрывает детали хранения данных от UI;
- `data/` содержит контракты и реализации доступа к данным;
- `main.dart` вручную собирает зависимости и прокидывает сервисы через `MultiRepositoryProvider`.

Основной поток приложения координируется через `AppCubit`, а действия внутри экранов
обрабатываются отдельными feature-cubit'ами.

```text
main.dart
  └─ MyApp
      └─ MultiRepositoryProvider
          └─ BlocProvider<AppCubit>
              └─ AppFlowView
                  ├─ Loading
                  ├─ OnboardingCubit → OnboardingPage
                  ├─ PaywallCubit → PaywallPage
                  └─ HomeCubit → HomePage
```

`AppCubit` хранит текущий шаг приложения:

- `loading` - проверка локальных флагов onboarding и подписки;
- `onboarding` - первый экран для нового пользователя;
- `paywall` - экран выбора подписки;
- `home` - основной экран приложения.

При запуске `AppCubit` проверяет два локальных флага:

- `has_seen_onboarding` - пользователь уже проходил onboarding;
- `has_active_subscription` - пользователь оформил подписку.

На основе этих значений выбирается стартовый экран:

```text
active subscription      → HomePage
seen onboarding only     → PaywallPage
new user                 → OnboardingPage
```

Данные проходят через цепочки:

```text
Onboarding UI → OnboardingCubit → OnboardingService → OnboardingRepository → SharedPreferencesAsync
Paywall UI    → PaywallCubit    → SubscriptionService → SubscriptionRepository → SharedPreferencesAsync
App flow      → AppCubit        → OnboardingService + SubscriptionService
```

Такой подход позволяет заменить локальное хранение или добавить реальную покупку без
переписывания экранов. Глобальный flow остается в `AppCubit`, а экранная логика не
разрастается внутри одного состояния приложения.

## Зависимости

Основные зависимости из `pubspec.yaml`:

- `flutter` - SDK и базовый UI-фреймворк;
- `flutter_bloc` - интеграция BLoC/Cubit с Flutter-виджетами;
- `bloc` - базовая логика Cubit и управления состоянием;
- `shared_preferences` - локальное хранение флагов onboarding и активной подписки;
- `cupertino_icons` - набор iOS-style иконок.

Dev-зависимости:

- `flutter_test` - тестирование Flutter-виджетов;
- `flutter_lints` - стандартные lint-правила для Flutter-проектов.

Версия Dart SDK задана в проекте как `^3.10.7`.

## Запуск проекта

Установить зависимости:

```bash
flutter pub get
```

Запустить приложение:

```bash
flutter run
```

Проверить статический анализ:

```bash
flutter analyze
```

Запустить тесты:

```bash
flutter test
```

## Тестирование

В `test/widget_test.dart` покрыты ключевые сценарии:

- новый пользователь проходит onboarding и paywall;
- пользователь закрывает paywall и попадает на главный экран без активной подписки;
- пользователь с пройденным onboarding, но без подписки стартует с paywall;
- onboarding не показывается повторно после первого прохождения;
- пользователь с активной подпиской сразу попадает на главный экран.

## Что улучшать дальше

- Подключить реальный платежный слой: `in_app_purchase`, RevenueCat или другой провайдер.
- Разделить успешную покупку, отмену и ошибку покупки на отдельные состояния UI.
- Добавить обработку ошибок для чтения/записи локального состояния.
- Расширить тесты на выбор тарифного плана, disabled-состояния и индикаторы загрузки.
- Добавить навигацию через роутер, если сценариев и экранов станет больше.
- Вынести повторяющиеся UI-решения в небольшой дизайн-системный слой.
- Добавить локализацию, если приложение должно поддерживать несколько языков.
- Подключить аналитику событий onboarding/paywall после появления реального продукта.
