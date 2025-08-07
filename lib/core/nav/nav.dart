import 'dart:async';

import 'package:EdzeSmart/core/nav/serialization_util.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:go_router/go_router.dart';

import '../../auth/base_auth_user_provider.dart';
import '../../backend/backend.dart';
import '../../home/home_widget.dart';
import '../../login_create_account/create_account_widget.dart';
import '../../login_create_account/login_page_widget.dart';
import '../../main.dart';
import '../../onboarding/onboarding_widget.dart';
import '../../onboarding/profile_update.dart';
import '../../privacy_policy/privacy_policy_widget.dart';
import '../../terms_conditions/terms_conditions_widget.dart';
import '../../welcome/welcome_widget.dart';
import '../app_core_util.dart';

const kTransitionInfoKey = '__transition_info__';

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;
  bool _isVideoPlaying = false;
  ValueNotifier<bool?> isProfileCreated = ValueNotifier(null);
  static final navigatorKey = GlobalKey<NavigatorState>();

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;

  bool get loggedIn => user?.loggedIn ?? false;

  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;

  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;

  bool hasRedirect() => _redirectLocation != null;

  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;

  void clearRedirectLocation() => _redirectLocation = null;

  bool get isVideoPlaying => _isVideoPlaying;

  setVideoPlayingFlag(bool flag) => _isVideoPlaying = flag;

  BaseAuthUser? get userDetails => user;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  String _phoneNumber = '';
  String get phoneNumber => _phoneNumber;
  set phoneNumber(String val) {
    _phoneNumber = val;
  }

  void update(BaseAuthUser newUser) {
    initialUser ??= newUser;
    user = newUser;
    // user!.authUserInfo.uid;
    if (user!.authUserInfo.uid != null) {
      getProfileCreatedFlag();
    }
    // Refresh the app on auth change unless explicitly marked otherwise.
    if (notifyOnAuthChange) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }

  getProfileCreatedFlag() async {
    DocumentSnapshot userSnap = await FirebaseFirestore.instance
        .collection('users')
        .doc(user?.uid)
        .get();
    isProfileCreated.value =
        userSnap.data() == null ? false : userSnap.get('isProfileCreated');
  }
}

ExtendedGoRouter createRouter(AppStateNotifier appStateNotifier) =>
    ExtendedGoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      errorBuilder: (context, state) => _RouteErrorBuilder(
        state: state,
        child: appStateNotifier.loggedIn ? NavBarPage() : WelcomePageWidget(),
      ),
      navigatorKey: AppStateNotifier.navigatorKey,
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) {
            if (kIsWeb && !appStateNotifier.loggedIn) {
              // Navigate to LoginWidget for web when not logged in
              return LoginPageWidget();
            } else if (kIsWeb && appStateNotifier.loggedIn) {
              // Navigate to Home Page for web when logged in
              return NavBarPage();
            } else {
              return ValueListenableBuilder(
                valueListenable: appStateNotifier.isProfileCreated,
                builder: (context, profileCreated, _) {
                  if (appStateNotifier.loggedIn == true &&
                      appStateNotifier.userDetails?.emailVerified == true &&
                      profileCreated != null &&
                      profileCreated == true) {
                    return NavBarPage();
                  } else if (appStateNotifier.loggedIn == true &&
                      appStateNotifier.userDetails?.emailVerified == true &&
                      profileCreated != null &&
                      profileCreated == false) {
                    return OnboardingWidget();
                  } else if (appStateNotifier.loggedIn == true &&
                      appStateNotifier.userDetails?.phoneNumber != null &&
                      appStateNotifier.userDetails?.phoneNumber != '' &&
                      profileCreated != null &&
                      profileCreated == false) {
                    return OnboardingWidget();
                  } else if (appStateNotifier.loggedIn == true &&
                      appStateNotifier.userDetails?.phoneNumber != null &&
                      appStateNotifier.userDetails?.phoneNumber != '' &&
                      profileCreated != null &&
                      profileCreated == true) {
                    return NavBarPage();
                  } else if (appStateNotifier.loggedIn == false ||
                      appStateNotifier.userDetails?.emailVerified == false) {
                    return WelcomePageWidget();
                  } else {
                    return Container();
                  }
                },
              );
            }
          },
          routes: [
            FFRoute(
              name: 'TermsConditions',
              path: 'termsConditions',
              builder: (context, params) => TermsConditionsWidget(),
            ),
            FFRoute(
              name: 'PrivacyPolicy',
              path: 'PrivacyPolicy',
              builder: (context, params) => PrivacyPolicyWidget(),
            ),
            FFRoute(
              name: 'Login',
              path: 'login',
              builder: (context, params) => LoginPageWidget(),
            ),
            FFRoute(
              name: 'Register',
              path: 'register',
              builder: (context, params) => CreateAccountWidget(
                navigatingFrom:
                    params.getParam('navigatingFrom', ParamType.String),
              ),
            ),
            FFRoute(
              name: 'Onboarding',
              path: 'onboarding',
              builder: (context, params) => OnboardingWidget(),
            ),
            FFRoute(
              name: 'Welcome',
              path: 'welcome',
              builder: (context, params) => WelcomePageWidget(),
            ),
            FFRoute(
              name: 'ProfileUpdate',
              path: 'profileupdate',
              builder: (context, params) => ProfileUpdateWidget(),
            ),
            FFRoute(
              name: 'Home',
              path: 'home',
              requireAuth: true,
              builder: (context, params) => params.isEmpty
                  ? NavBarPage(initialPage: 'Home')
                  : HomeWidget(),
            ),
          ].map((r) => r.toRoute(appStateNotifier)).toList(),
        ),
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
      observers: [routeObserver],
      appStateNotifier: appStateNotifier,
    );

class ExtendedGoRouter extends GoRouter {
  late AppStateNotifier _appStateNotifier;

  ExtendedGoRouter(
      {required List<RouteBase> routes,
      required AppStateNotifier appStateNotifier,
      GoRouterPageBuilder? errorPageBuilder,
      GoRouterWidgetBuilder? errorBuilder,
      GoRouterRedirect? redirect,
      Listenable? refreshListenable,
      int redirectLimit = 5,
      bool routerNeglect = false,
      String? initialLocation,
      List<NavigatorObserver>? observers,
      bool debugLogDiagnostics = false,
      GlobalKey<NavigatorState>? navigatorKey,
      String? restorationScopeId})
      : super(
            routes: routes,
            errorPageBuilder: errorPageBuilder,
            errorBuilder: errorBuilder,
            redirect: redirect,
            refreshListenable: refreshListenable,
            redirectLimit: redirectLimit,
            routerNeglect: routerNeglect,
            initialLocation: initialLocation,
            observers: observers,
            debugLogDiagnostics: debugLogDiagnostics,
            navigatorKey: navigatorKey,
            restorationScopeId: restorationScopeId) {
    _appStateNotifier = appStateNotifier;
  }

  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      _appStateNotifier.hasRedirect() && !ignoreRedirect
          ? null
          : _appStateNotifier.updateNotifyOnAuthChange(false);

  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && _appStateNotifier.hasRedirect();

  void setRedirectLocationIfUnset(String location) =>
      _appStateNotifier.updateNotifyOnAuthChange(false);

  void clearRedirectLocation() => _appStateNotifier.clearRedirectLocation();

  /// Find the current GoRouter in the widget tree.
  static ExtendedGoRouter of(BuildContext context) {
    final InheritedGoRouter? inherited =
        context.dependOnInheritedWidgetOfExactType<InheritedGoRouter>();
    assert(inherited != null, 'No GoRouter found in context');
    return inherited!.goRouter as ExtendedGoRouter;
  }
}

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || ExtendedGoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || ExtendedGoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

typedef GoRouterWidgetBuilder = Widget Function(
  BuildContext context,
  GoRouterState state,
);

// extension GoRouterExtensions on GoRouter {
//   AppStateNotifier get appState =>
//       (routerDelegate.refreshListenable as AppStateNotifier);
//   void prepareAuthEvent([bool ignoreRedirect = false]) =>
//       appState.hasRedirect() && !ignoreRedirect
//           ? null
//           : appState.updateNotifyOnAuthChange(false);
//   bool shouldRedirect(bool ignoreRedirect) =>
//       !ignoreRedirect && appState.hasRedirect();
//   void setRedirectLocationIfUnset(String location) =>
//       (routerDelegate.refreshListenable as AppStateNotifier)
//           .updateNotifyOnAuthChange(false);
// }

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};

  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(queryParameters)
    ..addAll(extraMap);

  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.extraMap.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));

  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;

  bool get hasFutures => state.allParams.entries.any(isAsyncParam);

  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, [
    bool isList = false,
    List<String>? collectionNamePath,
  ]) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(param, type, isList,
        collectionNamePath: collectionNamePath);
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) async {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.location);
            return '/welcome';
          }
          return null;
        },
        pageBuilder: (context, state) {
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 0),
                    child: Center(
                      child: SizedBox(
                        height: MediaQuery.of(context).size.height,
                        width: MediaQuery.of(context).size.width,
                        child: Image.asset(
                          'assets/icons/Edze_logo_no_background.png',
                          // height: 10,
                          // width: 10,
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder: PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).transitionsBuilder,
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class _RouteErrorBuilder extends StatefulWidget {
  const _RouteErrorBuilder({
    Key? key,
    required this.state,
    required this.child,
  }) : super(key: key);

  final GoRouterState state;
  final Widget child;

  @override
  State<_RouteErrorBuilder> createState() => _RouteErrorBuilderState();
}

class _RouteErrorBuilderState extends State<_RouteErrorBuilder> {
  @override
  void initState() {
    super.initState();
    // Handle erroneous links from Firebase Dynamic Links.
    if (widget.state.location.startsWith('/link?request_ip_version')) {
      SchedulerBinding.instance.addPostFrameCallback((_) => context.go('/'));
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
