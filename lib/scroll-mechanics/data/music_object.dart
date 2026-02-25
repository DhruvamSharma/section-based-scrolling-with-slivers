class MusicObject {
  const MusicObject({
    required this.coverArt,
    required this.songName,
    required this.artistName,
    required this.listeners,
  });
  final String coverArt;
  final String songName;
  final String artistName;
  final int listeners;
}

const kMusicObjects = [
  MusicObject(
    coverArt: 'https://i.ytimg.com/vi/u2ah9tWTkmk/maxresdefault.jpg',
    songName: 'Ordinary',
    artistName: 'Alex Warren',
    listeners: 64572,
  ),

  MusicObject(
    coverArt: 'https://i.ytimg.com/vi/JQbjS0_ZfJ0/maxresdefault.jpg',
    songName: 'All the stars',
    artistName: 'Kendrick Lamar',
    listeners: 897346,
  ),

  MusicObject(
    coverArt:
        'https://images.genius.com/66f08db4c1d9d323ab441ab6c04a034a.1000x1000x1.png',
    songName: 'DtMF',
    artistName: 'Bad Bunny',
    listeners: 764573,
  ),

  MusicObject(
    coverArt: 'https://i.ytimg.com/vi/YQHsXMglC9A/maxresdefault.jpg',
    songName: 'Hello',
    artistName: 'Adele',
    listeners: 43343,
  ),

  MusicObject(
    coverArt:
        'https://c.saavncdn.com/336/DECIDE-English-2022-20221205093021-500x500.jpg',
    songName: 'End of beginning',
    artistName: 'Djo',
    listeners: 78658,
  ),

  MusicObject(
    coverArt: 'https://i.ytimg.com/vi/Oa_RSwwpPaA/maxresdefault.jpg',
    songName: 'Beautiful Things',
    artistName: 'Benson Boone',
    listeners: 234234,
  ),

  MusicObject(
    coverArt: 'https://i.ytimg.com/vi/oEeet9t--tI/maxresdefault.jpg',
    songName: 'Hey there Delilah',
    artistName: 'Plain White T',
    listeners: 876543,
  ),

  MusicObject(
    coverArt: 'https://i.ytimg.com/vi/A_MjCqQoLLA/maxresdefault.jpg',
    songName: 'Hey Jude',
    artistName: 'The Beatles',
    listeners: 987654,
  ),
];
