import 'package:bmi_calculator/bloc/bmi_bloc.dart';
import 'package:bmi_calculator/constants/colors.dart';
import 'package:bmi_calculator/widgets/appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class ResultPage extends StatelessWidget {
  final InitialBmiState initialBmiState;
  const ResultPage({super.key, required this.initialBmiState});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BmiBloc()
        ..add(CalculateBmi(initialBmiState.weight, initialBmiState.height)),
      child: Scaffold(
        backgroundColor: pageBackground,
        appBar: myAppbar,
        body: BlocBuilder<BmiBloc, BmiState>(
          builder: (context, state) {
            if (state is CalculatedBmi) {
              Map<String, dynamic> bmiData = state.getBmiData;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 6,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Your Result",
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Gap(10),
                              Expanded(
                                child: BmiResult(
                                  boxWidth: constraints.maxWidth,
                                  boxHeight: constraints.maxHeight * 0.8,
                                  bmiData: bmiData,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const Expanded(
                    flex: 1,
                    child: ReCalculateButton(),
                  ),
                ],
              );
            } else {
              return Container();
            }
          },
        ),
      ),
    );
  }
}

class BmiResult extends StatelessWidget {
  final double boxWidth;
  final double boxHeight;
  final Map<String, dynamic> bmiData;

  const BmiResult({
    super.key,
    required this.boxWidth,
    required this.boxHeight,
    required this.bmiData,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        width: boxWidth,
        height: boxHeight,
        decoration: BoxDecoration(
          color: unselectedBackground,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "${bmiData["bmi"].toStringAsFixed(1)}",
              style: const TextStyle(
                color: textColor,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Gap(10),
            Text(
              "${bmiData["bmi_category"]}",
              style: TextStyle(
                color: bmiData["bmi_category_color"],
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ));
  }
}

class ReCalculateButton extends StatelessWidget {
  const ReCalculateButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
      },
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        height: 60,
        decoration: const BoxDecoration(color: calculateBackground),
        child: const Text(
          "Re - Calculate",
          style: TextStyle(
            color: textColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
