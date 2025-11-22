import 'package:easacc_task/core/configs/colors_manager.dart';
import 'package:easacc_task/core/resources/assets_manager.dart';
import 'package:easacc_task/core/resources/route_manager.dart';
import 'package:easacc_task/presentation/app_size_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SocialLoginButtons extends StatelessWidget {
  const SocialLoginButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox.square(
          dimension: AppSizeConfig().isTablet ? 64 : 40,
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: ColorsManager.primary),
              borderRadius: BorderRadius.circular(
                AppSizeConfig().isTablet ? 8 : 5,
              ),
            ),
            child: InkWell(
              onTap: () {
                FocusScope.of(context).unfocus();
                RouteManager.replaceUntilOrAll(RouteManager.settings);
              },
              child: Padding(
                padding: EdgeInsets.all(AppSizeConfig().isTablet ? 20 : 8),
                child: SvgPicture.asset(AssetsManager.google),
              ),
            ),
          ),
        ),
        const SizedBox.square(dimension: 48),
        SizedBox.square(
          dimension: AppSizeConfig().isTablet ? 64 : 40,
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: ColorsManager.primary),
              borderRadius: BorderRadius.circular(
                AppSizeConfig().isTablet ? 8 : 5,
              ),
            ),
            child: InkWell(
              onTap: () {
                FocusScope.of(context).unfocus();
                RouteManager.replaceUntilOrAll(RouteManager.settings);
              },
              child: Padding(
                padding: EdgeInsets.all(AppSizeConfig().isTablet ? 20 : 8),
                child: SvgPicture.asset(AssetsManager.facebook),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
