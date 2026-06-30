import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/models/cart_model.dart';
import 'package:lavanda/services/session_manager.dart';
import 'package:lavanda/widgets/main_button.dart';

class NoAddressWidget extends StatelessWidget {
  const NoAddressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 140.0,
              height: 140.0,
              decoration: BoxDecoration(
                color: AppColors.secondary,
                shape: BoxShape.circle,
              ),
              alignment: AlignmentDirectional(0.0, 0.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(0.0),
                child: Image.asset(
                  'assets/images/No_Address_Yet!.png',
                  width: 84.0,
                  height: 84.0,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 8.0),
              child: Text("no_address_yet".tr(),
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium().copyWith(
                  fontFamily: 'SF Pro Display',
                  fontSize: 22.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  height: 1.5,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 32.0),
              child: Text("add_your_address".tr(),
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium().copyWith(
                  fontFamily: 'SF Pro Display',
                  fontSize: 17.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w500,
                  height: 1.5,
                ),
              ),
            ),
            MainButton(
              onPressed: () async {
                final address = SessionManager().currentUser!.billing;
                final email = SessionManager().currentUser!.email;
                context.push("/address",
                    extra: {
                      'isEditing': false,
                      'isShipping': false,
                      'address': Address(
                          firstName: address.firstName,
                          lastName: address.lastName,
                          phone: address.phone,
                          city:address.city,
                          address1: address.address1,
                          address2: address.address2,
                          postCode: address.postcode,
                          country: address.country,
                          state: address.state,
                          email: email)
                    });
              },
              text: "add_address".tr(),
            ),
          ],
        ),
      ),
    );
  }
}
