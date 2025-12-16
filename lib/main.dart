import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'core/storage/hive_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  // Open Hive boxes used by the app.
  await Hive.openBox(HiveStorage.boxCart);
  await Hive.openBox(HiveStorage.boxFavorites);
  await Hive.openBox(HiveStorage.boxOrders);

  runApp(const ProviderScope(child: MuscleMartApp()));
}
