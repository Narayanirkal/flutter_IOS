import 'dart:io' show Platform;

class ApiEndpoints {
  static const String _environmentDefine =
      String.fromEnvironment('ENVIRONMENT');
  static const String _apiBaseUrlProductionDefine =
      String.fromEnvironment('API_BASE_URL_PRODUCTION');
  static const String _apiBaseUrlAndroidDefine =
      String.fromEnvironment('API_BASE_URL_ANDROID');
  static const String _apiBaseUrlIosDefine =
      String.fromEnvironment('API_BASE_URL_IOS');
  static const String _phonePeSandboxDefine =
      String.fromEnvironment('PHONEPE_SANDBOX');

  static String _envOrDefine(String defineValue, {String fallback = ''}) {
    if (defineValue.isNotEmpty) return defineValue;
    return fallback;
  }

  static String get baseUrl {
    final env = _envOrDefine(
      _environmentDefine,
      fallback: 'development',
    );
    
    if (env == 'production') {
      return _envOrDefine(
        _apiBaseUrlProductionDefine,
      );
    }

    String domain;
    if (Platform.isAndroid) {
      domain = _envOrDefine(
        _apiBaseUrlAndroidDefine,
        fallback: 'http://10.0.2.2:3000',
      );
    } else {
      domain = _envOrDefine(
        _apiBaseUrlIosDefine,
        fallback: 'http://localhost:3000',
      );
    }
    return domain;
  }

  /// Public health check (no auth) — use for reachability only.
  static const String health = '/health';

  /// Whether the PhonePe SDK should run against the SANDBOX (UAT) environment.
  /// Production-grade behavior: any non-`production` ENVIRONMENT is sandbox.
  /// Optional override via PHONEPE_SANDBOX=true|false using --dart-define.
  static bool get isSandboxPayment {
    final override = _envOrDefine(_phonePeSandboxDefine);
    if (override.isNotEmpty) {
      return override.toLowerCase() == 'true';
    }
    final env = _envOrDefine(
      _environmentDefine,
      fallback: 'development',
    ).toLowerCase();
    return env != 'production';
  }

  // Auth - Login (existing user)
  static const String loginSendOtp = '/api/client/auth/login/send-otp';
  static const String loginVerifyOtp = '/api/client/auth/login/verify-otp';

  // Auth - Register (new user)
  static const String registerSendOtp = '/api/client/auth/register/send-otp';
  static const String registerVerifyOtp = '/api/client/auth/register/verify-otp';

  // Auth - Common
  static const String logout = '/api/client/auth/logout';
  static const String refresh = '/api/client/auth/refresh';
  static const String me = '/api/client/auth/me';

  // Legacy (kept for backward compat — remove later)
  static const String sendOtp = '/api/client/auth/send-otp';
  static const String verifyOtp = '/api/client/auth/verify-otp';

  // Children
  static const String children = '/api/client/children';
  static String child(String id) => '/api/client/children/$id';

  // Profiles
  static const String parentProfile = '/api/client/parent/profile';
  static const String professionalProfile = '/api/client/professional/profile';
  static const String teacherProfile = '/api/client/teacher/profile';

  // Lookup
  static const String schools = '/api/client/schools';
  static const String mealSizes = '/api/common/lookup/meal-sizes';
  static const String standards = '/api/common/lookup/standards';
  static const String corporateLocations = '/api/common/corporate-locations';
  /// Client catalog (requires client JWT; server rejects admin tokens on this path).
  static const String subscriptions = '/api/common/subscription-plan-days';
  static const String homepage = '/api/common/homepage';
  static const String states = '/api/common/lookup/states';
  static const String cities = '/api/common/lookup/cities';
  static const String companies = '/api/common/lookup/companies';

  // Common Menu
  static const String commonMenuToday = '/api/common/menu/today';
  static const String commonMenuWeekly = '/api/common/menu/weekly/all';
  static String commonMenuByDate(String date) => '/api/common/menu/$date';
  static const String commonMenuHistory = '/api/common/menu/history/all';

  // Cart
  static const String viewCart = '/api/client/cart';
  static const String addToCart = '/api/client/cart/add';
  static String removeCartItem(int itemId) => '/api/client/cart/item/$itemId';
  static const String clearCart = '/api/client/cart/clear';

  // Payment
  static const String initiatePayment = '/api/client/payment/initiate';
  static const String initiateMealSizeUpgrade = '/api/client/payment/meal-size-upgrade/initiate';
  static const String mealSizeUpgradeOptions = '/api/client/payment/meal-size-upgrade/options';
  static const String mealSizeUpgradePrices = '/api/client/meals/meal-size-upgrade-prices';
  static const String checkoutCart = '/api/client/payment/checkout-cart';
  static String paymentStatus(String txnId) => '/api/client/payment/status/$txnId';
  static const String paymentHistory = '/api/client/payment/history';
  static const String activeSubscriptions = '/api/client/payment/active-subscriptions';
  static String forceSync(String txnId) => '/api/client/payment/force-sync/$txnId';
  static String get paymentStatusPage => '$baseUrl/api/client/payment/status-page';

  // Client Subscriptions
  static const String subscriptionStatus = '/api/client/subscriptions/status';
  static const String subscriptionAlerts = '/api/client/subscriptions/alerts';
  static const String updateStartDate = '/api/client/subscriptions/update-start-date';

  // Meals
  static const String todayMeal = '/api/client/meals/today';
  static const String weeklyMeal = '/api/client/meals/weekly';
  static const String mealStatus = '/api/client/meals/status';
  static const String skipMeal = '/api/client/meals/skip';
  static const String mealSkips = '/api/client/meals/skips';
  static const String mealSkipPolicy = '/api/client/meals/skip-policy';
  static String cancelSkip(int skipId) => '/api/client/meals/skip/$skipId';
  static String deleteSkip(int skipId) => '/api/client/meals/skip/$skipId/delete';
  static const String clientMenuNutritionToday = '/api/client/menu-nutrition/today';
  static const String clientMenuNutritionWeekly = '/api/client/menu-nutrition/weekly';

  // Bulk orders
  static const String bulkOrderConfig = '/api/common/bulk-orders/config';
  static String bulkOrderMenus(String deliveryDate) =>
      '/api/common/bulk-orders/menus?deliveryDate=$deliveryDate';
  static const String bulkOrderVarietyCategories = '/api/common/bulk-orders/variety-categories';
  static String bulkOrderCategoryMeals(String categoryId) =>
      '/api/common/bulk-orders/variety-categories/$categoryId/meals';
  static const String bulkOrderQuote = '/api/client/bulk-orders/quote';
  static const String bulkOrderInitiatePayment = '/api/client/bulk-orders/initiate-payment';
  static const String bulkOrderInitiateBundlePayment = '/api/client/bulk-orders/initiate-bundle-payment';
  static const String bulkOrderCart = '/api/client/bulk-orders/cart';
  static String bulkOrderById(String id) => '/api/client/bulk-orders/$id';
}
