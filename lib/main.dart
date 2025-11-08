import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async';

IconData full_circle = Icons.circle;
IconData circle = Icons.trip_origin;
int score = 0;
bool gameStop = false;
int pass = 12;
int stepMatch = pass;

late Timer _gameTimer;
int _timeRemaining = 60; // Timer in seconds
bool _timerRunning = false; // To track if the timer is running

int defultgeneresion = 4;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter App!!',
      home: const MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({
    super.key,
  });

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Color> colorPalette = [
    Color.fromARGB(255, 44, 118, 155),
    Color.fromARGB(255, 231, 111, 81),
    Color.fromARGB(255, 233, 197, 106),
    Color.fromARGB(255, 38, 70, 83),
    Color.fromARGB(255, 42, 157, 144),
    Color.fromARGB(255, 244, 163, 97)
  ];

  late List<Color> secretColor = [];
  ScrollController _scrollController = ScrollController();
  late List<Button_state_> list_button;
  late List<GlobalKey<_My_button_state>> keys;

  @override
  void initState() {
    super.initState();

    initButtonInput();
    secret_generation();

    for (int i = 0; i < secretColor.length; i++) {
      if (difficulty == "hard") {
        for (int j = 0; j < 2; j++) {}
      } else {
        resultIcon.add(icon_generator(
            icon: Icons.help_outline,
            color: Color.fromARGB(255, 137, 137, 137)));
      }
    }
  }

  void initButtonInput() {
    keys =
        List.generate(defultgeneresion, (_) => GlobalKey<_My_button_state>());
    list_button = keys
        .map((key) => Button_state_(
              key: key,
            ))
        .toList();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void secret_generation() {
    for (int i = 0; i < defultgeneresion; i++) {
      var rand = Random().nextInt(colorPalette.length);
      debugColor(rand);
      secretColor.add(colorPalette[rand]);
    }
  }

  void debugColor(int i) {
    switch (i) {
      case 0:
        print("Blue");
        break;
      case 1:
        print("Red");
        break;
      case 2:
        print("Yellow");
        break;
      case 3:
        print("Purple");
        break;
      case 4:
        print("Green");
        break;
      case 5:
        print("Orange");
        break;
    }
  }

  void _scrollToEnd() {
    _scrollController.animateTo(_scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300), curve: Curves.easeOut);
  }

  List<Widget> resultIcon = [];

  void showResult() {
    setState(() {
      for (int i = 0; i < resultIcon.length; i++) {
        resultIcon[i] =
            icon_generator(icon: full_circle, color: secretColor[i]);
      }
    });
  }

  Widget generateResulIcon() {
    return row_generetor(children: resultIcon);
  }

  Widget icon_generator(
      {required IconData icon, required Color color, double size = 50}) {
    return Icon(
      icon,
      color: color,
      size: size,
    );
  }

  Widget textButton_generator(
      {required Icon icon,
      required Color backgroundColor,
      required Color textColor,
      required VoidCallback callback,
      required String text}) {
    return TextButton.icon(
      style: TextButton.styleFrom(
        foregroundColor: textColor,
        backgroundColor: backgroundColor,
      ),
      onPressed: callback,
      icon: icon,
      label: Text(text),
    );
  }

  Widget textButton_generator_t({
    required Color borderColor,
    required Color textColor,
    required String text,
    required VoidCallback callback,
  }) {
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: textColor,
        side: BorderSide(color: borderColor, width: 2),
        backgroundColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      ),
      onPressed: callback,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget button_generator(
      {required IconData icon,
      required Color color,
      required VoidCallback callback,
      double size = 50,
      bool isBloced = false}) {
    return IconButton(
      icon: Icon(icon),
      color: color,
      iconSize: size,
      onPressed: isBloced ? null : callback,
    );
  }

  Widget column_generetor({required List<Widget> children}) {
    return Column(
      children: children,
    );
  }

  Widget row_generetor({required List<Widget> children}) {
    return Row(
      children: children,
    );
  }

  Widget container_generator({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }

  List<IconData> help_icon(List<Color> color1, List<Color> color2) {
    List<IconData> temp = [];
    for (int i = 0; i < color1.length; i++) {
      if (color1[i] == color2[i]) {
        temp.add(full_circle);
      }
    }
    int size = color1.length - temp.length;
    for (int i = 0; i < size; i++) {
      temp.add(circle);
    }

    return temp;
  }

  List<Color> help_icon_color(List<Color> color1, List<Color> color2) {
    List<Color> temp = List.filled(color1.length, Colors.transparent);
    List<Color> temp_map = List.filled(color1.length, Colors.transparent);
    List<Color> temp_secret = List.from(color2);
    int tempi = 0;
    for (int i = 0; i < color1.length; i++) {
      if (color1[i] == color2[i]) {
        temp_secret[i] = Colors.transparent;
        temp[tempi] = Color.fromARGB(255, 244, 181, 23);
        temp_map[i] = Color.fromARGB(255, 244, 181, 23);
        tempi++;
      }
    }

    for (int i = 0; i < color1.length; i++) {
      if (temp_map[i] != Color.fromARGB(255, 244, 181, 23)) {
        int index = temp_secret.indexOf(color1[i]);
        if (index != -1) {
          temp[tempi] = Color.fromARGB(254, 19, 21, 25);
          temp_secret[index] = Colors.transparent;
          tempi++;
        }
      }
    }

    return temp;
  }

  Widget buildRow(RowData data) {
    Widget indicator = icon_generator(
        icon: data.indicatorIcon, color: data.indicatorColor, size: 40);

    List<Widget> list_button = data.buttonColors
        .map((c) => icon_generator(icon: full_circle, color: c))
        .toList();

    int tempi = 0;
    List<Widget> list_row_icon = [];
    for (int j = 0; j < 2; j++) {
      List<Widget> list_row = [];
      for (int h = 0; h < 2; h++) {
        list_row.add(icon_generator(
            icon: data.helpButtonIcons[tempi],
            color: data.helpButtonColors[tempi],
            size: 25));
        tempi++;
      }
      list_row_icon.add(row_generetor(children: list_row));
    }
    Widget icon_colum = column_generetor(children: list_row_icon);

    List<Widget> row = [];
    row.add(indicator);
    row.add(SizedBox(
      width: 20,
    ));
    row.addAll(list_button);
    row.add(SizedBox(
      width: 20,
    ));
    row.add(icon_colum);

    return row_generetor(children: row);
  }

  List<RowData> all_rows = [];

  bool updateWidget = false;

  Widget field_generation() {
    if (!updateWidget) {
      return row_generetor(children: [
        Text(
          "Start the game",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(254, 19, 21, 25),
          ),
        )
      ]);
    } else {
      return column_generetor(
        children: all_rows.map((data) {
          return Column(
            children: [
              buildRow(data),
              SizedBox(height: 20),
            ],
          );
        }).toList(),
      );
    }
  }

  Widget button() {
    Widget temp = row_generetor(children: list_button);
    return temp;
  }

/*crea un messaggio di avviso e indica se è stata ottenuta una vittoria o una sconfitta, mostra anche i punti segnati */
  void _showResultSnackbar(String message, Color color, IconData icon) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                message,
                style: const TextStyle(color: Colors.white, fontSize: 18),
                textAlign: TextAlign.center,
              ),
              SizedBox(width: 10),
              Icon(
                icon,
                size: 30,
                color: Colors.white,
              )
            ],
          ),
          backgroundColor: color,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

/*innesca un evento di controllo per riavviare il gioco quando raggiunge la fine */
  bool nextButton = false;
  Widget buttonCheckRestart() {
    if (nextButton) {
      return textButton_generator_t(
        borderColor: Color.fromARGB(255, 254, 250, 224),
        textColor: Color.fromARGB(255, 254, 250, 224),
        text: "restart",
        callback: () => restartMatch(),
      );
    } else {
      return textButton_generator_t(
          borderColor: Color.fromARGB(255, 254, 250, 224),
          textColor: Color.fromARGB(255, 254, 250, 224),
          text: "check",
          callback: () => checkResults());
    }
  }

  void restartMatch() {
    setState(() {
      stopTimer();
      keys.clear;
      initButtonInput();
      // Clearing the list of attempts
      all_rows.clear();

      // Generate a new secret code
      secretColor.clear();
      secret_generation();

      // Reset values ​​for victory/defeat
      gameStop = false;
      nextButton = false;
      step = 1;
      stepMatch = pass;
      updateWidget = false;
      // update the game interface, resetting all colors to their original values
      for (var key in keys) {
        key.currentState?.setState(() {
          key.currentState!._color = Colors.grey;
          key.currentState!.icon = circle;
          key.currentState!.i = 1;
        });
      }

      if (difficulty == "hard") {
        startTimer();
      }

      // Updating the result
      resultIcon.clear();
      for (int i = 0; i < secretColor.length; i++) {
        resultIcon.add(icon_generator(
            icon: Icons.help_outline,
            color: Color.fromARGB(255, 137, 137, 137)));
      }
    });

    print("Game has been restarted.");
  }

  void startTimer() {
    _timeRemaining = 60; // Reset timer to 60 seconds
    _timerRunning = true; // Set the timer as running
    _gameTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_timeRemaining == 0) {
        _gameTimer.cancel(); // Stop the timer when it reaches 0
        _showResultSnackbar("Time's up! You lose", Colors.red, Icons.timer_off);
        stopGame(); // Stop the game when time runs out
      } else {
        setState(() {
          _timeRemaining--; // Decrease the time by 1 every second
        });
      }
    });
  }

  void stopTimer() {
    if (_timerRunning) {
      _gameTimer.cancel(); // Stop the timer
      _timerRunning = false;
    }
  }

  void stopGame() {
    setState(() {
      gameStop = true; // Stop the game
      nextButton = true; // Enable the "next" button
    });
    stopTimer(); // Stop the timer if the game ends
  }

  Widget buildTimerDisplay() {
    if (difficulty == "hard") {
      return Text(
        'Time Remaining: $_timeRemaining s',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(254, 19, 21, 25),
        ),
      );
    } else {
      return Row();
    }
  }

/*controlla l'intero stato del gioco, gestisce gli eventi di modifica e la convalida del gioco.*/
  int step = 1;
  void checkResults() {
    setState(() {
      List<Color> colors =
          keys.map((key) => key.currentState!.currentColor).toList();

      //print(colors.map((color) => color.toString()).toList());
      //print(secretColor.map((color) => color.toString()).toList());
      //print(listEquals(colors , secretColor));

      //print(step);
      if (!gameStop) {
        if (listEquals(colors, secretColor)) {
          stopTimer();
          gameStop = true;
          nextButton = true;
          score = (pass - all_rows.length) + score;
          print(score);
          print("win");
          showResult();
          alertResult(context , Color.fromARGB(255, 42, 157, 144)  , Icons.check_circle);
          //_showResultSnackbar("win Score: $score", Colors.green, Icons.check);
        } else if (step == pass) {
          nextButton = true;
          gameStop = true;
          showResult();
          alertResult(context , Color.fromARGB(255, 231, 111, 81)  , Icons.cancel);
          //_showResultSnackbar("you are lose Score: $score", Colors.red, Icons.warning);
        }

        if (all_rows.isNotEmpty) {
          all_rows.last.indicatorColor = Color.fromARGB(254, 19, 21, 25);
          all_rows.last.indicatorIcon = Icons.arrow_downward;
        }

        bool isGrey = colors.any((c) => c == Colors.grey);
        if (!isGrey) {
          updateWidget = true;
          stepMatch--;
          step++;
          all_rows.add(RowData(
              indicatorColor: Color.fromARGB(254, 19, 21, 25),
              indicatorIcon: Icons.arrow_forward,
              buttonColors: colors,
              helpButtonColors: help_icon_color(colors, secretColor),
              helpButtonIcons: help_icon(colors, secretColor)));
          //color1 = keys[0].currentState!.currentColor;
        } else {
          _showResultSnackbar(
              "the row is not completely filled", Colors.red, Icons.warning);
        }
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollToEnd();
        });
      }
    });
  }

  String difficulty = "easy";
  Color difficultyColor = Colors.green;
  IconData difficultyIcon = Icons.mood;
  int difficultystep = 1;

/* cambia la difficoltà del gioco, da facile a difficile*/
  void changeDifficulty() {
    difficultystep++;
    setState(() {
      if ((difficultystep % 3) == 0) {
        difficultystep = 1;
      }
      switch (difficultystep) {
        case 1:
          difficulty = "easy";
          difficultyColor = Colors.green;
          difficultyIcon = Icons.mood;
          pass = 12;
          break;
        case 2:
          difficulty = "hard";
          difficultyColor = Colors.red;
          difficultyIcon = Icons.sentiment_very_dissatisfied;
          pass = 6;
          break;
      }
    });
  }

  void alertResult(BuildContext context , Color color,IconData iconData) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              backgroundColor: Color.fromARGB(254, 19, 21, 25),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
  
                children: [
                  Icon(Icons.home,
                      color: Color.fromARGB(255, 254, 250, 224), size: 40),
                  SizedBox(width: 10),
                ],
              ),
              content: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    iconData,
                    color:  color,
                    size: 100,
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

/*
crea una finestra di dialogo del menu che consente di ricaricare il gioco, cambiare la difficoltà o tornare indietro
*/
  void menu(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              backgroundColor: Color.fromARGB(254, 19, 21, 25),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
                children: [
                  Icon(Icons.home,
                      color: Color.fromARGB(255, 254, 250, 224), size: 40),
                  SizedBox(width: 10),
                ],
              ),
              content: Row(
                children: [
                  Text(
                    "change difficulty",
                    style: TextStyle(
                      color: Color.fromARGB(255, 254, 250, 224),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 10),
                  textButton_generator(
                    icon: Icon(
                      difficultyIcon,
                      color: Color.fromARGB(255, 254, 250, 224),
                      size: 35,
                    ),
                    backgroundColor: difficultyColor,
                    textColor: Color.fromARGB(255, 254, 250, 224),
                    text: difficulty,
                    callback: () {
                      changeDifficulty();
                      setStateDialog(() {});
                    },
                  ),
                ],
              ),
              actions: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        "return",
                        style: TextStyle(
                          color: Color.fromARGB(255, 254, 250, 224),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        restartMatch();
                        print('restart game');
                      },
                      child: Text(
                        "restart",
                        style: TextStyle(
                          color: Color.fromARGB(255, 254, 250, 224),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        restartMatch();
                        print('new game');
                      },
                      child: Text(
                        "new game",
                        style: TextStyle(
                          color: Color.fromARGB(255, 254, 250, 224),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 254, 250, 224),
      body: Center(
        child: Stack(
          children: [
            Column(
              children: [
                Column(
                  children: [
                    buildTimerDisplay(),
                    Container(
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 254, 250, 224),
                        shape: BoxShape.rectangle,
                        border: Border(
                          bottom: BorderSide(
                            color: Color.fromARGB(254, 19, 21, 25),
                            width: 2,
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            button_generator(
                                icon: Icons.menu,
                                size: 50,
                                color: Color.fromARGB(254, 19, 21, 25),
                                callback: () => menu(context)),
                            generateResulIcon(),
                            Text(
                              'Sc $score',
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(254, 19, 21, 25),
                              ),
                            ),

                            //timer (next icon)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      margin: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Color.fromARGB(254, 19, 21, 25),
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [field_generation()],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              left: 14,
              bottom: -10,
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 254, 250, 224),
                  shape: BoxShape.rectangle,
                  border: Border.all(
                    color: Color.fromARGB(254, 19, 21, 25),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Text(
                  'X $stepMatch',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(254, 19, 21, 25),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color.fromARGB(254, 19, 21, 25),
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              button(),
              SizedBox(
                width: 20,
              ),
              buttonCheckRestart()
            ],
          )),
    );
  }
}

//generazione un icone
class Button_state_ extends StatefulWidget {
  Button_state_({super.key});
  Color? color;

  @override
  State<StatefulWidget> createState() => _My_button_state();
}

class _My_button_state extends State<Button_state_> {
  final List<Color> choiceColor = [
    Color.fromARGB(255, 44, 118, 155),
    Color.fromARGB(255, 231, 111, 81),
    Color.fromARGB(255, 233, 197, 106),
    Color.fromARGB(255, 38, 70, 83),
    Color.fromARGB(255, 42, 157, 144),
    Color.fromARGB(255, 244, 163, 97)
  ];

  Color _color = Colors.grey;
  IconData icon = Icons.trip_origin;
  double size = 55;
  int i = 1;

  void nextState() {
    setState(() {
      _color = choiceColor[i - 1];
      icon = Icons.circle;
      if (i % choiceColor.length == 0) {
        i = 1;
      } else {
        i++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => nextState(),
      child: Container(
        child: Icon(icon, size: size, color: _color),
      ),
    );
  }

  Color get currentColor => _color;
}

class RowData {
  late Color indicatorColor;
  late List<Color> buttonColors;
  late List<Color> helpButtonColors;
  late List<IconData> helpButtonIcons;
  late IconData indicatorIcon;

  RowData(
      {required this.indicatorColor,
      required this.indicatorIcon,
      required this.buttonColors,
      required this.helpButtonColors,
      required this.helpButtonIcons});
}
