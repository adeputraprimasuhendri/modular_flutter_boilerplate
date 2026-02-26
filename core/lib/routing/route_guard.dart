import 'package:flutter/material.dart';

abstract class RouteGuard {
  Future<bool> canActivate(BuildContext context);
}
