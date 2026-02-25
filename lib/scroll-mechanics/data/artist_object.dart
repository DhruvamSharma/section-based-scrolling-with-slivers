class ArtistObject {
  const ArtistObject({
    required this.name,
    required this.image,
    required this.followers,
  });
  final String name;
  final String image;
  final int followers;
}

const kArtistObjects = [
  ArtistObject(
    name: 'Taylor Swift',
    image:
        'https://imageio.forbes.com/specials-images/imageserve/646e6affb9a2a85595a62c39/0x0.jpg?format=jpg&crop=1573,1574,x239,y256,safe&height=416&width=416&fit=bounds',
    followers: 65456878,
  ),
  ArtistObject(
    name: 'Bad Bunny',
    image:
        'https://i.guim.co.uk/img/media/c2cf46f33a1dd3927bfe8d00b46b9ce296b2eadc/0_723_3047_1827/master/3047.jpg?width=1200&height=1200&quality=85&auto=format&fit=crop&s=06ce549e63472ac341a311dcc180dae0',
    followers: 397900,
  ),
  ArtistObject(
    name: 'The Weeknd',
    image:
        'https://www.rollingstone.com/wp-content/uploads/2020/11/The-Weeknd-blue-Pari-Dukovic.jpg',
    followers: 767545,
  ),
  ArtistObject(
    name: 'Kendrik Lamar',
    image: 'https://naras.a.bigcontent.io/v1/static/MI0004224402-MN0002709646',
    followers: 968748,
  ),
  ArtistObject(
    name: 'Billie Eilish',
    image:
        'https://assets.vogue.in/photos/609bc43f330168cc92114390/2:3/w_2560%2Cc_limit/Billie-Eilish-Happier-Than-Ever.jpeg',
    followers: 238908,
  ),
  ArtistObject(
    name: 'Dua Lipa',
    image:
        'https://hips.hearstapps.com/hmg-prod/images/dua-lipa-is-seen-backstage-at-the-2024-rock-roll-hall-of-news-photo-1738345557.pjpeg?crop=1xw:0.43158xh;0,0.0295xh',
    followers: 78638,
  ),
  ArtistObject(
    name: 'Ariana Grande',
    image:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTGZvO3npETG1cEILdfn3bTklnHwCgNlD7UTA&s',
    followers: 956256,
  ),
  ArtistObject(
    name: 'Justin Bieber',
    image:
        'https://www.hollywoodreporter.com/wp-content/uploads/2012/03/justin-bieber-pr-2012-l.jpg?w=1440&h=810&crop=1',
    followers: 765765,
  ),
];
