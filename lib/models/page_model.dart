import 'dart:ui';

import 'package:flutter_animation/app_routes.dart';

class Page {
  final String title;
  final String route;
  final Color color;

  const Page({
    required this.title,
    required this.route,
    required this.color,
  });
}

const List<Page> animationPages = [
  Page(
    title: "ScrollListDemo",
    route: AppRoutes.scrollList,
    color: Color(0xFFD32F2F),
  ),
  Page(
    title: "shoppingCardAnimation",
    route: AppRoutes.shoppingCardAnimation,
    color: Color(0xFFE91E63),
  ),
  Page(
    title: "OnBoardingAnimation",
    route: AppRoutes.onBoardingAnimation,
    color: Color(0xFF9C27B0),
  ),
  Page(
    title: "AnimatedListDemo",
    route: AppRoutes.animatedList,
    color: Color(0xFF673AB7),
  ),
  Page(
    title: "Background Animation Demo",
    route: AppRoutes.animatedBackground,
    color: Color(0xFF3F51B5),
  ),
  Page(
    title: "Button Animation Demo",
    route: AppRoutes.buttonAnimation,
    color: Color(0xFF1976D2),
  ),
  Page(
    title: "Download Button Animation Demo",
    route: AppRoutes.downloadButtonAnimation,
    color: Color(0xFF0288D1),
  ),
  Page(
    title: "Draggable-Scrollable Demo",
    route: AppRoutes.draggableScrollable,
    color: Color(0xFF0097A7),
  ),
  Page(
    title: "Fab Circular Animation Demo",
    route: AppRoutes.fabCircular,
    color: Color(0xFF00796B),
  ),
  Page(
    title: "ListView Animation Demo",
    route: AppRoutes.listviewAnimation,
    color: Color(0xFF2E7D32),
  ),
  Page(
    title: "Splash Screen Demo",
    route: AppRoutes.splashScreen,
    color: Color(0xFF558B2F),
  ),
  Page(
    title: "Moving Object Animation Demo",
    route: AppRoutes.movingObjectAnimation,
    color: Color(0xFF827717),
  ),
  Page(
    title: "Movie Animation Demo",
    route: AppRoutes.movieAnimation,
    color: Color(0xFFC08400),
  ),
  Page(
    title: "Rive Login Demo",
    route: AppRoutes.riveLogin,
    color: Color(0xFFEF6C00),
  ),
  Page(
    title: "Scale Transition Animation Demo",
    route: AppRoutes.scaleTransitionAnimation,
    color: Color(0xFFD84315),
  ),
  Page(
    title: "Shimmer Loader Demo",
    route: AppRoutes.shimmerLoader,
    color: Color(0xFF6D4C41),
  ),
  Page(
    title: "SwipeAble Button Animation Demo",
    route: AppRoutes.swipeAbleButtonAnimation,
    color: Color(0xFF455A64),
  ),
  Page(
    title: "Swiper Animation Demo",
    route: AppRoutes.swiperAnimation,
    color: Color(0xFF616161),
  ),
  Page(
    title: "Plant Shop Demo",
    route: AppRoutes.plantShop,
    color: Color(0xFF880E4F),
  ),
  Page(
    title: "Animation 404 Demo",
    route: AppRoutes.animation404,
    color: Color(0xFF1A237E),
  ),
];
