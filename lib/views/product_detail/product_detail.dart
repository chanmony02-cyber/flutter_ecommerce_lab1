import 'package:flutter/material.dart';

import '../../myOwnWidget/btn.dart';

class ProductDetailView extends StatelessWidget {
  String routeName = "/product_detail";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            // Your custom back button logic here
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: Text("Detail", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          Stack(
            children: [
              Icon(Icons.shopping_cart),
              Positioned(
                right: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    "2",
                    style: TextStyle(fontSize: 9, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 10),
        ],
      ),
      body: ListView(
        children: [
          _buildBanner(),
          _buildTitle(),
          _buildDesc("Description"),
          _buildTitle2("Related Products"),
          _buildListProduct(context),
        ],
      ),
    );
  }
}

_buildBanner() {
  return Container(
    height: 250,
    child: Image.network(
      "https://images.pexels.com/photos/109275/pexels-photo-109275.jpeg?cs=srgb&dl=pexels-fotios-photos-109275.jpg&fm=jpg",
      fit: BoxFit.cover,
    ),
  );
}

_buildTitle() {
  double starSize = 20.0;
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
    child: Column(
      children: [
        ////////////////////////////////////////
        Row(
          children: [
            Text(
              "Soft Drink",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Spacer(),
            Icon(Icons.favorite_border),
          ],
        ),
        ////////////////////////////////////////
        SizedBox(height: 10),
        Row(
          children: [
            Icon(Icons.star_border_rounded, size: starSize, color: Colors.grey),
            Icon(Icons.star_border_rounded, size: starSize, color: Colors.grey),
            Icon(Icons.star_border_rounded, size: starSize, color: Colors.grey),
            Icon(Icons.star_border_rounded, size: starSize, color: Colors.grey),
            Icon(Icons.star_border_rounded, size: starSize, color: Colors.grey),
            SizedBox(width: 10),
            Text("(4.6)", style: TextStyle(color: Colors.grey, fontSize: 13)),
          ],
        ),
        ////////////////////////////////////////
        SizedBox(height: 10),
        Row(
          children: [
            Text(
              "\$ 3.50",
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            Spacer(),
            myBuildButton("Add to Cart", Colors.white, Colors.green),
            SizedBox(width: 10),
            myBuildButton("Buy Now", Colors.green, Colors.white),
          ],
        ),
        Divider(height: 25),
      ],
    ),
  );
}

_buildDesc(String txtTitle) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$txtTitle",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        SizedBox(height: 15),
        Text(
          "Mango juice is a sweet and tangy beverage made by extracting the liquid from mangoes, often diluted with water to achieve a desired consistency. In one glass on Mango juice a substantial amount of minerals like potassium calcium, magnesium, phosphorous, iron, selenium and sodium are present. A glass full of fresh Mango juice contains about 60 percent of your daily requirement of vitamin C and 40 percent of daily requirement of vitamin A.",
          style: TextStyle(fontSize: 15),
          textAlign: TextAlign.justify,
        ),
      ],
    ),
  );
}

_buildTitle2(String text) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
    child: Row(
      children: [
        Text(text, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        Spacer(),
        Text("See All", style: TextStyle(fontSize: 18)),
      ],
    ),
  );
}

/////////////////////////////////////////////////
var lstProduct = [
  {
    "title": "Soft Drink",
    "img":
        "https://images.squarespace-cdn.com/content/v1/5ff1e5bf66132f51dedc436d/1610451595056-Z8Y9CCOOPK3LYN605M3X/image-asset.jpeg",
    "price": "10",
  },
  {
    "title": "Soft Drink",
    "img":
        "https://images.squarespace-cdn.com/content/v1/5ff1e5bf66132f51dedc436d/1610451595056-Z8Y9CCOOPK3LYN605M3X/image-asset.jpeg",
    "price": "10",
  },
  {
    "title": "Soft Drink",
    "img":
        "https://images.squarespace-cdn.com/content/v1/5ff1e5bf66132f51dedc436d/1610451595056-Z8Y9CCOOPK3LYN605M3X/image-asset.jpeg",
    "price": "10",
  },
  {
    "title": "Soft Drink",
    "img":
        "https://images.squarespace-cdn.com/content/v1/5ff1e5bf66132f51dedc436d/1610451595056-Z8Y9CCOOPK3LYN605M3X/image-asset.jpeg",
    "price": "10",
  },
  {
    "title": "Soft Drink",
    "img":
        "https://images.squarespace-cdn.com/content/v1/5ff1e5bf66132f51dedc436d/1610451595056-Z8Y9CCOOPK3LYN605M3X/image-asset.jpeg",
    "price": "10",
  },
  {
    "title": "Soft Drink",
    "img":
        "https://images.squarespace-cdn.com/content/v1/5ff1e5bf66132f51dedc436d/1610451595056-Z8Y9CCOOPK3LYN605M3X/image-asset.jpeg",
    "price": "10",
  },
  {
    "title": "Soft Drink",
    "img":
        "https://images.squarespace-cdn.com/content/v1/5ff1e5bf66132f51dedc436d/1610451595056-Z8Y9CCOOPK3LYN605M3X/image-asset.jpeg",
    "price": "10",
  },
];
_buildListProduct(BuildContext context) {
  return Container(
    height: 200,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: lstProduct.length,
      itemBuilder: (context, index) {
        return _buildProductItem(context, lstProduct[index]);
      },
    ),
  );
}

_buildProductItem(BuildContext context, var product) {
  return InkWell(
    onTap: () {
      Navigator.pushNamed(context, ProductDetailView().routeName);
    },
    child: Container(
      margin: EdgeInsets.only(left: 15, top: 5, bottom: 5),
      height: 200,
      width: 150,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 2,
            spreadRadius: 2,
            offset: Offset(1, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.network(
                "https://images.squarespace-cdn.com/content/v1/5ff1e5bf66132f51dedc436d/1610451595056-Z8Y9CCOOPK3LYN605M3X/image-asset.jpeg",
                fit: BoxFit.cover,
                width: 150,
              ),
              Positioned(
                right: 5,
                top: 5,
                child: Icon(Icons.favorite_outline, color: Colors.white),
              ),
            ],
          ),
          SizedBox(height: 5),
          Row(
            children: [
              SizedBox(width: 5),
              Icon(Icons.star_border_outlined, size: 20),
              Icon(Icons.star_border_outlined, size: 20),
              Icon(Icons.star_border_outlined, size: 20),
              Icon(Icons.star_border_outlined, size: 20),
              Icon(Icons.star_border_outlined, size: 20),
            ],
          ),

          Padding(
            padding: EdgeInsets.only(left: 5),
            child: Text("${product["title"]}", style: TextStyle(fontSize: 18)),
          ),

          Row(
            children: [
              SizedBox(width: 5),
              Text(
                "\$ ${product["price"]}",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              Spacer(),
              Icon(Icons.shopping_cart_outlined),
              SizedBox(width: 5),
            ],
          ),
        ],
      ),
    ),
  );
}
