import 'package:intl/intl.dart';
import '../../data/repos/history_repo.dart';

class StreakService {
  final HistoryRepo historyRepo;
  StreakService(this.historyRepo);

  Future<int> todayCount() async {
    final all = await historyRepo.loadAll();
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    return all
        .where((h) =>
            DateFormat('yyyy-MM-dd').format(h.dateTime) == today && h.success)
        .length;
  }
}
