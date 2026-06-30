import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/controllers/cart/cart_cubit.dart';
import 'package:lavanda/controllers/cart/cart_states.dart';
import 'package:lavanda/models/cart_model.dart';
import 'package:lavanda/util/app_toast.dart';
import 'package:lavanda/views/cart/widgets/address_text_field.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:lavanda/views/cart/widgets/country_state_section.dart';
import 'package:lavanda/views/cart/widgets/custom_dopdown_list.dart';
import 'package:lavanda/views/cart/widgets/custom_phone_widget.dart';
import 'package:lavanda/widgets/main_button.dart';

import '../../constants/app_textstyles.dart';
import '../../util/form_field_controller.dart';
import '../../util/util.dart';

class AddAddressScreen extends StatelessWidget {
  final bool isEdit;
  final bool isShipping;
  final Address address;

  const AddAddressScreen({
    super.key,
    required this.isEdit,
    required this.isShipping,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: SafeArea(
        child: BlocConsumer<CartCubit, CartStates>(
          builder: (context, state) {
            final cubit = CartCubit.get(context);

            return Column(
              children: [
                CustomAppBar(
                  title: isEdit ? "edit_address".tr() : "add_address2".tr(),
                  isBack: true,
                ),

                Expanded(
                  child: Form(
                    key: cubit.addAddressFormKey,
                    child: ListView(
                      children: [
                        AddressTextField(
                          controller: cubit.firstNameController,
                          label: "first_name",
                          hint: "enter_first_name",
                        ),

                        AddressTextField(
                          controller: cubit.lastNameController,
                          label: "last_name",
                          hint: "enter_last_name",
                        ),

                        if (!isShipping)
                          AddressTextField(
                            controller: cubit.emailController,
                            label: "email",
                            hint: "enter_email",
                            keyboardType: TextInputType.emailAddress,
                          ),

                        AddressTextField(
                          controller: cubit.address1Controller,
                          label: "address_line_1",
                          hint: "enter_address_line_1",
                        ),

                        AddressTextField(
                          controller: cubit.address2Controller,
                          label: "address_line_2",
                          hint: "enter_address_line_2",
                        ),

                        CountryStateSection(
                          cubit: cubit,
                          // address: address,
                        ),

                        AddressTextField(
                          controller: cubit.cityController,
                          label: "city",
                          hint: "enter_city",
                        ),

                        AddressTextField(
                          controller: cubit.postalCodeController,
                          label: "postal_code",
                          hint: "enter_postal_code",
                        ),

                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: CustomPhoneWidget(
                            initialValue: cubit.phoneController.text,
                            code: cubit.selectedCountryCode,
                            updateAction: (countryCode, phoneNumber) {
                              cubit.phoneController.text = phoneNumber;
                              cubit.changeSelectedCountryCode(countryCode);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(12),
                  child: MainButton(
                    isLoading: state is EditShippingAddressSLoadingState||state is EditBillingAddressSLoadingState,
                    text: isEdit ? "save".tr() : "add".tr(),
                    onPressed: (){
                      if(cubit.addAddressFormKey.currentState!.validate()){
                        if(cubit.selectedCountry == null){
                          AppToast.show(message: "please_select_country".tr(),isError: true);
                        }
                        if(cubit.selectedCountry!=null&&cubit.selectedCountry!=""){
                          final states = cubit.countries.where((e)=>cubit.selectedCountry==e.name).toList().firstOrNull;
                          if(states!=null&&states.states.isNotEmpty&&(cubit.selectedState==null||cubit.selectedState=="")){
                            AppToast.show(message: "please_select_state".tr(),isError: true);
                          }
                          else{
                            if(cubit.phoneController.text.isNotEmpty&&cubit.selectedCountryCode!=null&&cubit.selectedCountryCode!=""){
                              if(isShipping){
                                cubit.editShippingAddress();
                              }
                              else{
                                if(isEdit){
                                  if(isShipping){
                                    cubit.editShippingAddress();
                                  }
                                  else{
                                    cubit.editBillingAddress();
                                  }
                                }
                                else{
                                  cubit.editBillingAddress();
                                }
                              }
                            }
                            else{
                              AppToast.show(message: "please_enter_phone_number".tr(),isError: true);
                            }
                          }
                        }
                      }
                    },
                  ),
                ),
              ],
            );
          },
          listener: (context, state) {
            if(state is EditShippingAddressSuccessState||state is EditBillingAddressSuccessState){
              context.pop();
            }
          },
        ),
      ),
    );
  }
}
