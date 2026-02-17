import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stateful Widget',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;
  int stepValue = 1;
  List<int> history = [];
  TextEditingController inputController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Color boxColor = Colors.blue;
    if (_counter == 0) {
      boxColor = Colors.red;
    }
    if (_counter > 50) {
      boxColor = Colors.green;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stateful Widget'),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Center(
              child: Container(
                color: boxColor,
                padding: EdgeInsets.all(20),
                child: Text(
                  '$_counter',
                  style: TextStyle(fontSize: 50.0, color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 20),
            Slider(
              min: 0,
              max: 100,
              value: _counter.toDouble(),
              onChanged: (double value) {
                setState(() {
                  history.add(_counter);
                  _counter = value.toInt();
                  
                  if (_counter == 50) {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text("Congrats!"),
                          content: Text("You reached 50!"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text("OK"),
                            ),
                          ],
                        );
                      },
                    );
                  }
                  
                  if (_counter == 100) {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text("Amazing!"),
                          content: Text("You hit 100!"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text("OK"),
                            ),
                          ],
                        );
                      },
                    );
                  }
                });
              },
              activeColor: Colors.blue,
              inactiveColor: Colors.red,
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (_counter + stepValue <= 100) {
                        history.add(_counter);
                        _counter = _counter + stepValue;
                        
                        if (_counter == 50) {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: Text("Congrats!"),
                                content: Text("You reached 50!"),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    child: Text("OK"),
                                  ),
                                ],
                              );
                            },
                          );
                        }
                        
                        if (_counter == 100) {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: Text("Amazing!"),
                                content: Text("You hit 100!"),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    child: Text("OK"),
                                  ),
                                ],
                              );
                            },
                          );
                        }
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Maximum limit reached!")),
                        );
                      }
                    });
                  },
                  child: Text("+$stepValue"),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (_counter - stepValue >= 0) {
                        history.add(_counter);
                        _counter = _counter - stepValue;
                      } else {
                        history.add(_counter);
                        _counter = 0;
                      }
                    });
                  },
                  child: Text("-$stepValue"),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      history.add(_counter);
                      _counter = 0;
                    });
                  },
                  child: Text("Reset"),
                ),
              ],
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (history.length > 0) {
                    _counter = history[history.length - 1];
                    history.removeAt(history.length - 1);
                  }
                });
              },
              child: Text("Undo"),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.all(20),
              child: TextField(
                controller: inputController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Custom Step",
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (value) {
                  setState(() {
                    try {
                      int newStep = int.parse(value);
                      if (newStep > 0) {
                        stepValue = newStep;
                      }
                    } catch (e) {
                      // do nothing if invalid
                    }
                  });
                },
              ),
            ),
            SizedBox(height: 10),
            Text(
              "History:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Container(
              height: 150,
              child: history.length == 0
                  ? Center(child: Text("No history yet"))
                  : ListView.builder(
                      itemCount: history.length,
                      itemBuilder: (context, i) {
                        return ListTile(
                          title: Text("${history[i]}"),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}