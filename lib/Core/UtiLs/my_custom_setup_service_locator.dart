import 'package:bookly_mvvm/Core/UtiLs/my_custom_api_service.dart';
import 'package:bookly_mvvm/Features/My_Home_View/Data/Repo/my_home_view_repo_impl.dart';
import 'package:bookly_mvvm/Features/My_Search_View/Data/Repo/my_search_view_repo_impl.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
void myCustomSetupServiceLocator() {
  getIt.registerSingleton<MyCustomHomeViewRepoImpLement>(
    MyCustomHomeViewRepoImpLement(myCustomAPIService: MyCustomAPIService()),
  );
  getIt.registerSingleton<MyCustomSearchViewRepoImpLement>(
    MyCustomSearchViewRepoImpLement(myCustomAPIService: MyCustomAPIService()),
  );
}
