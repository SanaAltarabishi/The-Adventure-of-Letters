# kids_app


                         APP STARTS
                             |
                             ↓
                  Flutter Native Splash
              (flutter_native_splash image)
                             |
                             ↓
                    Flutter initializes
                             |
                             ↓
                      main.dart
                             |
                             ↓
              setupServiceLocator()
                             |
                             ↓
                  AuthCubit is created
                             |
                             ↓
                    GoRouter starts
                             |
                             ↓
                    initialLocation
                     = AppRoutes.splash
                             |
                             ↓
                      SplashScreen
                             |
                             ↓
                  Check authentication

------------------------------------------------------------
## Scenario 1: New user (no token):
SplashScreen
      |
      ↓
AuthCubit checks SessionManager
      |
      ↓
SessionManager.isLoggedIn == false
      |
      ↓
AuthCubit emits:
AuthStatus.failure
      |
      ↓
GoRouter redirect()
      |
      ↓
Login/Register
------------------------------------------------------------
## Scenario 2: Existing parent (valid token):
SplashScreen
      |
      ↓
SessionManager finds:
token exists
parent_id exists
      |
      ↓
AuthCubit loads Parent
      |
      ↓
AuthStatus.success
parent != null
      |
      ↓
GoRouter redirect()
      |
      ↓
ParentalGatePage
----------------------------------------------------------
## Token expires (401) :
User is in RemedialBoardPage
          |
          ↓
API request
          |
          ↓
Backend responds:
401 Unauthorized
          |
          ↓
DioClient catches 401
          |
          ↓
SessionManager.forceLogoutDueToSessionExpiry()
          |
          ↓
clear token
remove parent_id
          |
          ↓
onSessionExpired stream fires
          |
          ↓
main.dart listener
          |
          ↓
AuthCubit.handleSessionExpired()
          |
          ↓
emit(AuthStatus.failure)
          |
          ↓
GoRouterRefreshStream detects change
          |
          ↓
redirect()
          |
          ↓
LoginPage