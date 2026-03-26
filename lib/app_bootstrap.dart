import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_bootstrap_native.dart'
    if (dart.library.html) 'app_bootstrap_web.dart'
    as impl;

Future<List<Override>> buildAppOverrides() => impl.buildAppOverrides();
