//
//  ContentView.swift
//  Find The Beer Watch App
//
//  Created by Manon Lessieux on 01/08/2025.
//

import SwiftUI
import CoreLocation
import CoreLocationUI

// MARK: - Data models

struct Bar: Identifiable, Codable {
    let id = UUID()
    let location: Location
    let name: String
    let price: Price

    struct Location: Codable {
        let latitude: Double
        let longitude: Double
    }

    struct Price: Codable {
        let regularPrice: Double
    }
}

// MARK: - Sample data (faux JSON)

let sampleBarsJSON = """
[
  {
    "name": "Le Bercail",
    "location": {
      "latitude": 48.8665,
      "longitude": 2.38098
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "La Panthère Ose",
    "location": {
      "latitude": 48.8792864,
      "longitude": 2.3458252000000357
    },
    "price": {
      "regularPrice": 6.5
    }
  },
  {
    "name": "Red Factory",
    "location": {
      "latitude": 48.8536803,
      "longitude": 2.3729434
    },
    "price": {
      "regularPrice": 4.3
    }
  },
  {
    "name": "Miami Bar",
    "location": {
      "latitude": 48.8542212,
      "longitude": 2.371658600000046
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Gladines Batignolles",
    "location": {
      "latitude": 48.8822451,
      "longitude": 2.3197087
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Au Père Rousseau",
    "location": {
      "latitude": 48.88524750000001,
      "longitude": 2.3307171
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Balou",
    "location": {
      "latitude": 48.8630101,
      "longitude": 2.3518188
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Le Café du Village - Paris",
    "location": {
      "latitude": 48.83111390000001,
      "longitude": 2.3581996
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Au Canal 8",
    "location": {
      "latitude": 48.884705,
      "longitude": 2.3698468
    },
    "price": {
      "regularPrice": 4
    }
  },
  {
    "name": "Bahloulou",
    "location": {
      "latitude": 48.8457472,
      "longitude": 2.349017700000001
    },
    "price": {
      "regularPrice": 3.5
    }
  },
  {
    "name": "Le Mathurin",
    "location": {
      "latitude": 48.8488657,
      "longitude": 2.4079146
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Bon Ami",
    "location": {
      "latitude": 48.833333,
      "longitude": 2.324342
    },
    "price": {
      "regularPrice": 4
    }
  },
  {
    "name": "Abel Montmartre",
    "location": {
      "latitude": 48.8908423,
      "longitude": 2.3268851
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Côté Canal",
    "location": {
      "latitude": 48.8845272,
      "longitude": 2.3699591
    },
    "price": {
      "regularPrice": 4
    }
  },
  {
    "name": "Au Loup",
    "location": {
      "latitude": 48.8724174,
      "longitude": 2.3446242
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Au Mathurin",
    "location": {
      "latitude": 48.8780758,
      "longitude": 2.3721253
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Gentleman",
    "location": {
      "latitude": 48.8525467,
      "longitude": 2.343118
    },
    "price": {
      "regularPrice": 4
    }
  },
  {
    "name": "Les Causeurs",
    "location": {
      "latitude": 48.8706503,
      "longitude": 2.343066299999999
    },
    "price": {
      "regularPrice": 8
    }
  },
  {
    "name": "Le Five Bar",
    "location": {
      "latitude": 48.85145270000001,
      "longitude": 2.337925
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Rockstar Café",
    "location": {
      "latitude": 48.8633134,
      "longitude": 2.3704645
    },
    "price": {
      "regularPrice": 3.5
    }
  },
  {
    "name": "Lobo",
    "location": {
      "latitude": 48.8595607,
      "longitude": 2.3768247
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Le Marilyn",
    "location": {
      "latitude": 48.86616,
      "longitude": 2.379785
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Onï",
    "location": {
      "latitude": 48.86576843261719,
      "longitude": 2.3819093704223633
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "L'Heure Sup",
    "location": {
      "latitude": 48.8378163,
      "longitude": 2.2870256
    },
    "price": {
      "regularPrice": 7.1
    }
  },
  {
    "name": "Celina",
    "location": {
      "latitude": 48.8411433,
      "longitude": 2.3435416
    },
    "price": {
      "regularPrice": 5.5
    }
  },
  {
    "name": "Rosie’s Smokehouse Barbecue",
    "location": {
      "latitude": 48.85284100000001,
      "longitude": 2.3459185
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Brasserie du Château",
    "location": {
      "latitude": 48.8338457,
      "longitude": 2.3217997
    },
    "price": {
      "regularPrice": 5.5
    }
  },
  {
    "name": "NAVARRO Pub - Bar à Jeux",
    "location": {
      "latitude": 48.8895545,
      "longitude": 2.3224644
    },
    "price": {
      "regularPrice": 8
    }
  },
  {
    "name": "Bardakis",
    "location": {
      "latitude": 48.8524327,
      "longitude": 2.3449963
    },
    "price": {
      "regularPrice": 6.5
    }
  },
  {
    "name": "Le Lagny",
    "location": {
      "latitude": 48.84888979999999,
      "longitude": 2.4111119
    },
    "price": {
      "regularPrice": 5.5
    }
  },
  {
    "name": "Le village Monge",
    "location": {
      "latitude": 48.8407793,
      "longitude": 2.3515459
    },
    "price": {
      "regularPrice": 8
    }
  },
  {
    "name": "Bar du Bouillon",
    "location": {
      "latitude": 48.8702981,
      "longitude": 2.3358041
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Arsenale Di Bastille",
    "location": {
      "latitude": 48.8525432,
      "longitude": 2.3677192
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Les Blancs Becs",
    "location": {
      "latitude": 48.8825179,
      "longitude": 2.3330807
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "The Tennessee",
    "location": {
      "latitude": 48.8537516,
      "longitude": 2.3390726
    },
    "price": {
      "regularPrice": 6.5
    }
  },
  {
    "name": "Leo Bistrot",
    "location": {
      "latitude": 48.8730989,
      "longitude": 2.3709467
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Le Maximilien",
    "location": {
      "latitude": 48.84581679999999,
      "longitude": 2.3752139
    },
    "price": {
      "regularPrice": 4
    }
  },
  {
    "name": "P'tit Louis",
    "location": {
      "latitude": 48.8455966,
      "longitude": 2.3493416
    },
    "price": {
      "regularPrice": 4
    }
  },
  {
    "name": "Mon Village",
    "location": {
      "latitude": 48.8555301,
      "longitude": 2.3902888
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "L'Eclipse",
    "location": {
      "latitude": 48.8425616,
      "longitude": 2.363397
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "L’Astrolabe 18",
    "location": {
      "latitude": 48.8936272,
      "longitude": 2.3293068
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Choubidou",
    "location": {
      "latitude": 48.8368351,
      "longitude": 2.3186875
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Le Dr Lupin",
    "location": {
      "latitude": 48.8811265,
      "longitude": 2.3375326
    },
    "price": {
      "regularPrice": 8
    }
  },
  {
    "name": "La Cascade",
    "location": {
      "latitude": 48.8529898,
      "longitude": 2.3926842
    },
    "price": {
      "regularPrice": 6.5
    }
  },
  {
    "name": "Bistrot Du Forum",
    "location": {
      "latitude": 48.86369149999999,
      "longitude": 2.3459059
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Baba Yaga",
    "location": {
      "latitude": 48.8512196,
      "longitude": 2.3500615
    },
    "price": {
      "regularPrice": 5.5
    }
  },
  {
    "name": "Zango",
    "location": {
      "latitude": 48.8632402,
      "longitude": 2.348703999999999
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Petit Bruit",
    "location": {
      "latitude": 48.8647122,
      "longitude": 2.3942717
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Le Val Royal",
    "location": {
      "latitude": 48.8380585,
      "longitude": 2.342205899999999
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Shywawa Pub",
    "location": {
      "latitude": 48.8524,
      "longitude": 2.34632
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Station Café",
    "location": {
      "latitude": 48.8462158,
      "longitude": 2.3754249
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Solluna",
    "location": {
      "latitude": 48.84028559999999,
      "longitude": 2.3353371
    },
    "price": {
      "regularPrice": 4
    }
  },
  {
    "name": "Luppolo (Bieres Artisanales)",
    "location": {
      "latitude": 48.88090529999999,
      "longitude": 2.3373448
    },
    "price": {
      "regularPrice": 5.5
    }
  },
  {
    "name": "Workshow",
    "location": {
      "latitude": 48.8626,
      "longitude": 2.35184
    },
    "price": {
      "regularPrice": 6.9
    }
  },
  {
    "name": "The J'Club",
    "location": {
      "latitude": 48.8537458,
      "longitude": 2.3725148
    },
    "price": {
      "regularPrice": 10
    }
  },
  {
    "name": "Bistrot Rossini",
    "location": {
      "latitude": 48.8732809,
      "longitude": 2.3391837
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Charles Quint",
    "location": {
      "latitude": 48.8410567,
      "longitude": 2.3331918
    },
    "price": {
      "regularPrice": 5.5
    }
  },
  {
    "name": "Bar Du Lycée",
    "location": {
      "latitude": 48.8638882,
      "longitude": 2.3867689
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "La Brouette",
    "location": {
      "latitude": 48.8332536,
      "longitude": 2.3243794
    },
    "price": {
      "regularPrice": 4
    }
  },
  {
    "name": "Monsieur Culbuto",
    "location": {
      "latitude": 48.8717036,
      "longitude": 2.392527400000001
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Royal Beaubourg",
    "location": {
      "latitude": 48.86497019999999,
      "longitude": 2.3552343
    },
    "price": {
      "regularPrice": 5.5
    }
  },
  {
    "name": "Corner Café",
    "location": {
      "latitude": 48.8698239,
      "longitude": 2.3346779
    },
    "price": {
      "regularPrice": 9
    }
  },
  {
    "name": "Odette Et Charlus",
    "location": {
      "latitude": 48.8514102,
      "longitude": 2.4064483
    },
    "price": {
      "regularPrice": 4
    }
  },
  {
    "name": "Black Sheep",
    "location": {
      "latitude": 48.88123770000001,
      "longitude": 2.3342007
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Café des Halles",
    "location": {
      "latitude": 48.86309110000001,
      "longitude": 2.3482678
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Bistrot La Grange",
    "location": {
      "latitude": 48.8508528,
      "longitude": 2.3485585
    },
    "price": {
      "regularPrice": 5.5
    }
  },
  {
    "name": "My Baar",
    "location": {
      "latitude": 48.8402757,
      "longitude": 2.3343018000000484
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Le Mélocoton",
    "location": {
      "latitude": 48.8471,
      "longitude": 2.34867
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Baker Street Pub",
    "location": {
      "latitude": 48.84582749999999,
      "longitude": 2.3539433
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Lutèce Café",
    "location": {
      "latitude": 48.85183379999999,
      "longitude": 2.3983706
    },
    "price": {
      "regularPrice": 3.3
    }
  },
  {
    "name": "Aux Trois Maillets",
    "location": {
      "latitude": 48.8615019,
      "longitude": 2.3488303
    },
    "price": {
      "regularPrice": 8
    }
  },
  {
    "name": "L'astrolabe",
    "location": {
      "latitude": 48.84421640000001,
      "longitude": 2.3190071
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Intermède",
    "location": {
      "latitude": 48.83737240000001,
      "longitude": 2.3602038
    },
    "price": {
      "regularPrice": 5.5
    }
  },
  {
    "name": "Soup'son",
    "location": {
      "latitude": 48.88506690000001,
      "longitude": 2.3830581
    },
    "price": {
      "regularPrice": 5.9
    }
  },
  {
    "name": "Troquet Des Glaces",
    "location": {
      "latitude": 48.8693807,
      "longitude": 2.3693749
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Bar Le Paradis",
    "location": {
      "latitude": 48.8845019,
      "longitude": 2.348862099999999
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Freemousse.bar",
    "location": {
      "latitude": 48.89054,
      "longitude": 2.3471591
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Brasserie Lola",
    "location": {
      "latitude": 48.8467995,
      "longitude": 2.2938647
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "L’Apéro",
    "location": {
      "latitude": 48.8405329,
      "longitude": 2.334790599999999
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Peace & Love",
    "location": {
      "latitude": 48.8823,
      "longitude": 2.36874
    },
    "price": {
      "regularPrice": 5.5
    }
  },
  {
    "name": "Chez Jean Claude",
    "location": {
      "latitude": 48.8394835,
      "longitude": 2.3227606
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Le Little",
    "location": {
      "latitude": 48.8667334,
      "longitude": 2.3660358
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Les Blouses Blanches",
    "location": {
      "latitude": 48.8500391,
      "longitude": 2.3830485
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "La Bodega",
    "location": {
      "latitude": 48.847,
      "longitude": 2.34876
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Yonko bar",
    "location": {
      "latitude": 48.8512718,
      "longitude": 2.3394513
    },
    "price": {
      "regularPrice": 6.5
    }
  },
  {
    "name": "Brasserie Laura",
    "location": {
      "latitude": 48.837343,
      "longitude": 2.305845
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Le Bistro Des Galopins",
    "location": {
      "latitude": 48.8819476,
      "longitude": 2.3284121
    },
    "price": {
      "regularPrice": 5.5
    }
  },
  {
    "name": "Le Carolus",
    "location": {
      "latitude": 48.88457469999999,
      "longitude": 2.3287547
    },
    "price": {
      "regularPrice": 9.6
    }
  },
  {
    "name": "Mez Beer",
    "location": {
      "latitude": 48.83961610000001,
      "longitude": 2.3228683
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Attitude Café",
    "location": {
      "latitude": 48.8618141,
      "longitude": 2.3730746
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "L'Assassin",
    "location": {
      "latitude": 48.8687993,
      "longitude": 2.3800324
    },
    "price": {
      "regularPrice": 5.5
    }
  },
  {
    "name": "Le Mac-Mahon",
    "location": {
      "latitude": 48.8763971,
      "longitude": 2.294269100000065
    },
    "price": {
      "regularPrice": 9
    }
  },
  {
    "name": "Le Royal Bergère",
    "location": {
      "latitude": 48.872519,
      "longitude": 2.344763399999999
    },
    "price": {
      "regularPrice": 6.5
    }
  },
  {
    "name": "Chez Zaza",
    "location": {
      "latitude": 48.86143440000001,
      "longitude": 2.349333
    },
    "price": {
      "regularPrice": 8
    }
  },
  {
    "name": "Le Sophia",
    "location": {
      "latitude": 48.8407147,
      "longitude": 2.35379
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "L'Exode",
    "location": {
      "latitude": 48.871854,
      "longitude": 2.3554365
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Les Justes",
    "location": {
      "latitude": 48.8812524,
      "longitude": 2.3373654
    },
    "price": {
      "regularPrice": 8
    }
  },
  {
    "name": "Le Tonnerre",
    "location": {
      "latitude": 48.8356945,
      "longitude": 2.3226669
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Café Du Theatre Mathurins",
    "location": {
      "latitude": 48.8730979,
      "longitude": 2.3256301
    },
    "price": {
      "regularPrice": 6.5
    }
  },
  {
    "name": "Le Petit Poney",
    "location": {
      "latitude": 48.8659162,
      "longitude": 2.3487589
    },
    "price": {
      "regularPrice": 7.5
    }
  },
  {
    "name": "Prost",
    "location": {
      "latitude": 48.8540427,
      "longitude": 2.3685614
    },
    "price": {
      "regularPrice": 6.5
    }
  },
  {
    "name": "Le Code Bar",
    "location": {
      "latitude": 48.86971279999999,
      "longitude": 2.3630824
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Be-Jazzy",
    "location": {
      "latitude": 48.8988437,
      "longitude": 2.3367842
    },
    "price": {
      "regularPrice": 6.5
    }
  },
  {
    "name": "Chez Sab",
    "location": {
      "latitude": 48.8767918,
      "longitude": 2.3421781
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Velvet Bar",
    "location": {
      "latitude": 48.8607301,
      "longitude": 2.3454016
    },
    "price": {
      "regularPrice": 10
    }
  },
  {
    "name": "DIMDIMSUM - Karaoké (salles privatisables)",
    "location": {
      "latitude": 48.863103,
      "longitude": 2.3534821
    },
    "price": {
      "regularPrice": 7.9
    }
  },
  {
    "name": "Le Katre",
    "location": {
      "latitude": 48.88283209999999,
      "longitude": 2.3375017
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Balou - Paris 10",
    "location": {
      "latitude": 48.8816848,
      "longitude": 2.3644755
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Osmoz Café",
    "location": {
      "latitude": 48.83660870000001,
      "longitude": 2.3206522
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Bistrot XVIII",
    "location": {
      "latitude": 48.8924815,
      "longitude": 2.3422265
    },
    "price": {
      "regularPrice": 6.5
    }
  },
  {
    "name": "L'art Triste",
    "location": {
      "latitude": 48.8393183,
      "longitude": 2.3046558
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Drama",
    "location": {
      "latitude": 48.87208649999999,
      "longitude": 2.3481065
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "CHEZ MAMAN",
    "location": {
      "latitude": 48.8850482,
      "longitude": 2.3797194
    },
    "price": {
      "regularPrice": 6.1
    }
  },
  {
    "name": "Chez Loulou Et Juliette",
    "location": {
      "latitude": 48.8531759,
      "longitude": 2.3974215
    },
    "price": {
      "regularPrice": 3.3
    }
  },
  {
    "name": "Le Grand B",
    "location": {
      "latitude": 48.87007699999999,
      "longitude": 2.3498983
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Les Pipelettes du Boulevard",
    "location": {
      "latitude": 48.8707849,
      "longitude": 2.3460594
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Le Brigadier",
    "location": {
      "latitude": 48.87760489999999,
      "longitude": 2.3321875
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Calle Loca",
    "location": {
      "latitude": 48.8834688,
      "longitude": 2.3317773
    },
    "price": {
      "regularPrice": 8
    }
  },
  {
    "name": "Le Choubichou",
    "location": {
      "latitude": 48.8634603,
      "longitude": 2.348083299999999
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "L'embouteillage",
    "location": {
      "latitude": 48.8663669,
      "longitude": 2.3713643
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "L'Adjugé",
    "location": {
      "latitude": 48.8708519,
      "longitude": 2.3486462
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Beaucour à la folie",
    "location": {
      "latitude": 48.87679809999999,
      "longitude": 2.301493
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Bistrot Jad",
    "location": {
      "latitude": 48.87040999999999,
      "longitude": 2.348495
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "La Môme",
    "location": {
      "latitude": 48.8729268,
      "longitude": 2.3794536
    },
    "price": {
      "regularPrice": 4
    }
  },
  {
    "name": "Le Re-Montant Bar",
    "location": {
      "latitude": 48.8698178,
      "longitude": 2.3943032
    },
    "price": {
      "regularPrice": 3.5
    }
  },
  {
    "name": "Nouveau Mathurin",
    "location": {
      "latitude": 48.8491651,
      "longitude": 2.4063322
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Le Saint Cyr",
    "location": {
      "latitude": 48.8595268,
      "longitude": 2.4405427
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "RPR - Le Repaire de Charonne",
    "location": {
      "latitude": 48.8547277,
      "longitude": 2.3859544
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Le Mistral - Pyrénées",
    "location": {
      "latitude": 48.8738107,
      "longitude": 2.3856918
    },
    "price": {
      "regularPrice": 6.8
    }
  },
  {
    "name": "Les Nouveaux Sauvages - Pl Réunion",
    "location": {
      "latitude": 48.855855,
      "longitude": 2.400527
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "Le Carignan",
    "location": {
      "latitude": 48.8825764,
      "longitude": 2.3413904
    },
    "price": {
      "regularPrice": 9
    }
  },
  {
    "name": "La Casa De Los Franceses",
    "location": {
      "latitude": 48.8807699,
      "longitude": 2.3132906
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Pappasito's",
    "location": {
      "latitude": 48.8842765,
      "longitude": 2.3398684
    },
    "price": {
      "regularPrice": 8
    }
  },
  {
    "name": "Occo",
    "location": {
      "latitude": 48.85345419999999,
      "longitude": 2.3386446
    },
    "price": {
      "regularPrice": 8
    }
  },
  {
    "name": "L'anecdote",
    "location": {
      "latitude": 48.8469746,
      "longitude": 2.3690061
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "Monaco",
    "location": {
      "latitude": 48.8545032,
      "longitude": 2.3728673
    },
    "price": {
      "regularPrice": 5
    }
  },
  {
    "name": "De Gaite De Coeur  DGDC",
    "location": {
      "latitude": 48.8392183,
      "longitude": 2.3234645
    },
    "price": {
      "regularPrice": 6.5
    }
  },
  {
    "name": "Le Lutin",
    "location": {
      "latitude": 48.87986129999999,
      "longitude": 2.295112199999999
    },
    "price": {
      "regularPrice": 6
    }
  },
  {
    "name": "L'Entracte Gaité",
    "location": {
      "latitude": 48.8394159,
      "longitude": 2.3231567
    },
    "price": {
      "regularPrice": 7
    }
  },
  {
    "name": "Pigallerie",
    "location": {
      "latitude": 48.8827677,
      "longitude": 2.3368673
    },
    "price": {
      "regularPrice": 4.5
    }
  }
]
"""

func loadSampleBars() -> [Bar] {
    let data = Data(sampleBarsJSON.utf8)
    let decoder = JSONDecoder()
    return (try? decoder.decode([Bar].self, from: data)) ?? []
}

// MARK: - Location Manager

class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    private var locationCallback: (() -> Void)?

    @Published var userLatitude: Double? = nil {
        didSet {
            print("📍 Latitude mise à jour : \(String(describing: userLatitude))")
        }
    }

    @Published var userLongitude: Double? = nil {
        didSet {
            print("📍 Longitude mise à jour : \(String(describing: userLongitude))")
        }
    }

    @Published var heading: Double = 0.0

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyHundredMeters
        manager.headingFilter = kCLHeadingFilterNone
        manager.requestWhenInUseAuthorization()
    }

    func requestLocationOnce(completion: @escaping () -> Void) {
        print("🛰️ Demande de localisation une fois...")
        locationCallback = completion
        manager.startUpdatingLocation()
        manager.startUpdatingHeading()
    }

    func startContinuousUpdates() {
        print("🔁 Démarrage des mises à jour continues de la localisation")
        manager.startUpdatingLocation()
        manager.startUpdatingHeading()
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let location = locations.first {
            DispatchQueue.main.async {
                self.userLatitude = location.coordinate.latitude
                self.userLongitude = location.coordinate.longitude
            }
            print("📦 Position reçue : \(location.coordinate.latitude), \(location.coordinate.longitude)")
            locationCallback?()
            locationCallback = nil
        } else {
            print("⚠️ Aucune position trouvée")
        }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateHeading newHeading: CLHeading) {
        DispatchQueue.main.async {
            self.heading = newHeading.trueHeading > 0 ? newHeading.trueHeading : newHeading.magneticHeading
        }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("❌ Erreur de localisation : \(error.localizedDescription)")
    }
}

// MARK: - Content View

struct ContentView: View {
    @State private var showChoiceView = false
    @StateObject private var locationManager = LocationManager()

    var body: some View {
        NavigationStack {
            ZStack {
                NavigationLink(
                    destination:
                        (locationManager.userLatitude != nil && locationManager.userLongitude != nil)
                        ? AnyView(
                            ChoiceView(
                                userLatitude: locationManager.userLatitude!,
                                userLongitude: locationManager.userLongitude!,
                                userHeading: locationManager.heading,
                                locationManager: locationManager
                            )
                          )
                        : AnyView(Text("Erreur : coordonnées manquantes")),
                    isActive: $showChoiceView
                ) {
                    EmptyView()
                }
                .frame(width: 0, height: 0)
                .opacity(0)

                Button(action: {
                    print("🔘 Bouton cliqué - Initialisation de la localisation")
                    locationManager.requestLocationOnce {
                        print("✅ Localisation récupérée, navigation en cours...")
                        showChoiceView = true
                    }
                }) {
                    Image(systemName: "takeoutbag.and.cup.and.straw.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                        .padding()
                }
            }
        }
    }
}

struct ChoiceView: View {
    let bars = loadSampleBars()
    let userLatitude: Double
    let userLongitude: Double
    let userHeading: Double
    let locationManager: LocationManager

    @State private var closestDistance: Int = 0

    func distance(from: CLLocationCoordinate2D, to: CLLocationCoordinate2D) -> CLLocationDistance {
        let loc1 = CLLocation(latitude: from.latitude, longitude: from.longitude)
        let loc2 = CLLocation(latitude: to.latitude, longitude: to.longitude)
        return loc1.distance(from: loc2)
    }

    func bearing(from: CLLocationCoordinate2D, to: CLLocationCoordinate2D) -> Double {
        let lat1 = from.latitude * .pi / 180
        let lon1 = from.longitude * .pi / 180
        let lat2 = to.latitude * .pi / 180
        let lon2 = to.longitude * .pi / 180

        let y = sin(lon2 - lon1) * cos(lat2)
        let x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(lon2 - lon1)
        let bearing = atan2(y, x)

        return (bearing * 180 / .pi + 360).truncatingRemainder(dividingBy: 360)
    }

    @State private var closestBar: Bar? = nil      // pure closest bar (no price filter)
    @State private var closestBarWithPriceFilter: Bar? = nil  // closest bar with price ≤ 4€
    @State private var cheapestBar: Bar? = nil
    @State private var selectedBar: Bar? = nil
    @State private var selectionMode: String = ""  // start with no selection

    var body: some View {
        GeometryReader { geo in
            ZStack {
                VStack {
                    if let selectedBar = selectedBar {
                        Text(selectedBar.name)
                            .font(.caption)
                            .bold()

                        let dist = Int(distance(
                            from: CLLocationCoordinate2D(latitude: userLatitude, longitude: userLongitude),
                            to: CLLocationCoordinate2D(latitude: selectedBar.location.latitude, longitude: selectedBar.location.longitude)
                        ))

                        let angle = bearing(
                            from: CLLocationCoordinate2D(latitude: userLatitude, longitude: userLongitude),
                            to: CLLocationCoordinate2D(latitude: selectedBar.location.latitude, longitude: selectedBar.location.longitude)
                        ) - userHeading

                        ZStack {
                            Circle()
                                .fill(Color.brown.opacity(0.2))
                                .frame(width: 100, height: 100)

                            VStack {
                                Text("\(selectedBar.price.regularPrice, specifier: "%.1f")€")
                                    .font(.title2)
                                    .foregroundColor(.brown)
                                Text("\(dist)m")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }

                            let maxDistance: Double = 1000.0
                            let normalized = min(Double(dist) / maxDistance, 1.0)
                            let red = 1.0
                            let green = normalized
                            let color = Color(red: red, green: green, blue: 0)

                            Circle()
                                .fill(color)
                                .frame(width: 10, height: 10)
                                .offset(y: -50)
                                .rotationEffect(.degrees(angle))
                        }
                        .padding(.bottom, 20)
                    }
                }

                HStack {
                    Button(action: {
                        selectedBar = cheapestBar
                        selectionMode = "cheapest"
                    }) {
                        Image(systemName: "eurosign.bank.building")
                            .resizable()
                            .frame(width: 20, height: 20)
                            .padding(10)
                            .foregroundColor(selectionMode == "cheapest" ? .black : .white)
                            .background(selectionMode == "cheapest" ? Color.white : Color.black)
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)
                    .padding(.leading, 10)

                    Spacer()

                    Button(action: {
                        selectedBar = closestBar
                        selectionMode = "closest"
                    }) {
                        Image(systemName: "figure.walk")
                            .resizable()
                            .frame(width: 20, height: 20)
                            .padding(10)
                            .foregroundColor(selectionMode == "closest" ? .black : .white)
                            .background(selectionMode == "closest" ? Color.white : Color.black)
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)
                    .padding(.trailing, 10)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
            }
            .onAppear {
                locationManager.startContinuousUpdates()

                Timer.scheduledTimer(withTimeInterval: 5.0, repeats: true) { _ in
                    print("🕒 [Timer] Position actuelle: lat=\(locationManager.userLatitude ?? 0), lon=\(locationManager.userLongitude ?? 0)")
                }

                // Calculate bars
                let closest = bars.min(by: {
                    distance(
                        from: CLLocationCoordinate2D(latitude: userLatitude, longitude: userLongitude),
                        to: CLLocationCoordinate2D(latitude: $0.location.latitude, longitude: $0.location.longitude)
                    ) <
                    distance(
                        from: CLLocationCoordinate2D(latitude: userLatitude, longitude: userLongitude),
                        to: CLLocationCoordinate2D(latitude: $1.location.latitude, longitude: $1.location.longitude)
                    )
                })

                let closestWithPriceFilter = bars
                    .filter { $0.price.regularPrice <= 4.0 }
                    .min(by: {
                        distance(
                            from: CLLocationCoordinate2D(latitude: userLatitude, longitude: userLongitude),
                            to: CLLocationCoordinate2D(latitude: $0.location.latitude, longitude: $0.location.longitude)
                        ) <
                        distance(
                            from: CLLocationCoordinate2D(latitude: userLatitude, longitude: userLongitude),
                            to: CLLocationCoordinate2D(latitude: $1.location.latitude, longitude: $1.location.longitude)
                        )
                    })

                let cheapest = bars.sorted(by: { $0.price.regularPrice < $1.price.regularPrice }).first

                closestBar = closest
                closestBarWithPriceFilter = closestWithPriceFilter
                cheapestBar = cheapest

                // Show closest with price filter by default but no button selected
                if let firstChoice = closestWithPriceFilter {
                    selectedBar = firstChoice
                } else {
                    selectedBar = closest
                }
                selectionMode = ""  // NO selection highlight at start
            }
        }
    }

    func updateDistance(to bar: Bar) {
        let dist = distance(
            from: CLLocationCoordinate2D(latitude: userLatitude, longitude: userLongitude),
            to: CLLocationCoordinate2D(latitude: bar.location.latitude, longitude: bar.location.longitude)
        )
        closestDistance = Int(dist)
        print("📏 Distance mise à jour : \(closestDistance)m")
    }
}


#if DEBUG
#Preview {
    ContentView()
}
#endif
