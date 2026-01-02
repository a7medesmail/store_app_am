import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:store_app_am/core/network/remote/api_endpoint.dart';
import 'package:store_app_am/core/network/remote/dio_helper.dart';
import 'package:store_app_am/core/util/cubit/home_state.dart';
import 'package:store_app_am/features/home/data/models/banners_model.dart';
import 'package:store_app_am/features/home/data/models/brands_model.dart';
import 'package:store_app_am/features/home/data/models/cateories_model.dart';
import 'package:store_app_am/features/home/data/models/products_model.dart';
import 'package:store_app_am/features/home/presentation/widgets/cart_widget.dart';
import 'package:store_app_am/features/home/presentation/widgets/explore_widget.dart';
import 'package:store_app_am/features/home/presentation/widgets/home_widget.dart';
import 'package:store_app_am/features/home/presentation/widgets/profile_widget.dart';
import 'package:store_app_am/features/product_details/data/product_details_model.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitialState());

  static HomeCubit get(BuildContext context) =>
      BlocProvider.of<HomeCubit>(context);
  List<String> titles = [
    'Store App',
    'Explore',
    'Cart',
    'Profile',
  ];
  List<Widget> screens = [
    const HomeWidget(),
    const ExploreWidget(),
    const CartWidget(),
    const ProfileWidget()
  ];
  int currentIndex = 0;
  void changeBottomNav(int index) {
    currentIndex = index;

    emit(ChangeBottomNavState());
  }

  BannersModel? bannerModel;
  void getBanners() async {
    bannerModel = null;
    emit(GetbannersLoadingState());
    final result = await DioHelper.get(path: bannersEndpoint);
    result.fold(ifLeft: (error) {
      emit(GetbannersErrorState(error));
      debugPrint('Error fetching banners: $error');
    }, ifRight: (response) {
      try {
        bannerModel = BannersModel.fromjson(response);
        debugPrint('Banners fetched: ${bannerModel!.banners.length}');
        emit(GetbannersSuccessState());
      } catch (e) {
        emit(GetbannersErrorState(e.toString()));
      }
    });
  }

//choose category
  int selectedCategoryIndex = 0;
  CategoriesModel? categoriesModel;
  void getCategories() async {
    if (categoriesModel != null) {
      return;
    }
    categoriesModel = null;
    emit(GetCategoriesLoadingState());
    final result = await DioHelper.get(path: categoriesEndpoint);
    result.fold(ifLeft: (error) {
      emit(GetCategoriesErrorState(error));
      debugPrint('Error fetching categories: $error');
    }, ifRight: (response) {
      try {
        categoriesModel = CategoriesModel.fromjson(response);
        if (selectedCategoryIndex == 0) {
          getProducts(id: categoriesModel!.categories[0].id);
        }
        debugPrint('Categories fetched: ${categoriesModel?.categories.length}');
        emit(GetCategoriesSuccessState());
      } catch (e) {
        emit(GetCategoriesErrorState(e.toString()));
      }
    });
  }

  void chooseCategory(int index) {
    if (selectedCategoryIndex == index) return;
    selectedCategoryIndex = index;
    emit(ChooseCategoryState());
    getProducts(id: categoriesModel!.categories[index].id);
  }

  ProductsModel? productsModel;
  Map<int,ProductsModel>productCachedData={};
  void getProducts({required int id}) async {
    if (productCachedData.containsKey(id)) {
      productsModel=productCachedData[id];
      emit(GetProductsSuccessState());
      return;
    }
    productsModel = null;
    emit(GetProductsLoadingState());
    final result = await DioHelper.get(path: '$productsEndpoint$id');
    result.fold(ifLeft: (error) {
      emit(GetProductsErrorState(error));
      debugPrint('Error fetching products: $error');
    }, ifRight: (response) {
      try {
        productsModel = ProductsModel.fromjson(response);
        productCachedData[id]=productsModel!;
        debugPrint('Products fetched: ${productsModel?.products.length}');
        emit(GetProductsSuccessState());
      } catch (e) {
        emit(GetProductsErrorState(e.toString()));
      }
    });
  }

  ProductDetailsModel? productsDetails;
  void getProductDetails({required int id}) async {
    productsDetails = null;
    emit(GetProductDetailsLoadingState());
    final result = await DioHelper.get(path: '$productDetailsEndpoint$id');
    result.fold(ifLeft: (error) {
      emit(GetProductDetailsErrorState(error));
      debugPrint('Error fetching products Details: $error');
    }, ifRight: (response) {
      try {
        productsDetails = ProductDetailsModel.fromjson(response);
          debugPrint(
              'Products Details fetched: ${productsModel?.products.length}');
          emit(GetProductDetailsSuccessState());
        
      } catch (e) {
        emit(GetProductDetailsErrorState(e.toString()));
      }
    });
  }

  BrandsModel? brandsModel;
  void getBrands() async {
    brandsModel = null;
    emit(GetBrandsLoadingState());
    final result = await DioHelper.get(path: brandsEndpoint);
    result.fold(ifLeft: (error) {
      emit(GetBrandsErrorState(error));
      debugPrint('Error fetching Brands: $error');
    }, ifRight: (response) {
      try {
        brandsModel = BrandsModel.fromJson(response);
        debugPrint('Brands fetched: ${brandsModel?.brands?.length}');
        emit(GetBrandsSuccessState());
      } catch (e) {
        emit(GetBrandsErrorState(e.toString()));
      }
    });
  }
   GoogleMapController? _mapsController;

  GoogleMapController? get mapsController => _mapsController;

  set mapsController(GoogleMapController? value) {
    _mapsController = value;
    emit(MapControllerChangedState());
  }
  Marker _marker = Marker(
    markerId: MarkerId('current_location'),
    position: LatLng(30.163656, 31.625738),
    draggable: true,
    icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
    onDragStart: (LatLng position) {
      debugPrint('Marker dragged to: ${position.latitude}, ${position.longitude}');
    },
    infoWindow: InfoWindow(title: 'Current Location'),
  );

  Marker get marker => _marker;

  set marker(Marker value) {
    _marker = value;
    emit(ChangeMarkerState());
  }
}

