abstract class ProductStates{}

class ProductInitialState extends ProductStates{}

class ChangeProductDataIndex extends ProductStates{}

class ChangeProductPageViewIndex extends ProductStates{}

class GetReviewsLoadingState extends ProductStates{}
class GetReviewsSuccessState extends ProductStates{}
class GetReviewsErrorState extends ProductStates{}

class GetUpSellProductsLoadingState extends ProductStates{}
class GetUpSellProductsSuccessState extends ProductStates{}
class GetUpSellProductsErrorState extends ProductStates{}

class GetRelatedProductsLoadingState extends ProductStates{}
class GetRelatedProductsSuccessState extends ProductStates{}
class GetRelatedProductsErrorState extends ProductStates{}

class GetCachedRelatedProductsLoadingState extends ProductStates{}
class GetCachedRelatedProductsSuccessState extends ProductStates{}
class GetCachedRelatedProductsErrorState extends ProductStates{}

class GetCachedUpSellProductsLoadingState extends ProductStates{}
class GetCachedUpSellProductsSuccessState extends ProductStates{}
class GetCachedUpSellProductsErrorState extends ProductStates{}

class ChangeProductSelectedQuantity extends ProductStates{}

class ChangeSelectedCityState extends ProductStates {}
class ChangeSelectedVariationState extends ProductStates {}

class AddToCartLoadingState extends ProductStates {}
class AddToCartSuccessState extends ProductStates {}
class AddToCartErrorState extends ProductStates {}

class GetCartLoadingState extends ProductStates {}
class GetCartSuccessState extends ProductStates {}
class GetCartErrorState extends ProductStates {}

class ProductFavLoadedState extends ProductStates {}
class ProductFavUpdatedState extends ProductStates {}



