# CLAUDE.md — The East's Rising Star (StableBridge)

> Проект: The East's Rising Star
> Продукт: StableBridge
> Версия: 3.0-fixed | Март 2026
> Статус: Начало разработки — Phase 1

---

## О проекте

StableBridge — non-custodial USDC кошелёк для 10M экспатов в Дубае. Пользователь хранит доллары, платит друзьям, и (позже) отправляет деньги семье в другую страну.

Под капотом: Polygon blockchain, USDC стейблкоин. Пользователь НЕ видит крипту — видит доллары, контакты, кнопку "отправить".

**Позиционирование:** "Digital dollar wallet" — НЕ "crypto", НЕ "remittance", НЕ "bank".

---

## Команда

- **Alex** — Founder, продукт/бизнес. Опыт: Dahabshiil, TALKREMIT
- **Армен (29)** — Senior Flutter + Java dev. Начинает сообщения с "это Армен."

Армен делегирует задачи Claude Code. Alex ставит задачи и ревьюит.

---

## MCP серверы (доступные инструменты)

### context7
```
Команда: npx -y @upstash/context7-mcp@latest
Назначение: Поиск актуальной документации библиотек по названию
Использование: ВСЕГДА проверяй документацию через context7 перед использованием
любой библиотеки. НЕ полагайся на знания из training data — API может измениться.
Примеры:
  - Перед использованием web3dart → ищи через context7
  - Перед Stripe API → ищи через context7
  - Перед flutter_secure_storage → ищи через context7
```

### dart
```
Команда: dart mcp-server
Назначение: Dart MCP сервер — анализ Dart/Flutter кода
Использование: Анализ, автокомплит, навигация по Dart-коду
```

### gradle-mcp
```
Команда: java -jar gradle-mcp-server-all.jar
Назначение: Gradle build tasks, dependency management
Использование: Запуск Gradle задач, проверка зависимостей backend
```

### postgres
```
Команда: npx -y @bytebase/dbhub --dsn postgresql://...
Назначение: Прямой доступ к PostgreSQL
Использование: Проверка схемы, выполнение запросов, дебаг данных
```

### gmail / google-calendar
```
Статус: ⚠️ Требует Auth — не использовать для кода, только для коммуникации
```

---

## Skills (доступные навыки)

### Обязательные к применению:
```
flutter-expert      — Следуй ВСЕМ рекомендациям по архитектуре Flutter
flutter-tester      — Пиши тесты по стандартам из этого скила
tdd                 — Применяй Test-Driven Development: тест → код → рефактор
code-review         — Перед коммитом проводи self-review по чеклисту
systematic-debugging — При ошибках: reproduce → isolate → fix → verify
```

### Безопасность (применяй для всего что касается ключей и денег):
```
owasp-mobile-security-checker — Проверяй мобильный код на OWASP уязвимости
owasp-security               — Общие security best practices
```
**Особенно критично для:**
- Хранения private keys (Keychain/Keystore)
- Передачи данных (HTTPS, certificate pinning)
- Seed phrase display/backup flow
- Подписи транзакций

### AsyncRedux скилы — НЕ ИСПОЛЬЗОВАТЬ
```
36 скилов AsyncRedux установлены, но проект использует CUBIT.
НЕ применяй AsyncRedux паттерны. Используй BLoC/Cubit.
```

---

## Технический стек

### Backend
- **Java 21** / Spring Boot 3
- Hexagonal architecture (порты и адаптеры)
- Domain layer: чистый Java, БЕЗ Spring аннотаций, БЕЗ зависимостей
- Application layer: use cases (один public method на класс)
- Infrastructure layer: Spring, Web3j, Redis, PostgreSQL
- API: REST (Spring WebFlux или MVC) + WebSocket для real-time
- Build: Gradle (Kotlin DSL)

### Mobile
- **Flutter** (latest stable)
- State management: **Cubit** (НЕ full BLoC, НЕ RxBloc, НЕ AsyncRedux, НЕ Provider)
- DI: GetIt + Injectable
- Navigation: go_router

### Flutter Dependencies (pubspec.yaml)
```yaml
dependencies:
  # State Management
  flutter_bloc:           # Cubit
  equatable:              # State comparison (avoid unnecessary rebuilds)

  # DI & Navigation
  get_it:                 # Service locator
  injectable:             # DI code generation via annotations
  go_router:              # Declarative navigation

  # Network
  dio:                    # HTTP client (interceptors, retry, logging)

  # Blockchain / Crypto
  web3dart:               # Ethereum/Polygon interaction from Dart
  bip39:                  # Mnemonic generation (12 words)
  bip32:                  # HD key derivation (BIP-44 path)
  hex:                    # Hex encoding for addresses/tx

  # Security
  flutter_secure_storage: # Keychain (iOS) / Keystore (Android) wrapper

  # QR
  qr_flutter:             # QR code generation (Receive screen)
  mobile_scanner:         # QR code scanning (Send screen)

  # UI
  google_fonts:           # Inter font
  shimmer:                # Loading skeletons while balance loads

  # On-ramp
  webview_flutter:        # Stripe/MoonPay widget embedding

  # Push
  firebase_core:
  firebase_messaging:     # FCM push notifications

  # Utils
  intl:                   # Number/date formatting ($20.50, "5 min ago")
  freezed_annotation:     # Sealed class codegen annotations
  json_annotation:        # JSON serialization annotations
  url_launcher:           # Open Polygonscan tx links

dev_dependencies:
  build_runner:           # Code generation runner
  injectable_generator:   # GetIt code generation
  freezed:                # Sealed class code generation
  json_serializable:      # JSON code generation
  bloc_test:              # Cubit testing utilities
  mocktail:               # Mocking for tests
```
ВАЖНО: перед использованием КАЖДОЙ либы — проверь актуальную версию через context7 MCP.

### Blockchain
- **Polygon PoS** (mainnet, chainId: 137)
- **USDC**: `0x3c499c542cEF5E3811e1192ce70d8cC03d5c3359`
- Web3j (Java) для backend ↔ blockchain
- web3dart / ethers (Dart) для мобильного клиента (подпись транзакций)
- RPC: Alchemy WebSocket (primary), QuickNode HTTP (fallback)

### Infrastructure
- Database: PostgreSQL
- Cache: Redis
- Push: Firebase Cloud Messaging (FCM)
- Hosting: Railway / Fly.io (бесплатный тир на старте)
- RPC: Alchemy (300M CU/month free tier)

---

## Архитектура: Backend (Hexagonal)

```
com.stablebridge/
├── domain/                    # Чистый Java, БЕЗ Spring
│   ├── model/                 # Entities, Value Objects
│   │   ├── Wallet.java
│   │   ├── WalletAddress.java (value object)
│   │   ├── Alias.java
│   │   ├── Transfer.java
│   │   ├── TransferStatus.java (enum)
│   │   └── UserId.java (value object)
│   ├── port/
│   │   ├── in/               # Use case interfaces
│   │   │   ├── RegisterWalletUseCase.java
│   │   │   ├── ResolveAliasUseCase.java
│   │   │   ├── SendTransferUseCase.java
│   │   │   ├── GetBalanceUseCase.java
│   │   │   └── GetTransactionHistoryUseCase.java
│   │   └── out/              # Repository / external service interfaces
│   │       ├── WalletRepository.java
│   │       ├── AliasRepository.java
│   │       ├── TransferRepository.java
│   │       ├── BlockchainGateway.java
│   │       └── NotificationGateway.java
│   └── exception/
│       ├── AliasAlreadyTakenException.java
│       ├── InsufficientBalanceException.java
│       └── WalletNotFoundException.java
│
├── application/               # Use case implementations
│   ├── RegisterWalletService.java
│   ├── ResolveAliasService.java
│   ├── SendTransferService.java
│   ├── GetBalanceService.java
│   └── GetTransactionHistoryService.java
│
└── infrastructure/            # Spring, Web3j, DB, etc.
    ├── web/
    │   ├── WalletController.java
    │   ├── AliasController.java
    │   ├── TransferController.java
    │   └── dto/               # Request/Response DTOs
    ├── persistence/
    │   ├── entity/            # JPA entities (@Entity)
    │   ├── JpaWalletRepository.java
    │   └── WalletRepositoryAdapter.java (implements port)
    ├── blockchain/
    │   ├── Web3jBlockchainGateway.java (implements BlockchainGateway)
    │   ├── PolygonConfig.java
    │   ├── TransactionObserver.java
    │   └── AlchemyRpcConfig.java
    ├── notification/
    │   └── FcmNotificationGateway.java
    └── config/
        ├── SecurityConfig.java
        └── WebSocketConfig.java
```

### Правила для domain layer:
- НИКАКИХ Spring аннотаций (@Service, @Repository, @Autowired)
- НИКАКИХ JPA аннотаций (@Entity, @Table, @Column)
- НИКАКИХ внешних зависимостей кроме стандартной Java
- Value Objects immutable (record или final fields)
- Domain exceptions — чистый Java

### Правила для infrastructure layer:
- JPA entities — отдельные классы от domain model
- Маппинг domain ↔ JPA через mapper классы
- Все Spring аннотации только здесь
- Controllers: thin, только маппинг DTO ↔ use case call

---

## Архитектура: Flutter (Clean Architecture, Feature-first)

### 5 фич = 5 бизнес-доменов

| Фича | Домен | Экраны |
|---|---|---|
| **wallet** | Мой кошелёк (баланс, адрес, настройки) | HomeScreen, SettingsScreen |
| **onboarding** | Вход в приложение (создать/импортировать) | WelcomeScreen, CreateWalletScreen, BackupSeedScreen, ImportWalletScreen |
| **transfer** | Движение денег (отправить, получить, история) | SendScreen, SendConfirmScreen, ReceiveScreen, TransactionDetailScreen |
| **contacts** | @alias система (поиск, регистрация) | ContactsScreen |
| **topup** | Пополнение (on-ramp Stripe/MoonPay) | TopUpScreen |

### Зависимости между фичами
```
onboarding → wallet      (создал кошелёк → переход на Home)
transfer   → contacts    (отправка → выбор контакта)
transfer   → wallet      (обновляет баланс после отправки)
topup      → wallet      (обновляет баланс после пополнения)
```
Shared entity Wallet/WalletAddress живёт в wallet/domain — другие фичи импортируют.

### Структура

```
lib/
├── app/
│   ├── app.dart                        # MaterialApp, router, theme
│   ├── router.dart                     # go_router config
│   └── theme.dart                      # Colors, typography
│
├── core/
│   ├── di/
│   │   └── injection.dart              # GetIt setup
│   ├── constants.dart                  # Contract addresses, chain ID, RPC URLs
│   ├── async_value.dart                # sealed class: Loading | Data<T> | Error
│   ├── platform/
│   │   ├── key_storage.dart            # Abstract interface
│   │   ├── key_storage_ios.dart        # Keychain implementation
│   │   └── key_storage_android.dart    # Keystore implementation
│   └── widgets/                        # Shared UI: SBButton, SBCard, SBAmountDisplay
│
├── features/
│   │
│   ├── wallet/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   ├── wallet.dart              # Wallet entity (id, address, createdAt)
│   │   │   │   └── wallet_address.dart      # Value object (validates 0x + 40 hex)
│   │   │   ├── usecases/
│   │   │   │   └── get_balance.dart         # GetBalance use case
│   │   │   └── repositories/
│   │   │       └── wallet_repository.dart   # Abstract interface
│   │   ├── data/
│   │   │   ├── repositories/
│   │   │   │   └── wallet_repository_impl.dart
│   │   │   ├── datasources/
│   │   │   │   └── alchemy_rpc_datasource.dart   # balanceOf, gas price
│   │   │   └── models/
│   │   │       └── wallet_dto.dart
│   │   └── presentation/
│   │       ├── cubits/
│   │       │   ├── wallet_cubit.dart        # Balance state, refresh
│   │       │   └── wallet_state.dart
│   │       └── screens/
│   │           ├── home_screen.dart          # Balance + recent tx + nav
│   │           └── settings_screen.dart      # Backup seed, premium, about
│   │
│   ├── onboarding/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── mnemonic.dart            # Mnemonic value object (12 words)
│   │   │   ├── usecases/
│   │   │   │   ├── generate_mnemonic.dart
│   │   │   │   ├── validate_mnemonic.dart
│   │   │   │   └── restore_wallet.dart
│   │   │   └── repositories/
│   │   │       └── onboarding_repository.dart
│   │   ├── data/
│   │   │   └── repositories/
│   │   │       └── onboarding_repository_impl.dart  # bip39, bip32, secure storage
│   │   └── presentation/
│   │       ├── cubits/
│   │       │   ├── onboarding_cubit.dart
│   │       │   └── onboarding_state.dart
│   │       └── screens/
│   │           ├── welcome_screen.dart       # "Create" / "I have seed phrase"
│   │           ├── create_wallet_screen.dart  # Generating...
│   │           ├── backup_seed_screen.dart    # Show 12 words + verify 3
│   │           └── import_wallet_screen.dart  # Enter 12 words
│   │
│   ├── transfer/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   ├── transfer.dart            # Transfer entity
│   │   │   │   └── transfer_status.dart     # Enum: pending, confirmed, failed
│   │   │   ├── usecases/
│   │   │   │   ├── send_usdc.dart           # Build + sign + send tx
│   │   │   │   └── get_transaction_history.dart
│   │   │   └── repositories/
│   │   │       └── transfer_repository.dart
│   │   ├── data/
│   │   │   ├── repositories/
│   │   │   │   └── transfer_repository_impl.dart
│   │   │   └── datasources/
│   │   │       └── polygon_datasource.dart  # web3dart: sign tx, send raw tx
│   │   └── presentation/
│   │       ├── cubits/
│   │       │   ├── send_cubit.dart
│   │       │   ├── send_state.dart
│   │       │   ├── history_cubit.dart
│   │       │   └── history_state.dart
│   │       └── screens/
│   │           ├── send_screen.dart          # Select contact + amount
│   │           ├── send_confirm_screen.dart  # Review + gas fee + confirm
│   │           ├── receive_screen.dart       # QR + @alias + share
│   │           └── transaction_detail_screen.dart  # Amount, who, when, tx hash
│   │
│   ├── contacts/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── contact.dart             # alias, address, name
│   │   │   ├── usecases/
│   │   │   │   ├── resolve_alias.dart
│   │   │   │   ├── search_contacts.dart
│   │   │   │   └── register_alias.dart
│   │   │   └── repositories/
│   │   │       └── contacts_repository.dart
│   │   ├── data/
│   │   │   └── repositories/
│   │   │       └── contacts_repository_impl.dart  # Dio → backend API
│   │   └── presentation/
│   │       ├── cubits/
│   │       │   ├── contacts_cubit.dart
│   │       │   └── contacts_state.dart
│   │       └── screens/
│   │           └── contacts_screen.dart     # Search bar + results list
│   │
│   └── topup/
│       ├── domain/
│       │   ├── usecases/
│       │   │   └── create_onramp_session.dart
│       │   └── repositories/
│       │       └── topup_repository.dart
│       ├── data/
│       │   └── repositories/
│       │       └── topup_repository_impl.dart  # Stripe/MoonPay API
│       └── presentation/
│           ├── cubits/
│           │   ├── topup_cubit.dart
│           │   └── topup_state.dart
│           └── screens/
│               └── topup_screen.dart        # WebView with Stripe widget
```

### Правила Clean Architecture (Flutter):

**Domain layer** (entities, usecases, repositories interface):
- НИКАКИХ Flutter/Dart зависимостей кроме dart:core
- НИКАКИХ импортов из data/ или presentation/
- Entities — immutable (freezed)
- Use cases — один public method: call() или execute()
- Repository — абстрактный класс/interface, implementation в data/

**Data layer** (repositories impl, datasources, models):
- Реализует абстрактные repositories из domain
- Dio, web3dart, flutter_secure_storage — ТОЛЬКО здесь
- DTO/Models — отдельные от domain entities, маппинг через extension/mapper
- DataSources — один источник данных на класс (API, blockchain, local storage)

**Presentation layer** (cubits, screens, widgets):
- Cubits вызывают use cases, НЕ repositories напрямую
- Cubits НЕ импортируют data layer — только domain
- Screens — stateless где возможно, BlocBuilder/BlocListener для реактивности
- Бизнес-логика НИКОГДА в виджетах

**Зависимости строго в одну сторону:**
```
presentation → domain ← data
     ↓            ↑        ↓
  cubits      usecases   datasources
  screens     entities   repositories impl
  widgets     repo iface  models/DTOs
```
Presentation знает domain. Data знает domain. Presentation НЕ знает data. Domain НЕ знает никого.

---

## Ключевая архитектура: Non-custodial кошелёк

### КРИТИЧЕСКИ ВАЖНО: Приватные ключи
- Приватные ключи НИКОГДА не покидают устройство пользователя
- Сервер НЕ хранит, НЕ знает, НЕ может получить приватные ключи
- Все транзакции подписываются на устройстве

### Wallet Creation Flow
```
1. Генерация 12 слов BIP-39 mnemonic (English wordlist)
   - Библиотека: bip39 (Dart) или ethers
   - Entropy: 128 bit → 12 words

2. Derivation BIP-44: m/44'/60'/0'/0/0
   - Стандарт Ethereum/Polygon
   - Из mnemonic → seed → master key → derived private key

3. Private key → iOS Keychain / Android Keystore
   - iOS: kSecAttrAccessibleWhenUnlockedThisDeviceOnly
   - Android: Hardware-backed KeyStore
   - Через flutter_secure_storage или Platform Channels

4. Public address computed from private key (secp256k1 → keccak256)
   - Это Polygon-адрес пользователя
   - Сразу может принимать USDC

5. Mnemonic показываем ОДИН РАЗ
   - Экран "Запишите эти 12 слов"
   - Подтверждение: "выберите слово #3, #7, #11"
   - После подтверждения — НЕ храним mnemonic
   - Потерял слова = потерял доступ (это фича, не баг — non-custodial)

6. Регистрация на сервере
   - POST /api/v1/wallets/register
   - Тело: { publicAddress, deviceId, pushToken }
   - Сервер знает ТОЛЬКО public address, НЕ private key
```

### Wallet Import Flow
```
1. Пользователь вводит 12 слов (BIP-39)
2. Derivation m/44'/60'/0'/0/0 → тот же private key → тот же address
3. Сохраняем в Keychain/Keystore
4. Fetch balance из Polygon RPC (Alchemy)
5. Регистрируем address на сервере

ТОЛЬКО из non-custodial кошельков (MetaMask, Trust Wallet и т.д.)
НЕТ импорта с бирж (Binance, Coinbase) — у них нет seed phrase
С бирж: пользователь делает Withdraw на свой StableBridge адрес
```

### Onboarding UX Flow
```
Welcome Screen:
  ├── [Создать кошелёк] → Create Wallet → Backup Seed → Verify → Home
  └── [У меня есть seed phrase] → Import Wallet → Enter 12 words → Home

НЕ показываем "импорт с Binance" — путаница для пользователя
```

### Почему НЕ Secure Enclave
- secp256k1 (кривая Ethereum) ≠ secp256r1 (кривая Secure Enclave)
- Secure Enclave не поддерживает secp256k1 напрямую
- Поэтому: генерируем ключ программно → храним в Keychain/Keystore
- Keychain/Keystore всё равно hardware-encrypted на современных устройствах

---

## Blockchain взаимодействие

### Smart Contract: USDC на Polygon
```
Address: 0x3c499c542cEF5E3811e1192ce70d8cC03d5c3359
Standard: ERC-20
Decimals: 6 (НЕ 18!)
Network: Polygon PoS (chainId: 137)

Методы которые используем:
- balanceOf(address) → uint256     # баланс пользователя
- transfer(to, amount) → bool      # отправка USDC
- approve(spender, amount)          # Phase 2: для Permit/gasless
- allowance(owner, spender)         # Phase 2: проверка approve
```

### Отправка USDC (Phase 1 — user pays gas)
```
1. Пользователь нажимает "Отправить $20 @ahmed"
2. Flutter resolves @ahmed → 0xABC... (через backend API)
3. Flutter строит транзакцию:
   - to: USDC contract (0x3c49...)
   - data: transfer(0xABC..., 20_000_000) // 20 USDC, 6 decimals
   - gasPrice: из Polygon RPC
   - nonce: из Polygon RPC
4. Flutter подписывает транзакцию private key из Keychain
5. Flutter отправляет signed tx через Alchemy RPC
6. Polygon обрабатывает за ~2 секунды
7. Backend Observer видит event Transfer → уведомляет получателя (push)
```

### Получение баланса
```
1. RPC call: USDC.balanceOf(userAddress)
2. Результат в uint256, decimals=6
3. 20_000_000 = $20.00 USDC
4. Кэшируем в Redis, обновляем по event subscription
```

### Transaction Observer (Backend)
```
- Web3j подписка на USDC Transfer events
- Filter: to == any registered StableBridge address
- При получении event:
  1. Сохранить в БД (transfers table)
  2. Push notification получателю
  3. Обновить кэш баланса
- Safe depth: 128 blocks (для finality на Polygon)
```

### Gas в Phase 1
```
- Пользователь платит gas в POL (native token Polygon)
- Стоимость: ~$0.001 за транзакцию
- UX: показываем "Network fee: <$0.01"
- Проблема: пользователю нужен POL для gas
- Решение: on-ramp должен позволять купить малую сумму POL
  ИЛИ: при первом пополнении USDC, конвертируем $0.10 в POL автоматически
  ИЛИ: показываем инструкцию "получите POL от друга"
- В Phase 2 (gasless): проблема исчезает — мы платим gas
```

---

## On-ramp: Покупка USDC за фиат (карта → USDC)

### Stripe Crypto Onramp (primary)
```
Как работает:
1. Backend создаёт OnrampSession через Stripe API
   POST /v1/crypto/onramp_sessions
   { wallet_addresses: { polygon: "0xUSER..." },
     destination_currency: "usdc",
     destination_network: "polygon" }
2. Backend получает client_secret
3. Flutter встраивает Stripe виджет (WebView или SDK)
4. Пользователь вводит карту, проходит KYC (делает Stripe, НЕ мы)
5. Stripe конвертирует USD → USDC
6. USDC приходит на wallet address пользователя
7. Observer видит incoming transfer → обновляет баланс

Комиссия: 2-3.5%
KYC: Stripe делает всё (паспорт, адрес, sanctions screening)
Мы НЕ делаем KYC в Phase 1 — Stripe берёт на себя

⚠️ РИСК: доступность для потребителей в UAE не подтверждена
```

### Fallback: MoonPay / Ramp
```
Если Stripe не работает в UAE:
- MoonPay: 4.5%, точно работает в UAE
- Ramp: 2.9%, 150+ стран
- Transak: 1-5%, UAE поддерживается

Интеграция аналогичная: передаём wallet_address → виджет → USDC на адресе
Замена провайдера = смена одного API endpoint, не переписывание
```

### Архитектура on-ramp (provider-agnostic)
```
// Port (domain layer)
interface OnRampGateway {
    OnRampSession createSession(WalletAddress address, Currency currency);
}

// Stripe implementation
class StripeOnRampGateway implements OnRampGateway { ... }

// MoonPay fallback
class MoonPayOnRampGateway implements OnRampGateway { ... }
```

---

## Alias система

### Как работает
```
@username → Polygon address (0x...)

Примеры:
  @ahmed → 0x3F4a8B...
  @priya → 0x7C2d1E...

Хранение: PostgreSQL (alias_registry table)
  id | alias | wallet_address | created_at | is_premium

Поиск: по @alias, по номеру телефона, по имени
```

### API
```
POST   /api/v1/aliases           # Register alias
GET    /api/v1/aliases/{alias}   # Resolve alias → address
GET    /api/v1/aliases/search?q= # Search aliases
DELETE /api/v1/aliases/{alias}   # Release alias
```

### Правила
- Alias уникален глобально
- Формат: 3-20 символов, [a-z0-9_]
- Premium alias (1-2 символа или "красивые"): $2.99/мес (Phase 4)
- Бесплатный alias: @user_{random6} при создании, можно сменить один раз

---

## Фазы разработки

### Phase 1: Skeleton + Project Setup
```
Статус: НУЖНО НАЧАТЬ

Задачи:
□ Backend: Spring Boot project, Gradle, hexagonal structure
  - Пустые пакеты domain/application/infrastructure
  - application.yml с профилями (dev, prod)
  - Docker Compose: PostgreSQL + Redis
  - Health check endpoint: GET /api/v1/health

□ Flutter: Project setup
  - Feature-based folder structure
  - GetIt + Injectable setup
  - go_router с пустыми экранами
  - Theme: цвета (#1A2B4A primary, #00C853 accent, #F5F7FA bg)
  - AsyncValue sealed class
  - flutter_secure_storage setup

□ Общее:
  - Git repo init
  - .gitignore (build, .env, keys)
  - README.md
  - CI: GitHub Actions (build + test)

Результат: пустой работающий проект, backend стартует, Flutter компилируется
```

### Phase 2: Alias Registry
```
Статус: НУЖНО НАЧАТЬ

Задачи:
□ Domain:
  - Alias entity (alias, walletAddress, createdAt, isPremium)
  - AliasRepository port
  - RegisterAliasUseCase
  - ResolveAliasUseCase
  - AliasAlreadyTakenException

□ Infrastructure:
  - JPA entity + migration (Flyway)
  - AliasController (REST API)
  - Input validation (format, length, reserved words)

□ Flutter:
  - Contacts screen (search by alias)
  - Alias display in UI

□ Tests:
  - Unit: domain logic
  - Integration: API endpoints

Результат: можно зарегистрировать @username и найти пользователя по нему
```

### Phase 3: Wallet + Payments MVP ← ТЕКУЩАЯ ЦЕЛЬ
```
Статус: В РАБОТЕ

Задачи:

□ Wallet Creation (Flutter):
  - BIP-39 mnemonic generation (12 words)
  - BIP-44 derivation (m/44'/60'/0'/0/0)
  - Private key → flutter_secure_storage
  - Backup seed screen (show once, verify 3 words)
  - Public address display

□ Wallet Import (Flutter):
  - Enter 12 words screen
  - Validate mnemonic
  - Derive same key → same address
  - Store in secure storage

□ Wallet Registration (Backend):
  - POST /api/v1/wallets/register { publicAddress, pushToken }
  - Wallet entity + repository
  - Link wallet to alias

□ Balance Display:
  - Backend: GET /api/v1/wallets/{address}/balance
  - Web3j call to USDC.balanceOf()
  - Redis cache (TTL: 30 sec)
  - Flutter: home screen с крупным балансом

□ Send USDC (Flutter → Blockchain):
  - Select contact (@alias → address resolution)
  - Enter amount
  - Build ERC-20 transfer transaction
  - Sign with private key on device
  - Send via Alchemy RPC
  - Show "Sending..." → "Sent!" → update balance
  - Backend: НЕ участвует в подписи! Только alias resolution

□ Receive:
  - QR code с Polygon address
  - Share @alias
  - Deep link: stablebridge://send/@ahmed

□ On-ramp (Stripe):
  - Backend: POST /api/v1/onramp/session → Stripe API → client_secret
  - Flutter: WebView с Stripe widget
  - Webhook: Stripe → backend → update balance cache
  - Если Stripe UAE не работает → MoonPay fallback

□ Transaction Observer (Backend):
  - Web3j subscribe to USDC Transfer events
  - Filter: to ∈ registered addresses
  - Save to transfers table
  - Push notification через FCM
  - Safe depth: 128 blocks

□ Transaction History:
  - Backend: GET /api/v1/wallets/{address}/transactions
  - Combine: on-chain events + internal DB
  - Flutter: список на home screen + detail screen

Результат: ПОЛНОСТЬЮ РАБОТАЮЩИЙ MVP
- Создать кошелёк → пополнить через Stripe → отправить другу → друг получил
```

### Phase 4: Premium Subscriptions
```
Статус: ПОСЛЕ Phase 3

□ Stripe Billing integration
□ Premium features: custom alias, themes, hidden balance
□ $2.99/мес subscription
□ Backend: subscription management
□ Flutter: premium UI, paywall

Это единственный источник дохода в Phase 1 (до VARA)
```

### Phase 5: VARA License + Gasless (Post-Investment)
```
Статус: ПОСЛЕ fundraising

□ Gelato Turbo Relay integration
□ EIP-2612 Permit для USDC
□ Meta-transactions: user signs permit → relayer submits tx
□ Комиссия 1.5% на cross-border переводы
□ Enhanced KYC (passport + selfie) для cross-border

Требует VARA лицензии — НЕ начинать без неё
```

### Phase 6: Remittance UAE→India
```
□ UPI off-ramp partnership
□ USDC → INR conversion
□ Cross-border transfer flow
□ Compliance: Travel Rule для transfers >$950
```

### Phase 7: Agent Network
```
□ Agent registration + verification
□ Agent subscription ($19.99/мес)
□ Cash-out flow (USDC → agent → cash to recipient)
□ UAE→Somalia, UAE→Pakistan corridors
```

### Phase 8: B2B Payroll
```
□ Business accounts
□ Bulk payment API
□ Employer dashboard
□ $49-99/мес + 1% of payroll
```

### Phase 9: Virtual Cards + Privacy
```
□ Marqeta/Lithic card issuance
□ EIP-5564 stealth addresses (premium)
□ In-store payments
```

---

## API Design (Phase 3 MVP)

### Endpoints

```
# Health
GET    /api/v1/health

# Wallets
POST   /api/v1/wallets/register          # Register wallet address
GET    /api/v1/wallets/{address}/balance  # Get USDC balance
GET    /api/v1/wallets/{address}/transactions  # Transaction history

# Aliases
POST   /api/v1/aliases                   # Register alias
GET    /api/v1/aliases/{alias}           # Resolve alias → address
GET    /api/v1/aliases/search?q=         # Search aliases

# On-ramp
POST   /api/v1/onramp/session           # Create Stripe/MoonPay session
POST   /api/v1/onramp/webhook           # Stripe webhook callback

# Push
POST   /api/v1/push/register            # Register FCM token
```

### Request/Response формат
```json
// POST /api/v1/wallets/register
Request:  { "address": "0x...", "pushToken": "fcm_token_..." }
Response: { "id": "uuid", "address": "0x...", "createdAt": "..." }

// GET /api/v1/wallets/{address}/balance
Response: { "address": "0x...", "usdc": "20.50", "pol": "0.01" }

// POST /api/v1/aliases
Request:  { "alias": "ahmed", "address": "0x..." }
Response: { "alias": "ahmed", "address": "0x...", "createdAt": "..." }

// GET /api/v1/aliases/ahmed
Response: { "alias": "ahmed", "address": "0x..." }

// GET /api/v1/wallets/{address}/transactions?page=0&size=20
Response: {
  "content": [
    {
      "hash": "0x...",
      "from": "0x...",
      "fromAlias": "@priya",
      "to": "0x...",
      "toAlias": "@ahmed",
      "amount": "20.00",
      "currency": "USDC",
      "status": "CONFIRMED",
      "timestamp": "2026-03-05T10:30:00Z",
      "blockNumber": 12345678
    }
  ],
  "page": 0,
  "totalPages": 3
}
```

---

## Database Schema (Phase 3)

```sql
-- Wallets
CREATE TABLE wallets (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    address VARCHAR(42) NOT NULL UNIQUE,
    push_token TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Aliases
CREATE TABLE aliases (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    alias VARCHAR(20) NOT NULL UNIQUE,
    wallet_address VARCHAR(42) NOT NULL REFERENCES wallets(address),
    is_premium BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);
CREATE INDEX idx_aliases_wallet ON aliases(wallet_address);

-- Transfers (observed on-chain)
CREATE TABLE transfers (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    tx_hash VARCHAR(66) NOT NULL UNIQUE,
    from_address VARCHAR(42) NOT NULL,
    to_address VARCHAR(42) NOT NULL,
    amount DECIMAL(38, 6) NOT NULL,     -- USDC has 6 decimals
    currency VARCHAR(10) NOT NULL DEFAULT 'USDC',
    block_number BIGINT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'CONFIRMED',
    observed_at TIMESTAMP NOT NULL DEFAULT NOW()
);
CREATE INDEX idx_transfers_from ON transfers(from_address);
CREATE INDEX idx_transfers_to ON transfers(to_address);
CREATE INDEX idx_transfers_block ON transfers(block_number);
```

---

## Константы и конфигурация

### Polygon Mainnet
```
Chain ID: 137
USDC: 0x3c499c542cEF5E3811e1192ce70d8cC03d5c3359
USDC Decimals: 6
POL: native token (для gas)
Block time: ~2 seconds
Safe depth: 128 blocks (~4 minutes)
```

### Alchemy RPC
```
WebSocket: wss://polygon-mainnet.g.alchemy.com/v2/{API_KEY}
HTTP: https://polygon-mainnet.g.alchemy.com/v2/{API_KEY}
Free tier: 300M compute units/month
```

### EIP Standards
```
EIP-191: Message signing (для auth)
EIP-681: Payment QR codes (polygon:0xUSDC/transfer?address=0xTO&uint256=AMOUNT)
EIP-2612: Permit (Phase 5, gasless approve)
EIP-5564: Stealth addresses (Phase 9, privacy)
```

---

## UI Design Guidelines

### Цвета
```
Primary:     #1A2B4A (тёмно-синий — доверие)
Accent:      #00C853 (зелёный — "деньги пришли")
Background:  #F5F7FA (светло-серый)
Surface:     #FFFFFF (белый)
Error:       #FF3B30 (красный)
Text:        #1A1A1A (почти чёрный)
TextSecondary: #6B7280 (серый)
```

### Типографика
```
Font: Inter (или системный)
Balance: 36-40pt, bold, #1A1A1A
Headers: 20-24pt, semibold
Body: 14-16pt, regular
Caption: 12pt, #6B7280
```

### 8 экранов Phase 1
```
1. Welcome          — логотип + "Создать кошелёк" / "У меня есть seed phrase"
2. Home             — баланс крупно по центру + 5 последних транзакций + навбар
3. Send             — выбрать контакт → сумма → "Network fee: <$0.01" → confirm
4. Receive          — QR код + @alias + кнопка "Share"
5. Top Up           — Stripe/MoonPay виджет (WebView)
6. Contacts         — поиск по @alias / телефону, список контактов
7. Transaction Detail — сумма, от/кому (@alias), дата, tx hash (кликабельный → Polygonscan)
8. Settings         — Backup seed, Premium, About, Logout
```

### Стиль
```
- Clean, minimal, flat design
- Material 3 components
- Lucide icons
- Крупный баланс по центру главного экрана
- Зелёный цвет для "получено", красный для "отправлено"
- Никаких градиентов, анимаций, иллюстраций (Phase 1)
- Похоже на: Revolut, Cash App, Wise
```

---

## Стандарты кода

### Backend (Java)
```
- Package naming: com.stablebridge.{layer}.{feature}
- Imports: java.*, jakarta.*, org.springframework.*, com.stablebridge.*
- Naming: camelCase (variables/methods), PascalCase (classes)
- Records для Value Objects и DTOs
- Optional вместо null
- Streams для collections
- Slf4j для логирования
- JUnit 5 + Mockito для тестов
- Assertj для assertions
- Flyway для миграций
```

### Flutter (Dart)
```
- Feature-based папки
- snake_case для файлов
- PascalCase для классов
- Cubit states: sealed class + pattern matching
- const конструкторы где возможно
- final для immutable
- Equatable для сравнения состояний
- Trailing commas для formatting
```

### Git
```
- Conventional commits: feat:, fix:, refactor:, docs:, test:, chore:
- Feature branches: feature/wallet-creation, feature/send-usdc
- PR reviews между Alex и Армен
- Main branch: always deployable
```

---

## Безопасность

### Что хранит сервер:
- Public addresses (0x...)
- Aliases
- Push tokens
- Transaction history (наблюдаемая из блокчейна)

### Что сервер НЕ хранит / НЕ знает:
- Private keys
- Seed phrases (mnemonic)
- Пароли (нет учётных записей — auth по подписи)

### Аутентификация (Phase 1 — простая)
```
- При регистрации: wallet address + push token
- При запросах: подпись сообщения private key (EIP-191)
  1. Backend отправляет challenge (nonce + timestamp)
  2. Flutter подписывает challenge private key
  3. Backend верифицирует подпись → ecrecover → address
  4. Если address совпадает → authenticated
- Без паролей, без email, без OAuth
```

---

## Environment Variables

### Backend (.env)
```
# Database
DB_URL=jdbc:postgresql://localhost:5432/stablebridge
DB_USERNAME=stablebridge
DB_PASSWORD=xxx

# Redis
REDIS_URL=redis://localhost:6379

# Blockchain
ALCHEMY_API_KEY=xxx
ALCHEMY_WS_URL=wss://polygon-mainnet.g.alchemy.com/v2/xxx
QUICKNODE_URL=https://xxx.quiknode.pro/xxx/

# USDC Contract
USDC_CONTRACT=0x3c499c542cEF5E3811e1192ce70d8cC03d5c3359
POLYGON_CHAIN_ID=137

# Stripe
STRIPE_SECRET_KEY=sk_xxx
STRIPE_WEBHOOK_SECRET=whsec_xxx

# Firebase
FCM_CREDENTIALS=path/to/firebase-credentials.json

# App
APP_PORT=8080
APP_PROFILE=dev
```

### Flutter (.env)
```
ALCHEMY_RPC_URL=https://polygon-mainnet.g.alchemy.com/v2/xxx
BACKEND_URL=https://api.stablebridge.app
USDC_CONTRACT=0x3c499c542cEF5E3811e1192ce70d8cC03d5c3359
POLYGON_CHAIN_ID=137
```

---

## Что делать сейчас (Phase 1 + 2 + 3 последовательно)

```
Приоритет 1: Project setup (Phase 1 Skeleton)
  → Backend Spring Boot + PostgreSQL + Redis (Docker Compose)
  → Flutter project + folder structure + theme + DI

Приоритет 2: Alias Registry (Phase 2)
  → Domain: Alias entity + use cases
  → API: CRUD endpoints
  → Flutter: contacts screen

Приоритет 3: Wallet + Payments (Phase 3)
  → Wallet creation/import (Flutter)
  → Balance display (Backend + Flutter)
  → Send USDC (Flutter → blockchain)
  → On-ramp (Stripe widget)
  → Transaction observer (Backend)
  → Transaction history (Backend + Flutter)

Это = РАБОТАЮЩИЙ MVP
```

---

## Правила работы Claude Code

### Перед написанием кода — ВСЕГДА:
```
1. Проверь документацию через context7 MCP
   - Любая библиотека, любой API — сначала context7
   - НЕ полагайся на training data — API меняются

2. Применяй skill flutter-expert для Flutter кода
   - Архитектура, паттерны, best practices

3. Применяй skill owasp-mobile-security-checker для:
   - Любого кода работающего с ключами
   - Любого кода работающего с seed phrase
   - Любого сетевого взаимодействия
   - Хранения чувствительных данных

4. Применяй skill tdd:
   - Напиши тест ПЕРЕД реализацией
   - Red → Green → Refactor
   - Domain layer: 100% unit test coverage
   - Infrastructure: integration tests для каждого endpoint
```

### При ошибках:
```
1. Применяй skill systematic-debugging
2. Reproduce → Isolate → Fix → Verify
3. Не гадай — используй postgres MCP для проверки данных
4. Используй dart MCP для анализа Flutter кода
```

### Перед коммитом:
```
1. Применяй skill code-review (self-review)
2. Проверь:
   - Нет hardcoded значений (адреса, ключи → .env / constants)
   - Нет private key утечек (логирование, error messages)
   - Domain layer чист от Spring/JPA зависимостей
   - Все новые endpoints имеют тесты
   - Conventional commit message: feat: / fix: / refactor:
```

### Что НЕЛЬЗЯ делать:
```
❌ Хранить private keys на сервере
❌ Логировать private keys, seed phrases, mnemonic words
❌ Использовать AsyncRedux (проект на Cubit)
❌ Хардкодить contract addresses (всегда из .env/constants)
❌ Делать бизнес-логику в Flutter виджетах
❌ Класть Spring аннотации в domain layer
❌ Использовать WidthType.PERCENTAGE в docx таблицах
❌ Отправлять unsigned транзакции
❌ Полагаться на training data без проверки через context7
```

### Язык:
```
Код и комментарии: English
Документация: Russian (как этот файл)
Git commits: English
API responses: English
UI текст: English (приложение для мультинационального Дубая)
```