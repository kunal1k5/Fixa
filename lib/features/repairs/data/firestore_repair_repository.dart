import '../domain/entities.dart';
import '../domain/repair_repository.dart';

class FirestoreRepairRepository implements RepairRepository {
  FirestoreRepairRepository();

  final List<RepairRequestEntity> _requests = <RepairRequestEntity>[];

  @override
  Future<void> createRepairRequest(RepairRequestEntity req) async {
    _requests.add(req);
  }
}
