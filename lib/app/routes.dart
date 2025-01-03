import 'package:go_router/go_router.dart';
import 'package:suziwe/components/budget/settings/budget_settings.dart';
import 'package:suziwe/screens/budget/budget_analytics.dart';
import 'package:suziwe/screens/transaction/transaction_list.dart';
import '../models/expense.dart';
import '../screens/income/add_income_screen.dart';
import '../screens/onboarding/onboarding_screen.dart';
import '../screens/settings/currency_settings.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/auth/signup.dart';
import '../screens/onboarding/setup_screen.dart';
import '../screens/budget/budget_screen.dart';
import '../screens/currency/currency_screen.dart';
import '../screens/shopping/shopping_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/notifications/notifications_screen.dart';
import '../screens/expense/add_expense_screen.dart';
import '../screens/expense/edit_expense_screen.dart';


final router = GoRouter(
  initialLocation: '/',
  routes: [
    // Auth & Onboarding
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const Signup(),
    ),
    GoRoute(
      path: '/setup',
      builder: (context, state) => const SetupScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),

    // Main Screens
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),

    // Budget Management
    GoRoute(
      path: '/budget',
      builder: (context, state) => const BudgetScreen(),
    ),
    GoRoute(
      path: '/add-income',
      builder: (context, state) => const AddIncomeScreen(),
    ),
    GoRoute(
      path: '/budget-settings',
      builder: (context, state) => const BudgetSettings(),
    ),
    GoRoute(
      path: '/budget-analytics',
      builder: (context, state) => const BudgetAnalyticsScreen(),
    ),

    // Currency
    GoRoute(
      path: '/currency',
      builder: (context, state) => const CurrencyScreen(),
    ),
    GoRoute(
      path: '/currency-settings',
      builder: (context, state) => const CurrencySettingsScreen(),
    ),

    // Shopping & Expenses
    GoRoute(
      path: '/shopping',
      builder: (context, state) => const ShoppingScreen(),
    ),
    GoRoute(
      path: '/transaction',
      builder: (context, state) => const TransactionList(),
    ),
    GoRoute(
      path: '/shopping-list',
   //   builder: (context, state) => const ShoppingListScreen(),
    ),
    GoRoute(
      path: '/add-expense',
      builder: (context, state) => const AddExpenseScreen(),
    ),
    GoRoute(
      path: '/edit-expense',
      builder: (context, state) {
        final expense = state.extra as Expense;
        return EditExpenseScreen(expense: expense);
      },
    ),
   /* GoRoute(
      path: '/recent-expenses',
      builder: (context, state) {
        final DashboardState dashboard;
        final expense = state.extra as Expense;
        return RecentExpensesList(expenses: dashboard.recentExpenses,);
      },
    ),*/
  ],
);