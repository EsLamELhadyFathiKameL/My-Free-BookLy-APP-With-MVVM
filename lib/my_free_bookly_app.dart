import 'package:bookly_mvvm/Core/UtiLs/my_custom_app_router.dart';
import 'package:bookly_mvvm/Core/UtiLs/my_custom_setup_service_locator.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Data/Repo/my_home_view_repo_impl.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/Manager/My_Custom_Fetch_Books_Cubit/my_custom_fetch_books_cubit.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Presentation/Manager/My_Custom_Fetch_Newest_Books_Cubit/my_custom_fetch_newest_books_cubit.dart';
import 'package:bookly_mvvm/my_custom_constants.dart';
import 'package:bookly_mvvm/my_custom_simple_bloc_observer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  Bloc.observer = MyCustomSimpLeBLocObserver();
  myCustomSetupServiceLocator();
  runApp(const MyFreeBookLyAPP());
}

class MyFreeBookLyAPP extends StatelessWidget {
  const MyFreeBookLyAPP({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create:
              (context) => MyCustomFetchBooksCubit(
                myCustomHomeViewRepo:
                    getIt.get<MyCustomHomeViewRepoImpLement>(),
              )..myCustomFetchBooksMethod(pageNumber: 0),
        ),
        BlocProvider(
          create:
              (context) => MyCustomFetchNewestBooksCubit(
                myCustomHomeViewRepo:
                    getIt.get<MyCustomHomeViewRepoImpLement>(),
              )..myCustomFetchNewestBooksMethod(pageNumber: 0),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: MyCustomAPPRouter.router,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: kPrimaryCoLor,
        ),
      ),
    );
  }
}
