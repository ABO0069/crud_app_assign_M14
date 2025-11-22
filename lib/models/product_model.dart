class Product {
  final String? id;
  final String productName;
  final String productCode;
  final String img;
  final String unitPrice;
  final String qty;
  final String totalPrice;
  final String createdDate;

  Product({
    this.id,
    required this.productName,
    required this.productCode,
    required this.img,
    required this.unitPrice,
    required this.qty,
    required this.totalPrice,
    required this.createdDate,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'],
      productName: json['ProductName'] ?? '',
      productCode: json['ProductCode']?.toString() ?? '',
      img: json['Img'] ?? '',
      unitPrice: json['UnitPrice']?.toString() ?? '',
      qty: json['Qty']?.toString() ?? '',
      totalPrice: json['TotalPrice']?.toString() ?? '',
      createdDate: json['CreatedDate'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "ProductName": productName,
      "ProductCode": productCode,
      "Img": img,
      "UnitPrice": unitPrice,
      "Qty": qty,
      "TotalPrice": totalPrice,
    };
  }
}