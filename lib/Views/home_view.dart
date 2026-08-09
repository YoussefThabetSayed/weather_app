import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/Views/search_view.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit_states.dart';
import 'package:weather_app/services/weather_service.dart';
import '../widgets/InfoWeatherBody.dart';
import '../widgets/NoWeatherBody.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        actions: [
          IconButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return const SearchView();
            },),);
          },
            icon: const Icon(
                Icons.search
            ),
          )
        ],
      ),
      body: BlocBuilder<GetWeatherCubit, WeatherState>(
          builder: (context,state){
            if (state is InitialState){
              return const NoWeatherBody();
            }else if(state is WeatherLoadedState){
              return   InfoWeatherBody(
                weather: state.weatherModel,
              );
            }else{
              return const Center(child: Text('Oops There Was an Error!',
              style: TextStyle(fontSize: 24),
              ));
            }
          }),
    );
  }
}
