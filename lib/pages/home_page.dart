import 'package:bmi_calculator/bloc/bmi_bloc.dart';
import 'package:bmi_calculator/constants/colors.dart';
import 'package:bmi_calculator/pages/result_page.dart';
import 'package:bmi_calculator/widgets/appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => BmiBloc(),
        child: Scaffold(
          backgroundColor: pageBackground,
          appBar: myAppbar,
          body: BlocBuilder<BmiBloc, BmiState>(
            builder: (context, state) {
              if (state is InitialBmiState) {
                final bmiBloc = context.read<BmiBloc>();
                return Column(
                  children: [
                    const Expanded(
                      flex: 6,
                      child: Padding(
                        padding: EdgeInsets.all(10),
                        child: Column(
                          children: [
                            GenderCards(),
                            Gap(10),
                            HeightCard(),
                            Gap(10),
                            WeightAgeCards(),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                        flex: 1,
                        child: CalculateButton(bmiBloc: bmiBloc, state: state))
                  ],
                );
              } else {
                return const Text("Loading...");
              }
            },
          ),
        ));
  }
}

class CalculateButton extends StatelessWidget {
  final BmiBloc bmiBloc;
  final InitialBmiState state;
  const CalculateButton({
    super.key,
    required this.bmiBloc,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // bmiBloc.add(CalculateBmi(state.weight, state.height));
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => ResultPage(initialBmiState: state),
        ));
      },
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        decoration: const BoxDecoration(color: calculateBackground),
        child: const Text(
          "Calculate",
          style: TextStyle(
              color: textColor, fontSize: 32, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class HeightCard extends StatelessWidget {
  const HeightCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 150,
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: BoxDecoration(
          color: unselectedBackground, borderRadius: BorderRadius.circular(12)),
      child: BlocBuilder<BmiBloc, BmiState>(
        builder: (context, state) {
          if (state is InitialBmiState) {
            return Column(
              children: [
                const Text(
                  "Height",
                  style: TextStyle(color: buttonBackground, fontSize: 17),
                ),
                const Gap(10),
                RichText(
                  text: TextSpan(
                      text: "${state.height}",
                      style: const TextStyle(
                          color: textColor,
                          fontSize: 30,
                          fontWeight: FontWeight.bold),
                      children: const [
                        TextSpan(
                          text: "cm",
                          style: TextStyle(
                            color: textColor,
                            fontSize: 10,
                          ),
                        )
                      ]),
                ),
                Slider(
                  value: state.height.toDouble(),
                  min: 0,
                  max: 300,
                  onChanged: (value) => context
                      .read<BmiBloc>()
                      .add(SetHeight(state, value.toInt())),
                  activeColor: const Color(0xffE83D67),
                )
              ],
            );
          } else {
            return Container();
          }
        },
      ),
    );
  }
}

class GenderCards extends StatelessWidget {
  const GenderCards({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BmiBloc, BmiState>(
      builder: (context, state) {
        // Cek apakah state adalah InitialBmiState
        if (state is InitialBmiState) {
          return Row(
            children: [
              _GenderCard(
                icon: "assets/images/male_symbol.png",
                name: "Male",
                isSelected: state.gender == "male",
                onTap: () => _selectGender(context, "male"),
              ),
              const Gap(10),
              _GenderCard(
                icon: "assets/images/female_symbol.png",
                name: "Female",
                isSelected: state.gender == "female",
                onTap: () => _selectGender(context, "female"),
              ),
            ],
          );
        } else {
          // Fallback jika state tidak sesuai
          return const SizedBox.shrink();
        }
      },
    );
  }

  /// Fungsi untuk mengubah gender
  void _selectGender(BuildContext context, String gender) {
    final bloc = context.read<BmiBloc>();
    bloc.add(SetGender(bloc.state as InitialBmiState, gender));
  }
}

class _GenderCard extends StatelessWidget {
  final String icon;
  final String name;
  final bool isSelected;
  final VoidCallback onTap;

  const _GenderCard({
    required this.icon,
    required this.name,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          width: 155,
          height: 140,
          decoration: BoxDecoration(
            color: isSelected ? selectedBackground : unselectedBackground,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                icon,
                fit: BoxFit.cover,
                width: 100,
                height: 100,
              ),
              const SizedBox(height: 10),
              Text(
                name,
                style: const TextStyle(color: buttonBackground, fontSize: 17),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WeightAgeCards extends StatelessWidget {
  const WeightAgeCards({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BmiBloc, BmiState>(
      builder: (context, state) {
        // Cek apakah state adalah InitialBmiState
        if (state is InitialBmiState) {
          return Row(
            children: [
              _WeightAgeCard(
                title: "Weight",
                number: state.weight,
                handleDecrement: () => _decrementWeight(context),
                handleIncrement: () => _incrementWeight(context),
              ),
              const Gap(10),
              _WeightAgeCard(
                title: "Age",
                number: state.age,
                handleDecrement: () => _decrementAge(context),
                handleIncrement: () => _incrementAge(context),
              ),
            ],
          );
        } else {
          // Fallback jika state tidak sesuai
          return const SizedBox.shrink();
        }
      },
    );
  }

  void _incrementWeight(BuildContext context) {
    final bloc = context.read<BmiBloc>();
    bloc.add(IncrementWeight(bloc.state as InitialBmiState));
  }

  void _decrementWeight(BuildContext context) {
    final bloc = context.read<BmiBloc>();
    bloc.add(DecrementWeight(bloc.state as InitialBmiState));
  }

  void _incrementAge(BuildContext context) {
    final bloc = context.read<BmiBloc>();
    bloc.add(IncrementAge(bloc.state as InitialBmiState));
  }

  void _decrementAge(BuildContext context) {
    final bloc = context.read<BmiBloc>();
    bloc.add(DecrementAge(bloc.state as InitialBmiState));
  }
}

class _WeightAgeCard extends StatelessWidget {
  final String title;
  final int number;
  final VoidCallback handleIncrement;
  final VoidCallback handleDecrement;

  const _WeightAgeCard({
    required this.title,
    required this.number,
    required this.handleIncrement,
    required this.handleDecrement,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          color: unselectedBackground,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: const TextStyle(color: buttonBackground, fontSize: 17),
            ),
            const SizedBox(height: 10),
            Text(
              "$number",
              style: const TextStyle(
                  color: textColor, fontSize: 30, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                    onTap: handleDecrement, child: _button(Icons.remove)),
                GestureDetector(
                    onTap: handleIncrement, child: _button(Icons.add)),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _button(IconData icon) {
    return Container(
        height: 32,
        width: 32,
        decoration: BoxDecoration(
            color: buttonBackground,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0x00000000).withOpacity(1),
                offset: const Offset(4, 4),
                blurRadius: 5,
                spreadRadius: -2,
              )
            ]),
        child: Center(
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ));
  }
}
