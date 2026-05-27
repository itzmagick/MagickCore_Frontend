import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:magickcore/navigations/feedPages.dart';
import 'package:magickcore/widgets/litles.dart';

class FeedPage extends StatefulWidget {
  const FeedPage({super.key, required this.title});

  final String title; // Reçoit le titre depuis MyApp

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  int _selectedIndex = 0;

  //Cette ligne permet de créer un tableau (une liste) pour stocker tes
  //différents écrans. Décortiquons chaque mot de cette ligne :
  //final List<Widget> _pages =

  //List : Le type de structure
  //En informatique, une List (ou un Array dans d'autres langages) est une
  //boîte compartimentée qui permet de stocker plusieurs éléments dans un ordre
  //précis (0, 1, 2, 3...). Au lieu de créer 4 variables différentes
  //(page1, page2, page3...), on met tout dans une seule liste.

  //<Widget> : Le type de contenu (Les chevrons)
  //En Dart, on utilise les chevrons < > pour préciser ce qu'il y a
  //le droit de mettre dans la liste. C'est le "tri sélectif" de ton code.
  //En écrivant <Widget>, tu imposes que cette liste ne contienne que des
  //composants graphiques (des Widgets) de Flutter.
  //Si tu essayais d'y glisser un texte brut ou un nombre (comme 42),
  //Flutter refuserait de compiler en disant : "Hé, tu m'as
  //promis qu'il n'y aurait que des Widgets ici !"

  final List<Widget> _pages = [
    const FeedPageItem(),
    const Center(child: Text('Publier')),
    const Center(child: Text('Recherche')),
    const Center(child: Text('Profil')),
  ];

  @override
  Widget build(BuildContext context) {
    // Scaffold est le squelette de ta page
    return Scaffold(
      appBar: AppBar(
        title: const MainLitleApp(),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => (),
            icon: const FaIcon(FontAwesomeIcons.plus, size: 21),
          ),
        ],
      ),

      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.grey.shade200, width: 0.3),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex, //Allumer l'icone selectionné
          onTap: (index) {
            setState(() => _selectedIndex = index);
          },
          type: BottomNavigationBarType.fixed, //garder les items fixe
          showSelectedLabels: false, //cacher les labels des items
          showUnselectedLabels: false, //cacher les labels des items
          selectedItemColor: Theme.of(
            context,
          ).colorScheme.primary, //icon selectionner devient plus noir
          unselectedItemColor:
              Colors.black87, //icon non select reste noir leger
          elevation: 0, //enleve l ombre 3D sur la barre
          iconSize: 22, //taille des icons
          //ici quand on clique flutter regarde l'index de l item cliqué
          //et mais la valeur dans index et transmet dans la fonction
          //onTap pour que index passe la valeur a _selectedIndex puis en haut
          //dans le body _pages utiliser la valeur de _selectedIndex pour
          //piocher la valeur qui correspond selons l'ordre des pages dans sa
          //liste
          items: [
            BottomNavigationBarItem(
              icon: const FaIcon(FontAwesomeIcons.house),
              label: 'Home',
              activeIcon: Container(
                child: const FaIcon(FontAwesomeIcons.house),
              ),
            ),

            BottomNavigationBarItem(
              icon: const FaIcon(FontAwesomeIcons.squarePlus),
              label: 'Add',
              activeIcon: Container(
                child: const FaIcon(FontAwesomeIcons.squarePlus),
              ),
            ),

            BottomNavigationBarItem(
              icon: const FaIcon(FontAwesomeIcons.magnifyingGlass),
              label: 'Search',
              activeIcon: Container(
                child: const FaIcon(FontAwesomeIcons.magnifyingGlass),
              ),
            ),

            BottomNavigationBarItem(
              icon: const FaIcon(FontAwesomeIcons.circleUser),
              // activeIcon: FaIcon(FontAwesomeIcons.solidCircleUser),
              label: 'Profil',
              activeIcon: Container(
                child: const FaIcon(FontAwesomeIcons.circleUser),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
