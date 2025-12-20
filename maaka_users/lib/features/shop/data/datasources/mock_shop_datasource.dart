import '../models/shop_model.dart';

class MockShopDatasource {
  Future<List<ShopModel>> getShops() async {
    await Future.delayed(const Duration(milliseconds: 800)); // Mock network
    return [
      ShopModel(
        id: '1',
        name: 'Karthi Grocerys',
        type: 'Grocery',
        rating: 4.5,
        distance: 1.2,
        timeInMins: 15,
        isOpen: true,
        statusText: 'OPEN',
        description: 'Fresh vegetables, rice, dal, oils...',
        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBjhWPTtyXDEq8BbfhoLAmnmiywegPkoFcuzLPJzg3qhnuTIpyW-H1IYA1CocA-h2Ty_V0Mo0Qr_VG3Z5Sv3Oy8uXmEm2ultH01grOLz8UMOKuCst0n7LMVfHXEYKRpik4b8jr0EVWqMqESJzjTSi6AHuhHgBjq5a285DsOCWKpKxr_-OTpC0rH3hxYolctR5Zot9uv6C0bLQqhG_d_zhlnDDsVB8sKEh1pcsm1oDxUxfmO4M1vSoVGd6KkgQFqPhbT4d8_jQMLbLg',
      ),
      ShopModel(
        id: '2',
        name: 'Naveen Dept.',
        type: 'Grocery',
        rating: 4.8,
        distance: 0.8,
        timeInMins: 10,
        isOpen: true,
        statusText: 'OPEN',
        description: 'Household items, snacks, dairy...',
        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuC-Am8MhO3WJXKDeK5lWWCOt_HfPbkStRH0qgNKW4TmIluN9X6wjvsYMepQkKd3-DrYowBUic7cnDLUxkZmcJ7EkepvoYERBIiVdRwVU7dQebiAgEXl5CiMjbY6rAM4O2sbyWeHrDuHsPNkYazWCWBcts-2Kh1a21opfTXlouBmmlrASg2HHdjmXGcGgvAgryzs1FfQoRPe8fv5m89AMLOOUMu7p_UYlVlK7RFwJuJvwiAYkE-56w-qCWmWlsbp7G2AO_hidmWDiCY',
      ),
      ShopModel(
        id: '3',
        name: 'Fresh Mart',
        type: 'Grocery',
        rating: 3.9,
        distance: 2.5,
        timeInMins: 0, // Closed logic
        isOpen: false,
        statusText: 'CLOSED',
        description: 'Organic vegetables, fruits...',
        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDtxfDrRCDtoWT8cYdzudezrmKrFhP4XplXaUpwfcGuc5HQMQjYOkSxBq2hH7LM87I0zcGtHxHMWSZ_U4ZNnW3Zr9i0tbeqT4ecba5XmzW_IAHz8ihydqH_fJz3KnrlzaBYnGAa_hcptJuw_ttpx_YK_2GAekfvuEvwn1gJeKRfZnm_h2iYvd1TMl0UrNKaI4mbSKioqHkGRm1f1UEJ3ghRTHC6G0nDFYhFMKb9nEdXHEpbOtBM0X8t8KV7PFjCqSS3YBEnIZh5uA4',
      ),
      ShopModel(
        id: '4',
        name: 'Praveen Shop',
        type: 'Grocery',
        rating: 4.2,
        distance: 0.5,
        timeInMins: 5,
        isOpen: true,
        statusText: 'OPEN',
        description: 'General store, milk, bread...',
        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuD_jKSdx3neVRkid_AUiAHc8DYBT-J4ACcvsusKJmK06l8HzoueCnwU7SIpnGazc7sLFh4TXUZsk3O2Wg0pSt_okntBBAhNe7qmX840KHjlO2jYHqofo8cuTJ2aXvndDlGT2qCxEtoYsQ18yaNkHH3F0gtHumLo5ekpt7o1Sr0Lfi5lD0IG6vJ-WeKpAdz-w_EB8yFB_TYPoY39BnvMfrgaCNwtQNqjaP2LGgJccBqQW6JjFW5lWTpElhbck8YI1KDmoRB6cc7c1fU',
      ),
      ShopModel(
        id: '5',
        name: 'Fresh Meat Mart',
        type: 'Meat',
        rating: 4.5,
        distance: 1.2,
        timeInMins: 30,
        isOpen: true,
        statusText: 'OPEN',
        description: 'Chicken, Country Chicken, Eggs',
        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBYk0HYuwivguu-B1JQrBM9DCnQi31-kJXbqfzCrnYsimAgPtNoSLt025IG6o_x1yKBP6gH8fhZ1jpBHDMu2v7Y1zEGaHKqmZzrtik_MDpBIHxPW0f2LiiVh6rzU5YpwG2LZV8XMRyu-B5tJfnnD9Nh9-0q8h8w8nRkhCUGVMqJpqyLxmdtZYyG4AGVLIafJMX9U7z6TpxJkSAVH_xSo5lUakoKOWhKgHxz9WHAj65Qa_F-HmaGDkDo5T_7xdiFBg5T25AkyWkGx6I',
      ),
      ShopModel(
        id: '6',
        name: 'JK Broilers',
        type: 'Meat',
        rating: 4.8,
        distance: 0.8,
        timeInMins: 15,
        isOpen: true,
        statusText: 'OPEN',
        description: 'Fresh Cuts, Boneless, Wings',
        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuB2Pn7KDWgC1XI6lwToYrMUSMaXEadLAirYYSwcP7-HYnmaBUrXxFOTj9CWbGqkwhWmlNnfp3WMc5hnsip_oLCCUVzWlPLU_iNre5DIcVaeJ-x_01S7cpVMXFxd2Vf9ISuH0tupH5hn9SW0v6-kCMsDa0sXkWWAq4q-_FBsGUY2zScV4zlXXLt2x6G4zRg-lZsWuM4ObI-ir0inxqJAPpNU0G1fW1JxXFIMxDTE7L4SDlhiTqpjF9zUmea_6EZHkuaDU1BbY_y1aco',
      ),
      ShopModel(
        id: '7',
        name: 'City Meat Center',
        type: 'Meat',
        rating: 4.2,
        distance: 2.5,
        timeInMins: 45,
        isOpen: true,
        statusText: 'BUSY',
        description: 'Mutton, Seafood, Exotic Cuts',
        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAnJ-pXKz6YV0r8oJtxKBMQz68vhbzOIeKl5zOJcX3PSJXiewLC4wvk-ZfNpKrh1mEaIMO77H3mo57AZ55zqnyGIFwS2tC6G9CTH9SGte6deXFvR_Fh5UXhWbWqRA9FToN41hNpbipltfodnCie0oHGrTK0rQB14tgJVINzKqSUN7hD10GiqZoCJ-A3ynyOgK37bJKS1biCNJ0baLXOQN6KmzqFsKL8h_iT7nnDreXLWBnM7Z7lMVUnK3GbsNNvECGY0aiGcSbjgUI',
      ),
      ShopModel(
        id: '8',
        name: 'Sea & Poultry',
        type: 'Meat',
        rating: 4.0,
        distance: 3.1,
        timeInMins: 0,
        isOpen: false,
        statusText: 'CLOSED',
        description: 'Fish, Prawns, Chicken',
        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBaQCTnVPLLsYYvnrHKh-gpx5AO6G2-6qD0tRLpHvX_ZvX_lpkh38mzk-GnIq0jpmeuRn7WkPvJFksZ6AVJHU8e7Uep0-BJNitYrqpQqpRlNoQMQptTm48dfd15kDOeQhgdzM_AOoCZ9DDemJDJBfQ2ytDS69ram3w3q0WFKmTNrbpiILyN8C2j_C2Ofg7Am2hDjgdz0QynfbfVNbV43eXsroMMQsLDR0HZ3UmsyiLwDKWoPamf2bRs1AHRSIc1N2O2bf-g-2jKYWk',
      ),
    ];
  }

  Future<List<Map<String, String>>> getProducts(String category) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Mock Product Data
    return [
      {
        'id': '101',
        'name': 'Fresh Chicken Breast',
        'price': '12.00',
        'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBYk0HYuwivguu-B1JQrBM9DCnQi31-kJXbqfzCrnYsimAgPtNoSLt025IG6o_x1yKBP6gH8fhZ1jpBHDMu2v7Y1zEGaHKqmZzrtik_MDpBIHxPW0f2LiiVh6rzU5YpwG2LZV8XMRyu-B5tJfnnD9Nh9-0q8h8w8nRkhCUGVMqJpqyLxmdtZYyG4AGVLIafJMX9U7z6TpxJkSAVH_xSo5lUakoKOWhKgHxz9WHAj65Qa_F-HmaGDkDo5T_7xdiFBg5T25AkyWkGx6I',
         'description': 'Boneless, skinless chicken breast.',
      },
       {
        'id': '102',
        'name': 'Organic Eggs',
        'price': '5.50',
        'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuB2Pn7KDWgC1XI6lwToYrMUSMaXEadLAirYYSwcP7-HYnmaBUrXxFOTj9CWbGqkwhWmlNnfp3WMc5hnsip_oLCCUVzWlPLU_iNre5DIcVaeJ-x_01S7cpVMXFxd2Vf9ISuH0tupH5hn9SW0v6-kCMsDa0sXkWWAq4q-_FBsGUY2zScV4zlXXLt2x6G4zRg-lZsWuM4ObI-ir0inxqJAPpNU0G1fW1JxXFIMxDTE7L4SDlhiTqpjF9zUmea_6EZHkuaDU1BbY_y1aco',
        'description': 'Farm fresh organic eggs.',
      },
       {
        'id': '103',
        'name': 'Premium Rice',
        'price': '20.00',
        'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAnJ-pXKz6YV0r8oJtxKBMQz68vhbzOIeKl5zOJcX3PSJXiewLC4wvk-ZfNpKrh1mEaIMO77H3mo57AZ55zqnyGIFwS2tC6G9CTH9SGte6deXFvR_Fh5UXhWbWqRA9FToN41hNpbipltfodnCie0oHGrTK0rQB14tgJVINzKqSUN7hD10GiqZoCJ-A3ynyOgK37bJKS1biCNJ0baLXOQN6KmzqFsKL8h_iT7nnDreXLWBnM7Z7lMVUnK3GbsNNvECGY0aiGcSbjgUI',
        'description': 'High quality basmati rice.',
      },
    ];
  }
}
