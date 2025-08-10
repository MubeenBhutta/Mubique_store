import 'package:flutter/material.dart';
import 'package:mbshop/homescreen.dart';

class Cartscreen extends StatefulWidget {
  const Cartscreen({super.key});

  @override
  State<Cartscreen> createState() => _CartscreenState();
}

class _CartscreenState extends State<Cartscreen> {
  final productcount=1;
  List<Map<String, dynamic>> productlist = [
    {
      'name': 'snakkers',
      'price': '239\$',
      'image': 'assets/images/img1.png',
      'quantity': 1,
      'size': 'Size : 38',
    },

    {
      'name': 'joggers',
      'price': '209\$',
      'image': 'assets/images/img2.png',
      'quantity': 1,
      'size': 'Size : 37',
    },

    {
      'name': 'boots',
      'price': '209\$',
      'image': 'assets/images/img3.png',
      'quantity': 1,
      'size': 'Size : 39',
    },

    {
      'name': 'sliper',
      'price': '290\$',
      'image': 'assets/images/img4.png',
      'quantity': 1,
      'size': 'Size : 40',
    },
      {
      'name': 'joggers',
      'price': '209\$',
      'image': 'assets/images/img2.png',
      'quantity': 1,
      'size': 'Size : 37',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            SizedBox(height: 40),
          
            // cart heading like a appbar
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>Homescreen()));
                    },
                    icon: Icon(Icons.arrow_back, size: 28),
                  ),
                  SizedBox(width: 100),
                  Text(
                    'Cart',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
        
            // product heading and iten count and delet icon here
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Products',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '3 Items',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.delete,color: const Color.fromARGB(255, 248, 108, 99),size: 29,),
                    ),
                  ),
                ],
              ),
            ),
        
            // show list of add to cart product container
            Expanded(
              child: ListView.builder(
                itemCount: productlist.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 130,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: BoxBorder.all(width: 1, color: Colors.grey),
                        borderRadius: BorderRadius.circular(15),
                        color: const Color.fromARGB(255, 240, 240, 240),
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(1, 2),
                            color: Colors.grey,
                            blurRadius: 4,
                            blurStyle: BlurStyle.normal,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // show add to cart product image
                          Padding(
                            padding: const EdgeInsets.only(left: 15),
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    offset: Offset(1, 2),
                                    color: Colors.grey,
                                    blurRadius: 4,
                                    blurStyle: BlurStyle.normal,
                                  ),
                                ],
                              ),
                              height: 100,
                              width: 100,
                              child: Padding(
                                padding: const EdgeInsets.all(6.0),
                                child: Image(
                                  image: AssetImage(
                                    productlist[index]['image']!,
                                  ),
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 25,
                              top: 10,
                              right: 10,
                            ),
                            child: Container(
                              height: 120,
                              width: 110,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    productlist[index]['name']!,
                                    style: TextStyle(
                                      fontSize: 25,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Text(productlist[index]['size']!),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: 6,
                                      left: 2,
                                    ),
                                    child: Text(
                                      productlist[index]['price']!,
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 60),
                            child: Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      if(productlist[index]['quantity']>1){
                                        productlist[index]['quantity'] -=1;
                                      }
                                    });
                                  },
                                  icon: Icon(Icons.remove),color: Colors.red,
                                ),
                                Text(productlist[index]['quantity'].toString()),
                                IconButton(
                                  onPressed: () {
                                    setState(() { productlist[index]['quantity'] +=1;});
                                  },
                                  icon: Icon(Icons.add),color: Colors.green,
                                ),
                              ],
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
    );
    
  }
}
