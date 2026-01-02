class HomeState {}

class HomeInitialState extends HomeState {}

class ChangeBottomNavState extends HomeState {}

class GetbannersLoadingState extends HomeState {}

class GetbannersSuccessState extends HomeState {}

class GetbannersErrorState extends HomeState {
  final String error;

  GetbannersErrorState(this.error);
}

class GetCategoriesLoadingState extends HomeState {}

class GetCategoriesSuccessState extends HomeState {}

class GetCategoriesErrorState extends HomeState {
  final String error;

  GetCategoriesErrorState(this.error);
}

class GetProductsLoadingState extends HomeState {}

class GetProductsSuccessState extends HomeState {}

class GetProductsErrorState extends HomeState {
  final String error;

  GetProductsErrorState(this.error);
}

class ChooseCategoryState extends HomeState {}

class GetProductDetailsLoadingState extends HomeState {}

class GetProductDetailsSuccessState extends HomeState {}

class GetProductDetailsErrorState extends HomeState {
  final String error;

  GetProductDetailsErrorState(this.error);
}

class ChooseProductState extends HomeState {}
class GetBrandsLoadingState extends HomeState{}

class GetBrandsSuccessState extends HomeState{}

class GetBrandsErrorState extends HomeState{
  final String error;

  GetBrandsErrorState(this.error);
}
class ChangeMarkerState extends HomeState {}
class MapControllerChangedState extends HomeState {}