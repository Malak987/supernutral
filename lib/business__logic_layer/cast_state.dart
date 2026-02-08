// lib/business_logic/cubit/cast_state.dart

part of 'cast_cubit.dart'; // ✅ مهم جداً: يجب يطابق اسم الملف اللي فوق

@immutable
abstract class CastState {}

class CastInitial extends CastState {}

class CastLoading extends CastState {}

class CastLoaded extends CastState {
  final List<ShowCast> cast;
  CastLoaded(this.cast);
}

class CastError extends CastState {
  final String message;
  CastError(this.message);
}