import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> categorie = [
    "a",
    "a",
    "a",
    "a",
    "a",
    "a",
  ];

  List<dynamic> selectCategories = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Home Page',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
              onPressed: () {
                DatabaseProvider().logOut(context);
              },
              icon: const Icon(Icons.exit_to_app))
        ],
        backgroundColor: const Color(0xffB1568A),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: TextField(
              onChanged: (data) {},
              onSubmitted: (data) async {
                Navigator.pop(context);
              },
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                label: const Text('search'),
                suffixIcon: GestureDetector(
                    onTap: () async {
                      Navigator.pop(context);
                    },
                    child: const Icon(Icons.search)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                hintText: 'Enter a (medicine/catogary)',
              ),
            ),
          ),
          Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(
              left: 20,
            ),
            child: const Text(
              'categories',
              style: TextStyle(
                  color: Color.fromARGB(255, 0, 0, 0),
                  fontSize: 24,
                  fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categorie
                  .map(
                    (category) => FilterChip(
                      selected: selectCategories.contains(Category),
                      label: Text(category),
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            selectCategories.add(category);
                          } else {
                            selectCategories.remove(category);
                          }
                        });
                      },
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(
              left: 20,
            ),
            child: const Text(
              'List of medicines',
              style: TextStyle(
                  color: Color.fromARGB(255, 0, 0, 0),
                  fontSize: 24,
                  fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Expanded(
            child: ListView.builder(
                itemCount: 10,
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 8.0,
                    margin: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration:
                          const BoxDecoration(color: Colors.indigoAccent),
                      child: const ListTile(
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          title: Text(
                            'name',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            'name',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          )),
                    ),
                  );
                }),
          ),

          //  ListView(children: [
          //    Container(
          //     height: 100,
          //     width: 250,h,
          //     decoration: BoxDecoration(
          //         color: Color(0xffFEE4D6), borderRadius: BorderRadius.circular(20)),
          //   ),
          //  ],)
        ],
      ),
    );
  }
}
