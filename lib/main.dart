import 'package:flutter/material.dart';
import 'package:test_app2/quotes.dart';
import 'package:test_app2/quotes_card.dart';

void main() {
  runApp(MaterialApp(
    home: const Home(),
  ));
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

   List<Quotes> quotes = [
     Quotes(text: 'Hard work always pays off', author: 'AbdulMuhsin'),
     Quotes(text: 'Principle are required in life', author: 'Issa'),
     Quotes(text: 'Training keeps you healthy', author: 'Umar')
   ];




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Quote Of The Day'),
        centerTitle: true,
        backgroundColor: Colors.grey[850],
        foregroundColor: Colors.white,
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 24,
        ),
      ),

      body: Column(
        children: quotes.map((quote) => QuoteCard(
          quote: quote,
          delete: () {
            setState(() {
              quotes.remove(quote);
            });
          }
        )).toList(),
      ),
    );
  }
}




