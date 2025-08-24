import 'package:flutter/material.dart';
import 'package:practice1/views/product_detail/product_detail.dart';

class Home extends StatelessWidget {
  String routeName = "/home";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          _buildBanner(),
          _buildTitle("Shop By Category"),
          _buildListCategory(),
          _buildTitle("Best Offers"),
          _buildListProduct(context),
          _buildTitle("New Product"),
          _buildListProduct(context),
        ],
      ),
    );
  }
}

/////////////////////////////////////////////
_buildBanner() {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 10),
    height: 200,
    clipBehavior: Clip.hardEdge,
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
    child: Image.network(
      "https://images.remotehub.com/d42c62669a7711eb91397e038280fee0/original_thumb/ec1eb042.jpg?version=1618112516",
      fit: BoxFit.cover,
    ),
  );
}

/////////////////////////////////////////////
_buildTitle(String text) {
  return Container(
    margin: EdgeInsets.all(10),

    child: Row(
      children: [
        Text(text, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        Spacer(),
        Text("See All", style: TextStyle(fontSize: 18)),
      ],
    ),
  );
}

/////////////////////////////////////////////
var lstCategory = [
  {
    "img":
        "https://images.pexels.com/photos/109275/pexels-photo-109275.jpeg?cs=srgb&dl=pexels-fotios-photos-109275.jpg&fm=jpg",
    "title": "drink",
  },
  {
    "img":
        "https://images.pexels.com/photos/109275/pexels-photo-109275.jpeg?cs=srgb&dl=pexels-fotios-photos-109275.jpg&fm=jpg",
    "title": "drink",
  },
  {
    "img":
        "https://images.pexels.com/photos/109275/pexels-photo-109275.jpeg?cs=srgb&dl=pexels-fotios-photos-109275.jpg&fm=jpg",
    "title": "drink",
  },
  {
    "img":
        "https://images.pexels.com/photos/109275/pexels-photo-109275.jpeg?cs=srgb&dl=pexels-fotios-photos-109275.jpg&fm=jpg",
    "title": "drink",
  },
  {
    "img":
        "https://images.pexels.com/photos/109275/pexels-photo-109275.jpeg?cs=srgb&dl=pexels-fotios-photos-109275.jpg&fm=jpg",
    "title": "drink",
  },
  {
    "img":
        "https://images.pexels.com/photos/109275/pexels-photo-109275.jpeg?cs=srgb&dl=pexels-fotios-photos-109275.jpg&fm=jpg",
    "title": "drink",
  },
];
_buildListCategory() {
  return Container(
    margin: EdgeInsets.only(top: 10, left: 10),
    height: 120,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: lstCategory.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Column(
            children: [
              Container(
                height: 80,
                width: 80,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Image.network(
                  "${lstCategory[index]["img"]}",
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 10),
              Text("${lstCategory[index]["title"]}"),
            ],
          ),
        );
      },
    ),
  );
}

/////////////////////////////////////////////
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
