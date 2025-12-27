import 'package:calculater_project/calculator_app/calculator_button.dart';
import 'package:calculater_project/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String textView = "";
  void onDigitClick(String digit) {
    if (digit == "." && textView.contains(".")) return;
    setState(() {
      textView += digit;
    });
  }

  String savedNum = "";
  String savedOp = "";
  void onOperatorClick(String operator) {
    if (savedOp.isEmpty) {
      savedNum = textView;
      savedOp = operator;
      textView = "";
      setState(() {});
    } else {
      var result = calculate(savedOp, savedNum, textView);
      savedNum = result;
      savedOp = operator;
      textView = "";
      setState(() {});
    }
  }

  void onBackSpaceClick(String _) {
    if (textView.isEmpty) return;
    textView = textView.substring(0, textView.length - 1);
    setState(() {});
  }

  void onEqual(String _) {
    var res = calculate(savedOp, savedNum, textView);
    textView = res;
    savedNum = "";
    savedOp = "";
    setState(() {});
  }

  void clearAll(String _) {
    textView == "";
    savedOp == "";
    savedNum == "";
    setState(() {});
  }

  String calculate(String savedOp, String savedNum, String textView) {
    double n1 = double.parse(savedNum);
    double n2 = double.parse(textView);
    double res = 0;
    if (savedOp == "+") {
      res = n1 + n2;
    } else if (savedOp == "-") {
      res = n1 - n2;
    } else if (savedOp == "*") {
      res = n1 * n2;
    } else if (savedOp == "/") {
      res = n1 / n2;
    }
    return res.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Container(
                alignment: Alignment.centerRight,
                child: Text(
                  textView,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 6,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: Column(
                        children: [
                          Expanded(
                            child: Container(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  CalculatorButton(
                                    title: 'Ac',
                                    bgColor: AppColors.lightGray,
                                    iconColor: AppColors.white,
                                    onClick: clearAll,
                                  ),
                                  CalculatorButton(
                                    title: "<-",
                                    bgColor: AppColors.lightGray,
                                    iconColor: AppColors.white,
                                    onClick: onBackSpaceClick,
                                  ),
                                  CalculatorButton(
                                    title: '/',
                                    bgColor: AppColors.blue,
                                    iconColor: AppColors.white,
                                    onClick: onOperatorClick,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  CalculatorButton(
                                    title: '7',
                                    onClick: onDigitClick,
                                  ),
                                  CalculatorButton(
                                    title: '8',
                                    onClick: onDigitClick,
                                  ),
                                  CalculatorButton(
                                    title: '9',
                                    onClick: onDigitClick,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  CalculatorButton(
                                    title: '4',
                                    onClick: onDigitClick,
                                  ),
                                  CalculatorButton(
                                    title: '5',
                                    onClick: onDigitClick,
                                  ),
                                  CalculatorButton(
                                    title: '6',
                                    onClick: onDigitClick,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  CalculatorButton(
                                    title: '1',
                                    onClick: onDigitClick,
                                  ),
                                  CalculatorButton(
                                    title: '2',
                                    onClick: onDigitClick,
                                  ),
                                  CalculatorButton(
                                    title: '3',
                                    onClick: onDigitClick,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  CalculatorButton(
                                    title: '0',
                                    flex: 2,
                                    onClick: onDigitClick,
                                  ),
                                  CalculatorButton(
                                    title: '.',
                                    onClick: onDigitClick,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          CalculatorButton(
                            title: "*",
                            flex: 2,
                            bgColor: AppColors.blue,
                            iconColor: AppColors.white,
                            onClick: onOperatorClick,
                          ),
                          CalculatorButton(
                            title: "-",
                            flex: 2,
                            bgColor: AppColors.blue,
                            iconColor: AppColors.white,
                            onClick: onOperatorClick,
                          ),
                          CalculatorButton(
                            title: "+",
                            flex: 3,
                            bgColor: AppColors.blue,
                            iconColor: AppColors.white,
                            onClick: onOperatorClick,
                          ),
                          CalculatorButton(
                            title: "=",
                            flex: 3,
                            bgColor: AppColors.lightBlue,
                            iconColor: AppColors.white,
                            onClick: onEqual,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
