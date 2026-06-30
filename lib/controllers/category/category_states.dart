abstract class CategoryStates{}

class CategoryInitialState extends CategoryStates{}

class GetCategoriesLoadingState extends CategoryStates{}
class GetCategoriesSuccessState extends CategoryStates{}
class GetCategoriesErrorState extends CategoryStates{}

class GetCategoryProductsLoadingState extends CategoryStates{}
class GetCategoryProductsSuccessState extends CategoryStates{}
class GetCategoryProductsErrorState extends CategoryStates{}
class GetCategoryProductsEmptyState extends CategoryStates {}

class GetCategoryProductsSubCategoriesLoadingState extends CategoryStates{}
class GetCategoryProductsSubCategoriesSuccessState extends CategoryStates{}
class GetCategoryProductsSubCategoriesErrorState extends CategoryStates{}

class CategorySelectionChangedState extends CategoryStates{}

class CategorySearchState extends CategoryStates{}

class CategorySearchModeChanged extends CategoryStates{}
