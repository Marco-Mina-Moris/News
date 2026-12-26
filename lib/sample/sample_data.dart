import 'package:flutter/material.dart';

import '../model/NewsResponse.dart';
import '../model/SourceResponse.dart';

/// Demo builds show invented articles and never call the news API:
/// `flutter build web --dart-define=SAMPLE_DATA=true`
const bool useSampleData = bool.fromEnvironment('SAMPLE_DATA');

/// Every town, outlet, writer and headline below is made up.
class SampleData {
  SampleData._();

  static SourceResponse sources(String categoryId) => SourceResponse(
        status: 'ok',
        sources: [
          for (final source in _sources)
            if (source.category == categoryId)
              Source(
                id: source.id,
                name: source.name,
                description: 'Sample source',
                category: source.category,
                language: 'en',
              ),
        ],
      );

  /// Times count back from now, so the list always looks recent.
  static NewsResponse articles(String sourceId) {
    final source = _sources.firstWhere((s) => s.id == sourceId);
    final now = DateTime.now().toUtc();
    return NewsResponse(
      status: 'ok',
      totalResults: source.articles.length,
      articles: [
        for (final (index, article) in source.articles.indexed)
          News(
            source: Source(id: source.id, name: source.name),
            author: source.authors[index % source.authors.length],
            title: article.title,
            urlToImage: '$sourceId/$index',
            publishedAt: _timestamp(
                now.subtract(Duration(minutes: 47 + index * 193))),
          ),
      ],
    );
  }

  /// Picture for an article, looked up by the reference stored in its `urlToImage`.
  static ({IconData icon, List<Color> colors}) picture(String reference) {
    final [sourceId, index] = reference.split('/');
    final source = _sources.firstWhere((s) => s.id == sourceId);
    return (
      icon: source.articles[int.parse(index)].icon,
      colors: _categoryColors[source.category]!,
    );
  }

  /// Same format as the news API, for example 2026-01-31T18:30:09Z.
  static String _timestamp(DateTime time) =>
      '${time.toIso8601String().split('.').first}Z';
}

typedef _Article = ({String title, IconData icon});

class _SampleSource {
  final String id;
  final String category;
  final String name;
  final List<String> authors;
  final List<_Article> articles;

  const _SampleSource(
      this.id, this.category, this.name, this.authors, this.articles);
}

const _categoryColors = <String, List<Color>>{
  'general': [Color(0xFF1E3A5F), Color(0xFF4F83B6)],
  'business': [Color(0xFF14532D), Color(0xFF3F9A63)],
  'sports': [Color(0xFF7C2D12), Color(0xFFD9733A)],
  'health': [Color(0xFF134E4A), Color(0xFF35A096)],
  'entertainment': [Color(0xFF581C87), Color(0xFFA45BCB)],
  'technology': [Color(0xFF312E81), Color(0xFF6B6FD6)],
  'science': [Color(0xFF172554), Color(0xFF3E6AC4)],
};

const _sources = <_SampleSource>[
  // General
  _SampleSource('marrowby-courier', 'general', 'Marrowby Courier', [
    'Nell Ashgrove',
    'Tobin Marl'
  ], [
    (
      title: 'Marrowby reopens its old clock tower after a two-year repair',
      icon: Icons.schedule
    ),
    (
      title: 'Night ferry returns to Port Ellery with a new timetable',
      icon: Icons.directions_boat
    ),
    (
      title: 'Volunteers plant 400 trees along the Fennick canal path',
      icon: Icons.park
    ),
    (
      title: 'Town library extends its opening hours for the winter',
      icon: Icons.local_library
    ),
  ]),
  _SampleSource('quillhaven-post', 'general', 'The Quillhaven Post', [
    'Ivo Penhallow',
    'Sana Dellwick'
  ], [
    (
      title: 'Quillhaven votes to turn an empty depot into a covered market',
      icon: Icons.storefront
    ),
    (
      title: 'New footbridge links both sides of the river by spring',
      icon: Icons.architecture
    ),
    (
      title: 'Bakers from five towns share one very long table',
      icon: Icons.bakery_dining
    ),
    (
      title: 'School band wins a place at the lantern parade',
      icon: Icons.music_note
    ),
  ]),
  _SampleSource('port-ellery-daily', 'general', 'Port Ellery Daily', [
    'Corin Vale',
    'Maud Tressick'
  ], [
    (
      title: 'Harbour lights switch to solar power along the east pier',
      icon: Icons.light
    ),
    (
      title: 'Lost parcel arrives in Port Ellery eleven years late',
      icon: Icons.local_post_office
    ),
    (
      title: 'Residents name the new snowplough after a local cat',
      icon: Icons.ac_unit
    ),
    (
      title: 'Tram line four gets quieter wheels and warmer seats',
      icon: Icons.tram
    ),
  ]),

  // Business
  _SampleSource('fennick-ledger', 'business', 'Fennick Ledger', [
    'Ottilie Brandreth',
    'Rafe Sunderby'
  ], [
    (
      title: 'Fennick umbrella maker doubles its workshop after a wet year',
      icon: Icons.umbrella
    ),
    (
      title: 'Small shops on Tallow Street agree to share one delivery van',
      icon: Icons.local_shipping
    ),
    (
      title: 'Family bakery hands its keys to the third generation',
      icon: Icons.bakery_dining
    ),
    (
      title: 'Local savings club reaches its thousandth member',
      icon: Icons.savings
    ),
  ]),
  _SampleSource('tansy-bay-trade', 'business', 'Tansy Bay Trade', [
    'Linus Garrowby',
    'Petra Holm-Achar'
  ], [
    (
      title: 'Tansy Bay boatyard takes on twelve new apprentices',
      icon: Icons.sailing
    ),
    (
      title: 'Weekend market adds forty stalls for the holiday season',
      icon: Icons.storefront
    ),
    (
      title: 'Old cannery reopens as offices for small companies',
      icon: Icons.business
    ),
    (
      title: 'Honey cooperative reports its best harvest so far',
      icon: Icons.hive
    ),
  ]),
  _SampleSource('brindle-market-notes', 'business', 'Brindle Market Notes', [
    'Edda Crossley-Finn',
    'Jory Malkin'
  ], [
    (
      title: 'Brindle Cross furniture makers team up on a shared showroom',
      icon: Icons.chair
    ),
    (
      title: 'Repair cafe turns into a full-time business',
      icon: Icons.build
    ),
    (
      title: 'Paper mill swaps its old boilers for heat pumps',
      icon: Icons.factory
    ),
    (
      title: 'Flower growers try a subscription box and sell out in a day',
      icon: Icons.local_florist
    ),
  ]),

  // Sports
  _SampleSource('marrowby-touchline', 'sports', 'Marrowby Touchline', [
    'Dara Winslade',
    'Kit Oversby'
  ], [
    (
      title: 'Marrowby Rovers win the canal derby with a last-minute header',
      icon: Icons.sports_soccer
    ),
    (
      title: 'Teenage goalkeeper saves three penalties on her debut',
      icon: Icons.sports_handball
    ),
    (
      title: 'Hill runners finish the Fennick Loop in thick fog',
      icon: Icons.directions_run
    ),
    (
      title: 'Rowing club launches a boat built by its own members',
      icon: Icons.rowing
    ),
  ]),
  _SampleSource('ellery-sports-desk', 'sports', 'Ellery Sports Desk', [
    'Bram Tolliver',
    'Yara Pennock'
  ], [
    (
      title: 'Ellery Gulls reach their first basketball final',
      icon: Icons.sports_basketball
    ),
    (
      title: 'Harbour swim draws a record 900 entries',
      icon: Icons.pool
    ),
    (
      title: 'Cyclists test a new climb for the Three Towns Tour',
      icon: Icons.directions_bike
    ),
    (
      title: 'Tennis club opens its courts for free on Sundays',
      icon: Icons.sports_tennis
    ),
  ]),
  _SampleSource('fennick-finish-line', 'sports', 'Fennick Finish Line', [
    'Hollis Reeve-Aldous',
    'Minna Starkweather'
  ], [
    (
      title: 'Fennick skaters set a new club record in the relay',
      icon: Icons.ice_skating
    ),
    (
      title: 'Volleyball league grows to sixteen teams',
      icon: Icons.sports_volleyball
    ),
    (
      title: 'Veteran coach steps down after thirty seasons',
      icon: Icons.sports
    ),
    (
      title: 'Snow delays the opening ski race by one week',
      icon: Icons.downhill_skiing
    ),
  ]),

  // Health
  _SampleSource('quillhaven-wellbeing', 'health', 'Quillhaven Wellbeing', [
    'Amabel Thorne',
    'Joss Merriden'
  ], [
    (
      title: 'Quillhaven clinic opens a garden for patients and visitors',
      icon: Icons.local_florist
    ),
    (
      title: 'Lunchtime walking groups spread to six more towns',
      icon: Icons.directions_walk
    ),
    (
      title: 'School kitchen lets pupils plan the weekly menu',
      icon: Icons.restaurant
    ),
    (
      title: 'Community hall starts a free stretching class at sunrise',
      icon: Icons.self_improvement
    ),
  ]),
  _SampleSource('osterfenn-health-page', 'health', 'Osterfenn Health Page', [
    'Wren Castellow',
    'Idris Hallam-Poe'
  ], [
    (
      title: 'Osterfenn hospital welcomes its first therapy dog',
      icon: Icons.pets
    ),
    (
      title: 'Mobile clinic adds three villages to its route',
      icon: Icons.airport_shuttle
    ),
    (
      title: 'Volunteers knit 200 blankets for the children\'s ward',
      icon: Icons.volunteer_activism
    ),
    (
      title: 'New cycle lane passes both the school and the surgery',
      icon: Icons.directions_bike
    ),
  ]),
  _SampleSource('brindle-care-notes', 'health', 'Brindle Care Notes', [
    'Tamsin Orrell',
    'Felix Underhay'
  ], [
    (
      title: 'Brindle Cross nurses redesign their own break room',
      icon: Icons.local_cafe
    ),
    (
      title: 'Phone line for lonely residents marks its first year',
      icon: Icons.phone_in_talk
    ),
    (
      title: 'Allotment club shares its harvest with the care home',
      icon: Icons.eco
    ),
    (
      title: 'Indoor pool adds quiet hours for nervous swimmers',
      icon: Icons.pool
    ),
  ]),

  // Entertainment
  _SampleSource('tansy-bay-stage', 'entertainment', 'Tansy Bay Stage', [
    'Lorcan Whitby-Rao',
    'Greta Fossdyke'
  ], [
    (
      title: 'Tansy Bay theatre stages a comedy set entirely in a lift',
      icon: Icons.theater_comedy
    ),
    (
      title: 'Street choir fills the square on the longest night',
      icon: Icons.mic
    ),
    (
      title: 'Puppet festival returns with a dragon as long as a bus',
      icon: Icons.celebration
    ),
    (
      title: 'Local band records its album inside a lighthouse',
      icon: Icons.album
    ),
  ]),
  _SampleSource('ellery-spotlight', 'entertainment', 'Ellery Spotlight', [
    'Odette Marchbanks',
    'Silas Quenby'
  ], [
    (
      title: 'Pier cinema shows silent films with a live piano',
      icon: Icons.piano
    ),
    (
      title: 'Painter covers the harbour wall with a kilometre of whales',
      icon: Icons.brush
    ),
    (
      title: 'Radio drama about a missing teapot gets a second season',
      icon: Icons.radio
    ),
    (
      title: 'Dance school prepares its biggest winter show yet',
      icon: Icons.nightlife
    ),
  ]),
  _SampleSource('fennick-film-diary', 'entertainment', 'Fennick Film Diary', [
    'Cleo Harkaway',
    'Dov Lindqvist-Bray'
  ], [
    (
      title: 'First film shot in Fennick opens to a full house',
      icon: Icons.movie
    ),
    (
      title: 'Animators spend a year on one snowstorm',
      icon: Icons.animation
    ),
    (
      title: 'Festival jury picks a story about two rival bakeries',
      icon: Icons.emoji_events
    ),
    (
      title: 'Costume archive opens its doors for one weekend',
      icon: Icons.checkroom
    ),
  ]),

  // Technology
  _SampleSource('osterfenn-circuit', 'technology', 'Osterfenn Circuit', [
    'Pia Novak-Thistle',
    'Gus Farrowdale'
  ], [
    (
      title: 'Osterfenn students build a robot that waters the park',
      icon: Icons.smart_toy
    ),
    (
      title: 'Bus stops get screens that can be read in full sunlight',
      icon: Icons.directions_bus
    ),
    (
      title: 'Old phones become weather sensors on forty rooftops',
      icon: Icons.phone_android
    ),
    (
      title: 'Village runs its street lights from a single battery',
      icon: Icons.battery_charging_full
    ),
  ]),
  _SampleSource('quillhaven-byte', 'technology', 'Quillhaven Byte', [
    'Rosalind Achterby',
    'Milo Tennick'
  ], [
    (
      title: 'Quillhaven coders map every bench in town',
      icon: Icons.map
    ),
    (
      title: 'Free evening course teaches app building to beginners',
      icon: Icons.laptop
    ),
    (
      title: 'Library lends out 3D printers for the weekend',
      icon: Icons.print
    ),
    (
      title: 'A quieter drone carries post to the lighthouse',
      icon: Icons.flight
    ),
  ]),
  _SampleSource('marrowby-gadget', 'technology', 'Marrowby Gadget', [
    'Anselm Dray',
    'Bettina Coldwell-Ng'
  ], [
    (
      title: 'Marrowby inventor shows a kettle that never boils over',
      icon: Icons.coffee_maker
    ),
    (
      title: 'Repair shop gives forty old radios a second life',
      icon: Icons.radio
    ),
    (
      title: 'Smart bird box counts its visitors and sends a daily note',
      icon: Icons.flutter_dash
    ),
    (
      title: 'Games club builds an arcade machine from scrap wood',
      icon: Icons.sports_esports
    ),
  ]),

  // Science
  _SampleSource('ellery-observatory', 'science', 'Ellery Observatory News', [
    'Thea Lockridge',
    'Emrys Vandeleur'
  ], [
    (
      title: 'Ellery observatory opens its dome to the public on Fridays',
      icon: Icons.nights_stay
    ),
    (
      title: 'Pupils launch a balloon and photograph the edge of the sky',
      icon: Icons.cloud
    ),
    (
      title: 'New telescope mirror arrives after a very slow road trip',
      icon: Icons.local_shipping
    ),
    (
      title: 'Stargazers ask the town to dim its lights for one night',
      icon: Icons.lightbulb
    ),
  ]),
  _SampleSource('brindle-field-notes', 'science', 'Brindle Field Notes', [
    'Hester Quarmby',
    'Anton Birchall-Dey'
  ], [
    (
      title: 'Brindle Cross walkers record 60 kinds of moss in one wood',
      icon: Icons.forest
    ),
    (
      title: 'Beekeepers and schools share one giant hive diary',
      icon: Icons.hive
    ),
    (
      title: 'Hedgehog tunnel under the ring road gets its first guests',
      icon: Icons.pets
    ),
    (
      title: 'Museum rebuilds a mammoth skeleton, one bone a day',
      icon: Icons.museum
    ),
  ]),
  _SampleSource('tansy-tidepool', 'science', 'Tansy Tidepool', [
    'Marisol Eddowes',
    'Finn Castlereagh-Ito'
  ], [
    (
      title: 'Divers plant a seagrass meadow in Tansy Bay',
      icon: Icons.scuba_diving
    ),
    (
      title: 'Tide clock on the pier predicts the week ahead',
      icon: Icons.waves
    ),
    (
      title: 'Volunteers count seals from a converted ice cream van',
      icon: Icons.icecream
    ),
    (
      title: 'Marine lab invites visitors to name its new octopus',
      icon: Icons.water
    ),
  ]),
];
