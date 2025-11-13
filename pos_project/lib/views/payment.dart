import 'package:flutter/material.dart';

class Payment  extends StatefulWidget {
  const Payment({super.key});

  @override
  State<Payment> createState() => _PaymentState();
}
class _PaymentState extends State<Payment> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: const Text("payment"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[

              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: (){
                  Navigator.pushNamed(context, '/receipt');
                },
                child: const Text('complete payment & show Receipt'),

              ),

              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/receipt');
                },
                child: const Text("Complete Payment"),
              )

            ],
          ),
        ),
      ),
      // This trailing comma makes auto-formatting nicer for build methods.
    );;
  }
}



