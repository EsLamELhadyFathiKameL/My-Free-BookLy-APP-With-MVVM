import 'package:bookly_mvvm/Core/ModeL/book_model.dart';
import 'package:bookly_mvvm/Core/UtiLs/my_custom_setup_service_locator.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Data/Repo/my_home_view_repo_impl.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/Manager/My_Custom_Fetch_SimiLar_Books_Cubit/my_custom_fetch_similar_books_cubit.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/my_book_details_view.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/View/my_home_view.dart';
import 'package:bookly_mvvm/Features/My_Search_View/Data/Repo/my_search_view_repo_impl.dart';
import 'package:bookly_mvvm/Features/My_Search_View/Presentation/Manager/My_Custom_Fetch_Search_Books_Cubit/my_custom_fetch_search_books_cubit.dart';
import 'package:bookly_mvvm/Features/My_Search_View/Presentation/View/my_search_view.dart';
import 'package:bookly_mvvm/Features/My_SpLash_View/Presentation/View/my_splash_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class MyCustomAPPRouter {
  static const String kSpLashView = "/";
  static const String kHomeView = "/MyHomeView";
  static const String kBookDetaiLsView = "/MyBookDetaiLsView";
  static const String kSearchView = "/MySearchView";
  static GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: kSpLashView,
        builder: (context, state) => const MySpLashView(),
      ),
      GoRoute(path: kHomeView, builder: (context, state) => const MyHomeView()),
      GoRoute(
        path: kBookDetaiLsView,
        builder:
            (context, state) => BlocProvider(
              create:
                  (context) => MyCustomFetchSimiLarBooksCubit(
                    myCustomHomeViewRepo:
                        getIt.get<MyCustomHomeViewRepoImpLement>(),
                  ),
              child: MyBookDetaiLsView(myBookModeL: state.extra as BookModel),
            ),
      ),
      GoRoute(
        path: kSearchView,
        builder:
            (context, state) => BlocProvider(
              create:
                  (context) => MyCustomFetchSearchBooksCubit(
                    myCustomSearchViewRepo:
                        getIt.get<MyCustomSearchViewRepoImpLement>(),
                  ),
              child: const MySearchView(),
            ),
      ),
    ],
  );
}
