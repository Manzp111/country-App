import 'package:equatable/equatable.dart';
import '../../data/models/country_detail_model.dart';

abstract class CountryDetailState extends Equatable {
  const CountryDetailState();

  @override
  List<Object?> get props => [];
}

class DetailInitial extends CountryDetailState {}

class DetailLoading extends CountryDetailState {}

class DetailLoaded extends CountryDetailState {
  final CountryDetail country;
  const DetailLoaded(this.country);

  @override
  List<Object?> get props => [country];
}

class DetailError extends CountryDetailState {
  final String message;
  const DetailError(this.message);

  @override
  List<Object?> get props => [message];
}