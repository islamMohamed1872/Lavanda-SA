import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../controllers/cart/cart_cubit.dart';
import '../../../models/cart_model.dart';
import 'custom_dopdown_list.dart';

class CountryStateSection extends StatelessWidget {
  final CartCubit cubit;

  const CountryStateSection({
    super.key,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    final selectedCountry = cubit.countries.firstWhere(
          (e) => e.name == cubit.selectedCountry,
      orElse: () => cubit.countries.first,
    );

    final states = selectedCountry.states;


    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 0),
          child: CustomDropdownList<String>(
            controller: cubit.selectedCountryController,
            options: cubit.countries.map((e) => e.name).toList(),
            hintText: cubit.selectedCountry?? "select_country".tr(),
            onChanged: cubit.changeSelectedCountry,
            isSearchable: true,
            searchController: cubit.countrySearchController,
          ),
        ),

        if (states.isNotEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 0),
            child: CustomDropdownList<String>(
              controller: cubit.selectedStateController,
              options: states.map((e) => e.name).toList(),
              hintText: cubit.selectedState??"select_state".tr(),
              onChanged: cubit.changeSelectedState,
              isSearchable: true,
              searchController: cubit.stateSearchController,
            ),
          ),
      ],
    );
  }
}
