import 'package:flutter/material.dart';

void main() {
  runApp(RecipeApp());
}

class Recipe {
  String name;
  String ingredients;
  String directions;

  Recipe({
    required this.name,
    required this.ingredients,
    required this.directions,
  });
}

class RecipeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe App',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: RecipeListScreen(),
    );
  }
}

class RecipeListScreen extends StatefulWidget {
  @override
  _RecipeListScreenState createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {
  List<Recipe> recipes = [];

  void addOrEditRecipe({Recipe? recipe, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecipeFormScreen(recipe: recipe),
      ),
    );

    if (result != null && result is Recipe) {
      setState(() {
        if (index == null) {
          recipes.add(result);
        } else {
          recipes[index] = result;
        }
      });
    }
  }

  void viewRecipe(Recipe recipe, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecipeDetailScreen(
          recipe: recipe,
          onEdit: () => addOrEditRecipe(recipe: recipe, index: index),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Recipes")),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(recipes[index].name),
            onTap: () => viewRecipe(recipes[index], index),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => addOrEditRecipe(),
        child: Icon(Icons.add),
      ),
    );
  }
}

class RecipeFormScreen extends StatefulWidget {
  final Recipe? recipe;

  RecipeFormScreen({this.recipe});

  @override
  _RecipeFormScreenState createState() => _RecipeFormScreenState();
}

class _RecipeFormScreenState extends State<RecipeFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController ingredientsController;
  late TextEditingController directionsController;

  @override
  void initState() {
    super.initState();
    nameController =
        TextEditingController(text: widget.recipe?.name ?? "");
    ingredientsController =
        TextEditingController(text: widget.recipe?.ingredients ?? "");
    directionsController =
        TextEditingController(text: widget.recipe?.directions ?? "");
  }

  void saveRecipe() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(
        context,
        Recipe(
          name: nameController.text,
          ingredients: ingredientsController.text,
          directions: directionsController.text,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.recipe == null ? "Add Recipe" : "Edit Recipe"),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(labelText: "Recipe Name"),
                validator: (value) =>
                    value!.isEmpty ? "Enter name" : null,
              ),
              TextFormField(
                controller: ingredientsController,
                decoration: InputDecoration(labelText: "Ingredients"),
                maxLines: 3,
              ),
              TextFormField(
                controller: directionsController,
                decoration: InputDecoration(labelText: "Directions"),
                maxLines: 3,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveRecipe,
                child: Text("Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback onEdit;

  RecipeDetailScreen({required this.recipe, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.name),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: onEdit,
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [
            Text("Ingredients", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(recipe.ingredients),
            SizedBox(height: 20),
            Text("Directions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(recipe.directions),
          ],
        ),
      ),
    );
  }
}