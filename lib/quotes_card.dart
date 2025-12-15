import 'package:flutter/material.dart';
import 'package:test_app2/quotes.dart';


class QuoteCard extends StatelessWidget {
  const QuoteCard({
    super.key,
    required this.quote,
    required this.delete,
  });

  final Quotes quote;
  final Function delete;

  @override
  Widget build(BuildContext context) {
    return Card(
        color: Colors.cyan[800],
        margin: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 16.0),
        child: Padding(
          padding:EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(quote.text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: Colors.grey[800],
                ),
              ),

              SizedBox(height: 6,),

              Text(quote.author,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: Colors.grey[800],
                ),
              ),

              SizedBox(height: 8.0,),

              TextButton.icon(
                  onPressed: () {
                    delete();
                    },
                  label: Text('Delete Quote',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                  ),
                ),
                  icon: Icon(
                    Icons.delete,
                    color: Colors.white,
                    size: 30,
                  ),
              )
            ],
          ),
        )


    );
  }
}