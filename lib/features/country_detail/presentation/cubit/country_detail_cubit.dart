import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repository/country_detail_repository.dart';
import 'country_detail_state.dart';

class CountryDetailCubit extends Cubit<CountryDetailState> {
  final CountryDetailRepository _repository;

  CountryDetailCubit(this._repository) : super(DetailInitial());

  Future<void> fetchCountryDetail(String cca2) async {
  emit(DetailLoading());
  print("FETCHING DATA FOR: $cca2"); 
  try {
    final country = await _repository.getCountryByCode(cca2);
    print("DATA i am receiving: ${country.name}"); 
    emit(DetailLoaded(country));
  } catch (e) {
    print("ERROR : $e"); 
    emit(DetailError(e.toString()));
  }
}
}