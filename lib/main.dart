import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:timeago/timeago.dart' as timeago;

import 'app.dart';
import 'core/supabase/supabase_client.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SupabaseConfig.initialize();
  await initializeDateFormatting('id_ID', null);
  timeago.setLocaleMessages('id', timeago.IdMessages());

  runApp(
    const ProviderScope(
      child: KolaboaApp(),
    ),
  );
}
