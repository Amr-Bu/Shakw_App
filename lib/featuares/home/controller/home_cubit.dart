import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  static HomeCubit getContext (context)=> BlocProvider.of(context);

  List<CardItem> list =[
    CardItem(name: "electricity_ministry", icon: Icons.flash_on),
    CardItem(name: "water_ministry", icon: Icons.water_drop),
    CardItem(name: "telecom_ministry", icon: Icons.sim_card),
    CardItem(name: "health_ministry", icon: Icons.health_and_safety),
    CardItem(name: "education_ministry", icon: Icons.cast_for_education),
  ];
}

class CardItem{
 final String name;
 final IconData icon;
  CardItem({required this.name,required this.icon});
}