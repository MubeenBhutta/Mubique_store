import 'package:flutter/material.dart';
import 'package:mbshop/homescreen.dart';

class Productdetail extends StatefulWidget {
  const Productdetail({super.key});

  @override
  State<Productdetail> createState() => _ProductdetailState();
}

class _ProductdetailState extends State<Productdetail> {
  List<String> productimglist = [
    'assets/images/img1.png',
    'assets/images/img1.png',
    'assets/images/img1.png',
    'assets/images/img1.png',
    'assets/images/img1.png',
  ];
  List<String> productsize = ['38', '40', '37', '39', '36', '41'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(left: 15,right: 15),
          child: SingleChildScrollView(
            child: Column(
              
              children: [
                SizedBox(height: 30),
                // top cutom header like a appbar
            
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => Homescreen()),
                          );
                        },
                        icon: Icon(Icons.arrow_back, size: 28),
                      ),
                      // SizedBox(width: 100),
                      Text(
                        'Details',
                        style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                      ),
                      Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          border: BoxBorder.all(width: 1, color: Colors.grey),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.favorite_border_outlined),
                        ),
                      ),
                    ],
                  ),
                ),
                  // main container for image and pagination 
                Padding(
                  padding: const EdgeInsets.only(top: 05, ),
                  child: Container(
                    height: 210,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 255, 255, 255),
                      border: Border.all(
                        width: 1,
                        color: const Color.fromARGB(255, 210, 210, 210),
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: const Color.fromARGB(255, 202, 202, 202),
                          offset: Offset(1, 2),
                          blurRadius: 5,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              child: Container(
                                height: 160,
                                width: 220,
                                decoration: BoxDecoration(
                                  // color: const Color.fromARGB(255, 205, 204, 204),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  child: Image(
                                    image: AssetImage('assets/images/img1.png'),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 115,
                              right: 2,
                              left: 1,
                              child: Container(
                                decoration: BoxDecoration(
                                  // color: const Color.fromARGB(255, 90, 90, 90),
                                ),
                                height: 65,
                                width: 160,
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Opacity(
                                    opacity: 0.3,
                                    child: Image(
                                      image: AssetImage('assets/images/shadow.png'),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 180,
                              left: 50,
                              child: Container(
                                decoration: BoxDecoration(
                                  // color: const Color.fromARGB(255, 146, 145, 145),
                                ),
                                height: 30,
                                width: 120,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: List.generate(5, (index) {
                                    return Container(
                                      margin: EdgeInsets.symmetric(horizontal: 4),
                                      width: 10,
                                      height: 10,
                                      decoration: BoxDecoration(
                                        color: index == 0
                                            ? Colors.orange
                                            : Colors.grey.withOpacity(0.4),
                                        shape: BoxShape.circle,
                                      ),
                                    );
                                  }),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                // horizental product size display that i will change latter when backend start
                Container(
                  height: 115,
                  width: double.infinity,
                  
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: productimglist.length,
                    itemBuilder: (context, index) {
                      return Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 20),
                            child: Container(
                              height: 85,
                              width: 85,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 234, 234, 234),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4),
                                child: Image(
                                  image: AssetImage(productimglist[index]),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
            
                // size and rating container 
                Padding(
                  padding: const EdgeInsets.only(bottom: 10,top: 5),
                  child: Container(
                    height: 35,
                    width: double.infinity,
                    child: Stack(
                      children: [
                        Positioned(
                          left: 2,
                          child: Text(
                            'Size',
                            style: TextStyle(
                              fontSize: 27,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 40,
                          top: 4,
                          child: Icon(Icons.star, color: Colors.orange, size: 25),
                        ),
                        Positioned(
                          right: 0,
                          child: Text(
                            '4.8',
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                  // product size container
                Container(
                  height: 80,
                  width: double.infinity,
                  
                  child: ListView.builder(
                    itemCount: 5,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: 20),
                            child: Container(
                              height: 60,
                              width: 60,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 225, 225, 225),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 13,
                                  horizontal: 13,
                                ),
                                child: Text(
                                  productsize[index],
                                  style: TextStyle(fontSize: 25),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                  
                Padding(
                  padding: const EdgeInsets.only(
                    top: 1,
                  
                    bottom: 10,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Jocker shoes',
                        style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        '130\$',
                        style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                // Description and reviews contianer
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() {});
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20,right: 1),
                        child: Container(
                          decoration: BoxDecoration(
                            color:  Colors.orange,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          height: 46,
                          width: 140,
                          child: Center(
                            child: Text(
                              'Description',
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        setState(() {});
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(left: 40),
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 240, 242, 244),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          height: 48,
                          width: 140,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                              child: Text(
                                'reviews',
                                style: TextStyle(fontSize: 20),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                  // text details container 
                Padding(
                  padding: const EdgeInsets.only(top: 10,bottom: 10),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text:
                              'created for the hardwood but taken to the streets the and breaks in the even better helps to bringing ofthe details comfort itury and test this shoes now.....',
                          style: TextStyle(color: Colors.black, fontSize: 18),
                        ),
                        TextSpan(
                          text: 'Read More',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            
                // buy and cart row 
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1,vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 50,
                        width: 55,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 232, 232, 232),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.shopping_cart_checkout),
                        ),
                      ),
                      Container(
                        height: 50,
                        width: 225,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 11, 25, 50),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: TextButton(onPressed: (){}, child: Text('Buy Now',style: TextStyle(fontSize: 25,color: Colors.orange),))
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      )
    ;
  }
}
