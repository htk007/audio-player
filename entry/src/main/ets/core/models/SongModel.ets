@ObservedV2
export class SongModel {
  @Trace public songName: string;
  @Trace public songAuthor: string;
  @Trace public isFavorite: boolean;
  @Trace public songPath: string;

  constructor(songName: string, songAuthor: string, songPath: string, isFavorite: boolean = false) {
    this.songName = songName;
    this.songAuthor = songAuthor;
    this.isFavorite = isFavorite;
    this.songPath = songPath;
  }

  static empty() {
    return new SongModel('', '', '')
  }
}