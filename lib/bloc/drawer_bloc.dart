import 'package:flutter_bloc/flutter_bloc.dart';
import 'drawer_event.dart';
import 'drawer_state.dart';

class DrawerBloc extends Bloc<DrawerEvent, DrawerState> {
  DrawerBloc() : super(DrawerClosed()) {
    on<ToggleDrawer>((event, emit) {
      if (state is DrawerClosed) {
        emit(DrawerOpen());
      } else {
        emit(DrawerClosed());
      }
    });

    on<CloseDrawer>((event, emit) {
      emit(DrawerClosed());
    });
  }
}
