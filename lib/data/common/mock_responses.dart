class MockResponses {
  final userInformation = <String, dynamic>{
        'id': "1",
        'name': 'Test',
        'surname': 'Testov',
        'email': 'tst@gmail.com',
        'location':'Ukraine, Kiev',
        'phone':'555-55-55',
        'img_url':'https://www.pngall.com/wp-content/uploads/8/Lenovo-PNG-Free-Download.png'
      };
  final List<Map<String, dynamic>> products = [
    {
      "id":"1",
      "title":"Notebook MSI",
      "description":"MSI GL63 8RC",
      "price":"38000",
      "old_price":"41000",
      "img_url":"https://www.pngall.com/wp-content/uploads/8/Lenovo-PNG-Free-Download.png",
      "category_id":"3",
      "brand_id":"5",
      "brand_name":"MSI",
      "group_id":"2",
      "status": "available",
      "state": "new"
    },
    {
      "id":"2",
      "title":"Notebook Lenovo",
      "description":"Lenovo L340-15IRH Gaming",
      "price":"23000",
      "old_price":"25000",
      "img_url":"https://www.pngall.com/wp-content/uploads/8/Lenovo-PNG.png",
      "category_id":"2",
      "brand_id":"3",
      "brand_name":"Lenovo",
      "group_id":"1",
      "status": "available",
      "state": "old"
    },
    {
      "id":"3",
      "title":"Notebook ASUS",
      "description":"ASUS TUF Gaming FX505GD",
      "price":"25000",
      "old_price":"27000",
      "img_url":"https://www.pngall.com/wp-content/uploads/8/Lenovo-Transparent.png",
      "category_id":"3",
      "brand_id":"1",
      "brand_name":"ASUS",
      "group_id":"2",
      "status": "available",
      "state": "new"
    },
    {
      "id":"4",
      "title":"Notebook ACER",
      "description":"MSI GL63 8RC",
      "price":"38000",
      "old_price":"41000",
      "img_url":"https://www.pngall.com/wp-content/uploads/8/Lenovo-Laptop-Transparent.png",
      "category_id":"3",
      "brand_id":"5",
      "brand_name":"ACER",
      "group_id":"2",
      "status": "available",
      "state": "new"
    },
    {
      "id":"5",
      "title":"Notebook XIAOMI",
      "description":"Xiaomi RedmiBook 16 i5",
      "price":"21000",
      "old_price":"22000",
      "img_url":"https://www.pngall.com/wp-content/uploads/11/Grey-Dodge-Challenger-PNG-Clipart.png",
      "category_id":"3",
      "brand_id":"7",
      "brand_name":"XIAOMI",
      "group_id":"2",
      "status": "available",
      "state": "new"
    }
  ];

  final List<Map<String, dynamic>> orders = [
    {
      "id":"1",
      "user_id":"5",
      "description":"Purchase",
      "total_price":"130000",
      "order_date":"21.12.2021",
      "order_items":[
        {
          "product_id": "1",
          "product_description": "MSI GL63 8RC",
          "product_image_url": "https://www.pngall.com/wp-content/uploads/8/Lenovo-PNG-Free-Download.png",
          "quantity": "3",
          "price": "25000",
          "total_price": "75000"
        },
        {
          "product_id": "3",
          "product_description": "ASUS TUF Gaming FX505GD",
          "product_image_url": "https://www.pngall.com/wp-content/uploads/8/Lenovo-Transparent.png",
          "quantity": "1",
          "price": "55000",
          "total_price": "55000"
        }
      ],
      "status":"delivered"
    },
    {
      "id":"2",
      "user_id":"437",
      "description":"Purchase",
      "total_price":"155000",
      "order_date":"01.01.2022",
      "order_items":[
        {
          "product_id": "1",
          "product_description": "MSI GL63 8RC",
          "product_image_url": "https://www.pngall.com/wp-content/uploads/8/Lenovo-PNG-Free-Download.png",
          "quantity": "1",
          "price": "100000",
          "total_price": "100000"
        },
        {
          "product_id": "5",
          "product_description": "Xiaomi RedmiBook 16 i5",
          "product_image_url":"https://www.pngall.com/wp-content/uploads/11/Grey-Dodge-Challenger-PNG-Clipart.png",
          "quantity": "1",
          "price": "55000",
          "total_price": "55000"
        }
      ],
      "status":"delivered"
    },
    {
      "id":"3",
      "user_id":"5",
      "description":"Purchase",
      "total_price":"50000",
      "order_date":"10.01.2021",
      "order_items":[
        {
          "product_id": "1",
          "product_description": "MSI GL63 8RC",
          "product_image_url": "https://www.pngall.com/wp-content/uploads/8/Lenovo-PNG-Free-Download.png",
          "quantity": "2",
          "price": "25000",
          "total_price": "50000"
        }
      ],
      "status":"delivered"
    }
  ];
}