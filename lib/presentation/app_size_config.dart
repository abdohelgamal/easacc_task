import 'dart:developer';

import 'package:flutter/material.dart';

class AppSizeConfig {
  factory AppSizeConfig() {
    _instance ??= AppSizeConfig._();
    return _instance!;
  }
  AppSizeConfig._();

  void init(BuildContext context) {
    final mq = MediaQuery.of(context);
    width = mq.size.width;
    height = mq.size.height;
    isTablet = mq.size.shortestSide >= 600;
    topViewPadding = mq.viewPadding.top;
    navBarHeight = mq.padding.bottom;
    log('width: $width');
    log('height: $height');
    log('isTablet: $isTablet');
    log('topViewPadding: $topViewPadding');
    log('navBarHeight: $navBarHeight');
  }

  static AppSizeConfig? _instance;
  late bool isTablet;
  late double height;
  late double width;
  late double topViewPadding;
  late double navBarHeight;
}
