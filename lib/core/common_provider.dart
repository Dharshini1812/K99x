import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:k99x/core/services/routeservices.dart';

final routeService = Provider<RouteService>((ref) => RouteServiceImpl());
