import 'package:easacc_task/core/resources/route_manager.dart';
import 'package:easacc_task/presentation/textstyles.dart';
import 'package:flutter/material.dart';

class CommonAppbar extends StatefulWidget implements PreferredSizeWidget {
  const CommonAppbar({
    required this.title,
    this.boldFont = true,
    this.appBarShadow = false,
    this.actions,
    super.key,
  });

  final String title;
  final bool boldFont;
  final List<Widget>? actions;
  final bool appBarShadow;

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  State<CommonAppbar> createState() => _CommonAppbarState();
}

class _CommonAppbarState extends State<CommonAppbar> {
  late final bool canPop;
  @override
  void initState() {
    canPop = RouteManager.canPop();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final appBarWidget = SafeArea(
      minimum: const EdgeInsets.only(top: 40),
      child: AppBar(
        elevation: 0,
        toolbarHeight: 50,
        automaticallyImplyLeading: false,
        actions: widget.actions,
        actionsPadding: const EdgeInsetsDirectional.only(end: 16),
        leading: canPop
            ? IconButton(
                onPressed: () => RouteManager.pop(),
                icon: Icon(Icons.arrow_back_ios),
              )
            : null,
        centerTitle: false,
        titleSpacing: canPop ? 0 : 16,
        title: Text(
          widget.title,
          maxLines: 2,
          style: TextStyleFactory.getTextStyle(
            fontSize: 24,
            fontWeight: widget.boldFont ? FontWeight.bold : FontWeight.w400,
          ),
          textAlign: TextAlign.start,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
    return appBarWidget;
  }
}
