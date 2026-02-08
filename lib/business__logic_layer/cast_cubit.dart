import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:super_natural/data_layer/models/show_cast.dart';

import '../data_layer/repository/showcast_repository.dart';

part "cast_state.dart";

class CastCubit extends Cubit<CastState> {
  final CastRepository repository;

  List<ShowCast> cast = [];

  CastCubit(this.repository) : super(CastInitial());

  Future<void> loadCast(int showId) async {
    emit(CastLoading());
    try {
      cast = await repository.getShowCast(showId);
      emit(CastLoaded(cast));
    } catch (e) {
      emit(CastError(e.toString()));
    }
  }
}
