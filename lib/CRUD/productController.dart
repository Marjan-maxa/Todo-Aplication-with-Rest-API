import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:todo_aplication/CRUD/model/product_model.dart';
import 'package:todo_aplication/CRUD/utils/urls.dart';
class ProductController{
  List<Data>products=[];
  bool isLoading = true;
  Future fectchProduct()
  async {
    final response= await http.get(Uri.parse(Urls.readProduct));
    if(response.statusCode==200)
      {
        isLoading=false;
        final data=jsonDecode(response.body);
        ProductModel model=ProductModel.fromJson(data);
        products=model.data??[];
      }
  }
  Future<bool>deleteroducts(String ProductId)
  async {
    final response=await http.get(Uri.parse(Urls.deleteProduct(ProductId)));
    if(response.statusCode==200)
      {
        return true;
      }else{
      return false;
    }
  }

  Future<bool>createProduct(Data data)
  async {
    final response=await http.post(Uri.parse(Urls.createProduct),
        headers: {'Content-Type':'application/json'},
    body: jsonEncode({
      "ProductName": data.productName,
      "ProductCode": DateTime.now().microsecondsSinceEpoch,
      "Img": data.img,
      "Qty": data.qty,
      "UnitPrice": data.unitPrice,
      "TotalPrice":data.totalPrice,

    }));
    print(response.body);
    if(response.statusCode==200)
      {
        return true;
      }else{
      return false;
    }
  }

  Future<bool> updateProduct(String productId, Data data) async {
    final response = await http.post(
      Uri.parse(Urls.updateProduct(productId)), // API endpoint
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "ProductName": data.productName,
        "Img": data.img,
        "Qty": data.qty,
        "UnitPrice": data.unitPrice,
        "TotalPrice": data.totalPrice,
      }),
    );
    print(response.body);
    return response.statusCode == 200;
  }



}