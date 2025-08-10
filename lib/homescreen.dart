import 'package:mbshop/cartscreen.dart';
import 'package:mbshop/checkoutscreen.dart';
import 'package:mbshop/productdetail.dart';
import 'package:mbshop/profilescreen.dart';

import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}



class _HomescreenState extends State<Homescreen> {
  Color kNavy = Color(0xFF13334C);
  Color kBlue = Color(0xFF005792);
  Color kCream = Color(0xFFF6F6E9);
  Color kOrange = Color(0xFFFD5F00);
  final PageController bannercontroller =
      PageController(); //not in used will cover latter

  List<String> imglist = [
    'assets/images/img1.png',
    'assets/images/img2.png',
    'assets/images/img3.png',
    'assets/images/img4.png',
    'assets/images/img5.png',
  ];
  List<Map<String, String>> products = [
    {'name': 'Sneakers', 'price': '\$49.99', 'image': 'assets/images/img3.png'},
    {'name': 'Joggers', 'price': '\$59.99', 'image': 'assets/images/img1.png'},
    {'name': 'Boots', 'price': '\$69.99', 'image': 'assets/images/img2.png'},
    {'name': 'Slippers', 'price': '\$29.99', 'image': 'assets/images/img4.png'},
    {'name': 'shadow', 'image': 'assets/images/shadow.png'},
  ];
final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: scaffoldKey,
        // here is my custom drawer
        drawer: Drawer(
          child: Column(
            children: [
              SingleChildScrollView(
                child: Transform.translate(
                  offset: Offset(0, 0),
                  child: Container(
                    height: 233,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.blueGrey,
                          const Color.fromARGB(255, 59, 75, 101),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    width: double.infinity,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 35),
                          child: CircleAvatar(
                            radius: 48,
                            backgroundColor:  Colors.orange,
                            child: CircleAvatar(
                              radius: 43,
                              // backgroundColor: Colors.blue.shade900,
                              backgroundImage: AssetImage(
                                'assets/images/im.jpg',
                              ),
                              // child: Image(image: AssetImage('assets/images/im.jpg')),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(7.0),
                          child: Text(
                            'Mubeen Bhutta',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                   BoxShadow(
                                offset: Offset(1, 2),
                                spreadRadius: 2,
                                blurRadius: 2,
                                color: const Color.fromARGB(255, 0, 0, 0)
                              )
                              ]
                            ),
                          ),
                        ),
                        Text(
                          'mubeenbhutta@gmail.com',
                          style: TextStyle(color: Colors.white60, fontSize: 16),
                        ),
                        SizedBox(height: 1),
                        Expanded(
                          child: Text(
                            'flutter developer',
                            style: TextStyle(fontSize: 19, color: const Color.fromARGB(255, 198, 185, 185),shadows: [
                              BoxShadow(
                                offset: Offset(1, 2),
                                spreadRadius: 2,
                                blurRadius: 2,
                                color: const Color.fromARGB(255, 0, 0, 0)
                              )
                            ]),
                          ),
                        ),
                        SizedBox(height: 5),
                        Divider(height: 3, color: Colors.black54),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 4),
              TextFormField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 1,
                    horizontal: 10,
                  ),
                  border: OutlineInputBorder(),
                  hint: Text(
                    '      Search here',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  suffixIcon: Icon(Icons.search, size: 22),
                ),
              ),
              SizedBox(height: 25),
           ListTile(
                onTap: () {
                   Navigator.pop(context);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => Homescreen()),
                  );
                },
                title: Text(
                  'Home',
                  style: TextStyle(fontWeight: FontWeight.bold,),
                ),
                leading: Icon(Icons.home),
              ),
              ListTile(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => Cartscreen()),
                  );
                },
                title: Text(
                  'Cart',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                leading: Icon(Icons.work),
              ),
              ListTile(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => Productdetail()),
                  );
                },
                title: Text(
                  'Details',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                leading: Icon(Icons.info),
              ),
            ListTile(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => Profilescreen()),
                  );
                },
                title: Text(
                  'Profile',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                leading: Icon(Icons.person),
              ),
              ListTile(
                  onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => CheckoutScreen()),
                  );
                },
                title: Text(
                  'Checkout',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                leading: Icon(Icons.shopping_cart),
              ),
              SizedBox(height: 35),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Divider(
                  height: 3,
                  color: const Color.fromARGB(255, 165, 176, 181),
                ),
              ),
              SizedBox(height: 70),
              ListTile(leading: Icon(Icons.logout), title: Text('logout')),
              Text(
                'copywrite 2025 all right reserves',
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 60, left: 20, right: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {
                        scaffoldKey.currentState?.openDrawer();
                      },
                      icon: Icon(Icons.menu),
                    ),
                    Text(
                      'Explore Mubique ',
                      style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.search_outlined),
                    ),
                  ],
                ),
              ),
              // banner design
              Padding(
                padding: const EdgeInsets.all(10),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 150,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 4,
                            color: const Color.fromARGB(255, 116, 116, 116),
                            offset: Offset(2, 3),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(20),
                        color: kNavy,
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Container(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: 20,
                                      left: 15,
                                    ),
                                    child: Text(
                                      'Flat 50% discount on\nyour first order.',
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: kCream,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      left: 15,
                                      top: 10,
                                    ),
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      child: Text(
                                        'Buy Now',
                                        style: TextStyle(
                                          color: kCream,
                                          fontSize: 17,
                                        ),
                                      ),
                                      style: ButtonStyle(
                                        backgroundColor: WidgetStatePropertyAll(
                                          kOrange,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: -15,
                      left: 185,
                      child: Container(
                        width: 170,
                        height: 175,
          
                        child: Image(
                          fit: BoxFit.cover,
                          image: AssetImage('assets/images/bannerimages.png'),
                        ),
                      ),
                    ),
                  ],
                ), //
              ),
              // banner box end here
              SizedBox(height: 15),
              // slider dot code static replace in future
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: index == 0 ? kOrange : Colors.grey.withOpacity(0.4),
                      shape: BoxShape.circle,
                    ),
                  );
                }),
              ),
          
              // categories container that show title and selected images
              Padding(
                padding: const EdgeInsets.only(top: 15, left: 10, right: 10),
                child: Container(
                  // decoration: BoxDecoration(color: kBlue),
                  // height: 105,
                  width: double.infinity,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Categories',
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              'View all',
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 17,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 50,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: imglist.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                    ),
                                    child: Container(
                                      // decoration: BoxDecoration(color: kNavy),
                                      width: 75,
                                      // decoration: BoxDecoration(color: kOrange),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(10),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Image(
                                            image: AssetImage(imglist[index]),
                                            fit: BoxFit.fill,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          
              //  images grid display name price images and rating all in a fadedbox
              Container(
                height: 480,
                child: GridView.builder(
                  itemCount: products.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.85,
                    mainAxisSpacing: 15,
                  ),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(
                        top: 0,
                        left: 10,
                        right: 10,
                        bottom: 10,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 244, 244, 244),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: const Color.fromARGB(255, 158, 158, 158),
                              offset: Offset(1, 2),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 20,
                                left: 10,
                                right: 10,
                              ),
                              child: Container(
                                // decoration: BoxDecoration(color: kBlue),
                                height: 90,
                                width: double.infinity,
                                child: Image(
                                  image: AssetImage(products[index]['image']!),
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 8,
                              left: 130,
                              child: Icon(Icons.favorite_border, size: 28),
                            ),
                            Positioned(
                              top: 120,
                              left: 10,
                              child: Container(
                                child: Text(
                                  products[index]['name']!,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 150,
                              left: 10,
                              child: Container(
                                child: Text(
                                  products[index]['price'].toString(),
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: const Color.fromARGB(221, 37, 37, 37),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 170,
                              left: 115,
                              child: Container(
                                child: Row(
                                  children: [
                                    Icon(Icons.star, color: Colors.yellow),
                                    Text('4.8'),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      )
    ;
  }
}
