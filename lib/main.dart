import 'dart:core';


import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '/backend/firebase_dynamic_links/firebase_dynamic_links.dart';
import 'Events/downloaded_videos_widget.dart';
import 'Events/video_list_screen_widget.dart';
import 'app_state.dart';
import 'auth/firebase_auth/auth_util.dart';
import 'auth/firebase_auth/firebase_user_provider.dart';
import 'backend/firebase/firebase_config.dart';
import 'backend/firebase_analytics/analytics.dart';
import 'backend/schema/users_record.dart';

import 'package:timezone/data/latest.dart' as tz;
//import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import 'core/app_core_widgets.dart';
import 'core/app_theme.dart';
import 'core/internationalization.dart';
import 'core/nav/nav.dart';
import 'downloaded_videos/gallery_videos_screen.dart';
import 'home/home_widget.dart';
import 'more_menu/more_menu_widget.dart';
import 'notification/notification_widget.dart';









void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //usePathUrlStrategy();
  await initFirebase();

  if (!kIsWeb) {
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
    FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
  }


  await AppTheme.initialize();

  final appState = AppState(); // Initialize FFAppState
  await appState.initializePersistedState();

  tz.initializeTimeZones();


  //registerOneTimeTask();
  runApp(MultiProvider(providers: [
    // ChangeNotifierProvider(create: (context) => ResultsProvider(id, db)),
    //ChangeNotifierProvider(create: (context) => TargetsProvider()),
    ChangeNotifierProvider(create: (context) => AppStateNotifier.instance),
    ChangeNotifierProvider(create: (context) => appState),


  ], child: MyApp()));
  //DependencyInjection.init();
}

class MyApp extends StatefulWidget {
  // This widget is the root of your application.
  @override
  State<MyApp> createState() => _MyAppState();

  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;
}

class _MyAppState extends State<MyApp> {
  Locale? _locale;
  ThemeMode _themeMode = AppTheme.themeMode;

  late Stream<BaseAuthUser> userStream;

  late AppStateNotifier _appStateNotifier;
  late GoRouter _router;

  final authUserSub = authenticatedUserStream.listen((_) {});

  @override
  void initState() {
    super.initState();
    _appStateNotifier = AppStateNotifier.instance;
    _router = createRouter(_appStateNotifier);
    userStream = EdivoFirebaseUserStream()
      ..listen((user) => _appStateNotifier.update(user));
    jwtTokenStream.listen((_) {});
    Future.delayed(
      Duration(seconds: 2),
          () => _appStateNotifier.stopShowingSplashImage(),
    );
  }

  @override
  void dispose() {
    authUserSub.cancel();

    super.dispose();
  }

  void setLocale(String language) {
    setState(() => _locale = createLocale(language));
  }

  void setThemeMode(ThemeMode mode) => setState(() {
    _themeMode = mode;
    AppTheme.saveThemeMode(mode);
  });

  @override
  Widget build(BuildContext context) {

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'EDGE',
      localizationsDelegates: [
        FFLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
      ],
      theme: ThemeData(brightness: Brightness.light),
      darkTheme: ThemeData(brightness: Brightness.light),
      themeMode: _themeMode,
      //routeInformationParser: _router.routeInformationParser,
      //routeInformationProvider: _router.routeInformationProvider,
      //routerDelegate: _router.routerDelegate,
      routerConfig: _router,
      builder: (_, child) => DynamicLinksHandler(
        router: _router,
        child: child!,
      ),
    );
  }
}

class NavBarPage extends StatefulWidget {
  NavBarPage({Key? key, this.initialPage, this.page}) : super(key: key);

  final String? initialPage;
  final Widget? page;

  @override
  _NavBarPageState createState() => _NavBarPageState();
}

/// This is the private State class that goes with NavBarPage.
class _NavBarPageState extends State<NavBarPage> {
  String _currentPageName = 'Home';
  late Widget? _currentPage;

  @override
  void initState() {
    super.initState();
    _currentPageName = widget.initialPage ?? _currentPageName;
    _currentPage = widget.page;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<UsersRecord>(
        stream: UsersRecord.getDocument(currentUserReference!),
        builder: (context, snapshot) {
          var currentUser = snapshot.data;
          if (!snapshot.hasData) {
            return Container();
          }

          // get the authenticated user
          List<String> userRoles = currentUser?.roles?.toList() ?? [];

          var isEnabled = (currentUser?.isStudent ?? false);

          var tabs = {};
          List<BottomNavigationBarItem> bottomNavigationBarItems = [];
          if (isEnabled) {
            tabs = {
              'Home': HomeWidget(),
              'Events': GalleryVideosScreen(),
              //'Library': LibraryWidget(),
              'Notification': NotificationScreen(),
              'MoreMenu': MoreMenuWidget(),
            };

            bottomNavigationBarItems = [
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.home,
                  size: 20,
                  color: _currentPageName == 'Home'
                      ? AppTheme.of(context).primary
                      : AppTheme.of(context).grayIcon,
                ),
                label: 'Home',
                tooltip: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  FontAwesomeIcons.barsProgress,
                  size: 20,
                  color: _currentPageName == 'Events'
                      ? AppTheme.of(context).primary
                      : AppTheme.of(context).grayIcon,
                ),
                label: 'Downloads',
                tooltip: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  FontAwesomeIcons.bell,
                  size: 20,
                  color: _currentPageName == 'Notification'
                      ? AppTheme.of(context).primary
                      : AppTheme.of(context).grayIcon,
                ),
                label: 'Notification',
                tooltip: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.settings,
                  size: 20,
                  color: _currentPageName == 'MoreMenu'
                      ? AppTheme.of(context).primary
                      : AppTheme.of(context).grayIcon,
                ),
                label: 'Settings',
                tooltip: '',
              ),
            ];

          } else {
            return Scaffold(
              body: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Padding(
                    padding:
                    EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    child: Text(
                      "Invalid User",
                      style:
                      AppTheme.of(context).headlineSmall.override(
                        fontFamily: 'Outfit',
                        color: AppTheme.of(context).primary,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                    EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: ButtonWidget(
                            onPressed: () async {
                              logFirebaseEvent('MORE_MENU_PAGE_Button_ON_TAP');
                              ExtendedGoRouter.of(context).prepareAuthEvent();
                              await authManager.signOut();
                              ExtendedGoRouter.of(context)
                                  .clearRedirectLocation();
                              if (!kIsWeb)
                                context.goNamedAuth('Welcome', context.mounted);
                              else
                                context.goNamedAuth('Login', context.mounted);
                            },
                            text: 'Logout',
                            options: ButtonOptions(
                              width: 190,
                              height: 50,
                              padding:
                              EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                              iconPadding:
                              EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                              color: Color(0xFFA39CF5),
                              textStyle: AppTheme.of(context)
                                  .titleMedium
                                  .override(
                                fontFamily: 'Outfit',
                                color: Colors.white,
                              ),
                              elevation: 3,
                              borderSide: BorderSide(
                                color: Colors.transparent,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.circular(3.0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          if (!tabs.keys.contains(_currentPageName)) {
            _currentPageName = tabs.keys.first;
          }
          _currentPage = tabs[_currentPageName];

          final currentIndex = tabs.keys.toList().indexOf(_currentPageName);

          return Scaffold(
            body: _currentPage ?? tabs[_currentPageName],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: currentIndex,
              onTap: (i) => setState(() {
                _currentPage = null;
                _currentPageName = tabs.keys.toList()[i];
              }),
              selectedLabelStyle: TextStyle(fontSize: 12.0, height: 2.2),
              unselectedLabelStyle: TextStyle(fontSize: 12.0, height: 2.2),
              backgroundColor: AppTheme.of(context).secondaryBackground,
              selectedItemColor: AppTheme.of(context).quaternary,
              unselectedItemColor:
              Theme.of(context).brightness == Brightness.light
                  ? AppTheme.of(context).grayIcon
                  : Colors.white,
              showSelectedLabels: true,
              showUnselectedLabels: true,
              selectedFontSize: 16.0,
              unselectedFontSize: 16.0,
              type: BottomNavigationBarType.fixed,
              items: bottomNavigationBarItems,
            ),
          );
        });
  }
}
