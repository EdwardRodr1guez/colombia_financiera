import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:colombia_financiera/features/funds/domain/entities/fund.dart';
import 'package:colombia_financiera/features/funds/presentation/providers/dependency_providers.dart';

/// Provider que obtiene la lista de fondos disponibles.
final fundsProvider = FutureProvider<List<Fund>>((ref) async {
  final repository = ref.watch(fundRepositoryProvider);
  return repository.getAll();
});
