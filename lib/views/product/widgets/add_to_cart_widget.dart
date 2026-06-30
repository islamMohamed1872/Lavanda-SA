import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/controllers/product/product_cubit.dart';
import 'package:lavanda/controllers/product/product_states.dart';
import 'package:lavanda/models/product_model.dart';
import 'package:lavanda/services/session_manager.dart';
import 'package:lavanda/util/app_toast.dart';
import 'package:lavanda/widgets/main_button.dart';

import '../../../constants/app_textstyles.dart';
import '../../../widgets/app_divider.dart';

class AddToCartWidget extends StatelessWidget {
  final ProductModel product;
  const AddToCartWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit,ProductStates>(
      builder: (context,state) {
        final cubit = ProductCubit.get(context);
        return Align(
          alignment: AlignmentDirectional(0.0, 1.0),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors
                  .primaryBackground,
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                  12.0, 12.0, 12.0, 24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 8,
                children: [
                  AppDivider(),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    spacing: 12,
                    children: [
                      Expanded(
                        child: Container(
                          height: 56.0,
                          decoration: BoxDecoration(
                            borderRadius:
                            BorderRadius.circular(12.0),
                            border: Border.all(
                              color: AppColors
                                  .primary,
                              width: 1.0,
                            ),
                          ),
                          child: Padding(
                            padding:
                            EdgeInsetsDirectional.fromSTEB(
                                12.0, 0.0, 12.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor:
                                  Colors.transparent,
                                  onTap: () async {
                                    cubit.decreaseSelectedQuantity();
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: AppColors
                                          .lightGray,
                                      borderRadius:
                                      BorderRadius.circular(
                                          8.0),
                                    ),
                                    child: Padding(
                                      padding:
                                      EdgeInsets.all(8.0),
                                      child: Icon(
                                        Icons.remove,
                                        color:
                                        AppColors
                                            .primary,
                                        size: 24.0,
                                      ),
                                    ),
                                  ),
                                ),
                                Text(
                                  cubit.selectedQuantity <= 9
                                      ? '0${cubit.selectedQuantity.toString()}'
                                      : cubit.selectedQuantity.toString(),
                                  textAlign: TextAlign.start,
                                  style:
                                  AppTextStyles
                                      .bodyMedium().copyWith(
                                    fontFamily:
                                    'SF Pro Display',
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight:
                                    FontWeight.w600,
                                    height: 1.2,
                                  ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor:
                                  Colors.transparent,
                                  onTap: () async {
                                    cubit.increaseSelectedQuantity();
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: AppColors
                                          .lightGray,
                                      borderRadius:
                                      BorderRadius.circular(
                                          8.0),
                                    ),
                                    child: Padding(
                                      padding:
                                      EdgeInsets.all(8.0),
                                      child: Icon(
                                        Icons.add,
                                        color:
                                        AppColors
                                            .primary,
                                        size: 24.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: MainButton(
                          backgroundColor:
                          cubit.isAdding? AppColors.primary.withValues(alpha: 0.5):AppColors.primary,
                          onPressed:() async {
                            if(!cubit.isAdding){
                              if (SessionManager().isLoggedIn==true) {
                                if ('outofstock' == product.stockStatus) {
                                  AppToast.show(message:"product_out_of_stock".tr(),isError: true);
                                }
                                else {
                                  // cubit.getCart();
                                  await cubit.addToCart(
                                    id: product.id,
                                    quantity: cubit.selectedQuantity.toString(),
                                    variation:[],
                                    context: context
                                  );
                                  if(state is AddToCartSuccessState){
                                    AppToast.show(message:"product_is_added_successfully".tr(),isError: false);
                                  }
                                }
                              } else {
                                AppToast.show(message:"please_login_first".tr(),isError: true);
                              }
                            }
                          },
                          text:"add_to_cart".tr(),
                        ),
                      ),
                    ]
                  ),
                ],
              ),
            ),
          ),
        );
      }
    );
  }
}
