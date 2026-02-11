import 'package:api_tasks/http_helper.dart';
import 'package:flutter/material.dart';

class RecipeScreen extends StatefulWidget {
  const RecipeScreen({super.key});

  @override
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  String recipeIngredients = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        backgroundColor: Colors.green[200],
        centerTitle: true,
        title: Text(
          'Recipe',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.green[700],
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Card(
                  color: Colors.green[200],
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      recipeIngredients,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[700],
                      ),
                    ),
                  ),
                ),

                SizedBox(
                  height: 60,
                ),

                ElevatedButton(
                  onPressed: () async {
                    String ingredients = await HttpHelper.fetchData();
                    setState(() {
                      recipeIngredients = ingredients;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[100],
                      animationDuration: Duration(seconds: 5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      )
                  ),
                  child: Text(
                    'Fetch Recipe Ingredients',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[700],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
