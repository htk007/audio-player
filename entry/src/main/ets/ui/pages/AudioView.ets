import { AudioStatus } from '../../core/services/AudioService';
import { HapticService } from '../../core/services/HapticService';
import { AudioViewViewModel } from '../viewmodels/AudioViewViewModel';

@Component
export struct AudioView {
  audioVM = new AudioViewViewModel();
  @Consume('pathStack') pathStack: NavPathStack;

  aboutToAppear(): void {
    this.audioVM.initVm();
  }

  build() {
    NavDestination() {
      Column() {
        Column() {
          // Favorite Button
          Image($r(this.audioVM.audioService.currentSong.isFavorite ? 'app.media.filled_fav' : 'app.media.fav'))
            .width(48)
            .height(48)
            .fillColor(Color.White)
            .margin({ bottom: 8 })
            .onClick(() => {
              HapticService.triggerVibration();
              this.audioVM.toggleFavorite();
            })

          //Author
          Text(this.audioVM.audioService.currentSong.songName)
            .id(`txtItem${this.audioVM.audioService.currentSong.songAuthor}`)
            .fontSize($r('app.float.song_font_size'))
            .fontWeight(FontWeight.Bold)
            .fontColor(Color.White)
            .alignRules({
              center: { anchor: '__container__', align: VerticalAlign.Center },
              middle: { anchor: '__container__', align: HorizontalAlign.Center }
            })
            .onClick(() => {
              console.info(JSON.stringify(this.audioVM.audioService.currentSong));
            })
            .margin({ top: 10 });

          //Song
          Text(this.audioVM.audioService.currentSong.songAuthor)
            .id(`txtItem${this.audioVM.audioService.currentSong.songAuthor}`)
            .fontSize($r('app.float.song_font_size'))
            .fontWeight(FontWeight.Normal)
            .fontColor(Color.White)
            .alignRules({
              center: { anchor: '__container__', align: VerticalAlign.Center },
              middle: { anchor: '__container__', align: HorizontalAlign.Center }
            })
            .onClick(() => {
              console.info(JSON.stringify(this.audioVM.audioService.currentSong));
            })
            .margin({ top: 4, bottom: 10 });
        }.flexGrow(1).justifyContent(FlexAlign.End)


        Column() {
          // Fix Design Violations: Minimum 48vp touch targets
          Row() {
            Image($r('app.media.previous'))
              .width(48)
              .height(48)
              .fillColor(Color.White)
              .margin({ right: 16 })
              .onClick(() => {
                HapticService.triggerVibration();
                this.audioVM.previousSong();

              });

            Image($r(this.audioVM.audioService.audioStatus === AudioStatus.Playing ? 'app.media.pause' :
              'app.media.start'))
              .width(64)
              .height(64)
              .fillColor(Color.White)
              .onClick(async () => {
                HapticService.triggerVibration();
                if (this.audioVM.audioService.audioStatus !== AudioStatus.Playing) {
                  await this.audioVM.startAudio(this.audioVM.audioService.currentSong);

                } else {
                  this.audioVM.stopAudio();

                }
              });

            Image($r('app.media.next'))
              .width(48)
              .height(48)
              .fillColor(Color.White)
              .margin({ left: 16 })
              .onClick(() => {
                HapticService.triggerVibration();
                this.audioVM.nextSong();
              });
          }
          .width('100%')
          .justifyContent(FlexAlign.Center)
          .alignItems(VerticalAlign.Center);
        }.flexGrow(1)
        .justifyContent(FlexAlign.Start)

      }
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .height('100%')
      .width('100%')
      .backgroundColor(Color.Black);
    }
    .hideTitleBar(true)
    .hideBackButton(true)
  }
}
