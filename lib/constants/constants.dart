import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:intl/intl.dart';

class Constants {
  static final apiKey = dotenv.env['APIKEY'];

  static String formattedDate = DateFormat(
    'EEEE, dd MMMM yyyy',
  ).format(DateTime.now());
}
