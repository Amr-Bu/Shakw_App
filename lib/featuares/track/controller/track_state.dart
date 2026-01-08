part of 'track_cubit.dart';

@immutable
sealed class TrackState {}

final class TrackInitial extends TrackState {}

final class TrackLoadingState extends TrackState {}
final class TrackSuccessState extends TrackState {}
final class TrackErrorState extends TrackState {
  final String error;
  TrackErrorState(this.error);

}