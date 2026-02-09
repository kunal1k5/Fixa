import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/firestore_repair_repository.dart';
import 'entities.dart';

abstract class RepairRepository {
  Future<void> createRepairRequest(RepairRequestEntity request);
}

final repairRepositoryProvider = Provider<RepairRepository>((ref) {
  return FirestoreRepairRepository();
});
