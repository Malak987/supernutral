// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:super_natural/presentation_layer/screens/cast_screen.dart';
import 'business__logic_layer/cast_cubit.dart';
import 'data_layer/repository/showcast_repository.dart';
import 'data_layer/web_services/character_web_services.dart';
import 'package:dio/dio.dart';

void main() {
  final Dio dio = Dio(BaseOptions(
    baseUrl: 'https://api.tvmaze.com',
    connectTimeout: Duration(seconds: 30),
    receiveTimeout: Duration(seconds: 30),
  ));

  final CastWebService webService = CastWebService(dio);
  final CastRepository repository = CastRepository(castWebService: webService);

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final CastRepository repository;

  const MyApp({Key? key, required this.repository}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CastCubit(repository),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'SuperNatural Cast',
        theme: ThemeData(primarySwatch: Colors.red),
        home: CastScreen(),
      ),
    );
  }
}