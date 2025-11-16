import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:todo_aplication/CRUD/model/product_model.dart';
import 'package:todo_aplication/CRUD/productController.dart';

class crud extends StatefulWidget {
  const crud({super.key});

  @override
  State<crud> createState() => _crudState();
}

class _crudState extends State<crud> {
  ProductController productController = ProductController();

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future fetchData() async {
    await productController.fectchProduct();
    if(mounted) setState(() {

    });
  }

  productAddDialogue()
  {
    TextEditingController productNameController=TextEditingController();
    TextEditingController productImgController=TextEditingController();
    TextEditingController productQtyController=TextEditingController();
    TextEditingController productUnitController=TextEditingController();
    TextEditingController productTotalController=TextEditingController();
    showDialog(context: context, builder: (context)=>AlertDialog(
      title: Text('Add Product'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min  ,
          children: [
            TextField(
              controller: productNameController,
              decoration: InputDecoration(
                labelText: 'Product Name'
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: productImgController,
              decoration: InputDecoration(
                  labelText: 'Img URL',
                border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: productQtyController,
              decoration: InputDecoration(
                  labelText: 'Qty',
                  border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: productUnitController,
              decoration: InputDecoration(
                  labelText: 'Unit Price',
                  border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: productTotalController,
              decoration: InputDecoration(
                  labelText: 'Total Price',
                  border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white
                  ),
                    onPressed: (){Navigator.pop(context);}, child: Text('cancel')),
                TextButton(
                    style: TextButton.styleFrom(
                        backgroundColor: Colors.orange,
                      foregroundColor: Colors.white
                    ),
                    onPressed: () async {
                     await productController.createProduct(Data(
                        productName: productNameController.text,
                        img: productImgController.text,
                        qty: int.parse(productQtyController.text),
                        unitPrice: int.parse(productUnitController.text),
                        totalPrice: int.parse(productTotalController.text)
                      ));
                    await  fetchData();
                      Navigator.pop(context);
                    }, child: Text('Save'))
              ],
            )
          ],
        ),
      ),
    ));
  }
  productEditDialogue(Data item)
  {
    TextEditingController productNameController=TextEditingController(text: item.productName);
    TextEditingController productImgController=TextEditingController(text: item.img);
    TextEditingController productQtyController=TextEditingController(text: item.qty.toString());
    TextEditingController productUnitController=TextEditingController(text: item.unitPrice.toString());
    TextEditingController productTotalController=TextEditingController(text: item.totalPrice.toString());
    showDialog(context: context, builder: (context)=>AlertDialog(
      title: Text('Edit Product'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min  ,
          children: [
            TextField(
              controller: productNameController,
              decoration: InputDecoration(
                  labelText: 'Name'
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: productImgController,
              decoration: InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: productQtyController,
              decoration: InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: productUnitController,
              decoration: InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: productTotalController,
              decoration: InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                    style: TextButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white
                    ),
                    onPressed: (){Navigator.pop(context);}, child: Text('cancel')),
                TextButton(
                    style: TextButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white
                    ),
                    onPressed: () async {
                      await productController.updateProduct(
                        item.sId.toString(),
                        Data(
                          productName: productNameController.text,
                          img: productImgController.text,
                          qty: int.parse(productQtyController.text),
                          unitPrice: int.parse(productUnitController.text),
                          totalPrice: int.parse(productTotalController.text),
                        ),
                      );
                      await fetchData(); // Refresh UI
                      Navigator.pop(context);
                    }, child: Text('update'))
              ],
            )
          ],
        ),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        centerTitle: true,
        title: Text(
          'Product from API',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: SizedBox(
        height: 65,
        width: 65,
        child: IconButton(
          style: IconButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white
          ),
            onPressed: (){productAddDialogue();}, icon: Icon(Icons.add)),
      ),
      body: productController.isLoading
          ? Center(child: CircularProgressIndicator())
          : GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                childAspectRatio: 0.6,
              ),
              itemCount: productController.products.length,
              itemBuilder: (context, index) {
                final item = productController.products[index];

                return Card(
                  child: Container(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Expanded(
                            flex: 7,
                            child: Image.network(
                              item.img.toString(),
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                          Text(
                            item.productName.toString(),
                            style: TextStyle(
                              fontSize: 19,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            'Price: \$${item.unitPrice} | QTY:${item.qty}',
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              IconButton(onPressed: (){productEditDialogue(item);}, icon: Icon(Icons.edit)),
                              IconButton(onPressed: (){
                                productController.deleteroducts(item.sId.toString()).then((value) async {
                                  if(value)
                                    {
                                     await fetchData();
                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Successfully deleted')));
                                    }else{
                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Somthing worng')));
                                  }
                                });
                              }, icon: Icon(Icons.delete))
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
