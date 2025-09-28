import 'package:coding_task/core/utils/enums.dart';

abstract interface class UserRepository {
  Language getLanguage();
  Future<void> updateLanguage(Language language);
}
