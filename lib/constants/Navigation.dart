import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

// Events
abstract class NavigationEvent extends Equatable {
  const NavigationEvent();
}

class TabSelected extends NavigationEvent {
  final int index;

  const TabSelected(this.index);

  @override
  List<Object> get props => [index];
}

// States
class NavigationState extends Equatable {
  final int selectedIndex;

  const NavigationState({required this.selectedIndex});

  @override
  List<Object> get props => [selectedIndex];
}

class NavigationBloc extends Bloc<NavigationEvent, NavigationState> {
  NavigationBloc() : super(const NavigationState(selectedIndex: 0)) {
    on<TabSelected>((event, emit) {
      emit(NavigationState(selectedIndex: event.index));
    });
  }
}