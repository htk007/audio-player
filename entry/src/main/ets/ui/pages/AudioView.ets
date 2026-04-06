import { AudioStatus } from '../../core/services/AudioService';
import { AudioViewViewModel } from '../viewmodels/AudioViewViewModel';

@Component
export struct AudioView {
  audioVM = new AudioViewViewModel();
  @Consume('pathStack') pathStack: NavPathStack;
  private currentVolume: number = 1.0;

  aboutToAppear(): void {
    this.audioVM.initVm();
    // Default system volume to 1.0 or user setting
    this.audioVM.setVolume(this.currentVolume);
  }

  build() {
    NavDestination() {
      Column() {
        Column() {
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
          Row() {
            Image($r('app.media.previous'))
              .width(40)
              .height(40)
              .fillColor(Color.White)
              .margin({ right: 20 })
              .onClick(() => {
                this.audioVM.previousSong();

              });

            Image($r(this.audioVM.audioService.audioStatus === AudioStatus.Playing ? 'app.media.pause' :
              'app.media.start'))
              .width(50)
              .height(50)
              .fillColor(Color.White)
              .onClick(async () => {
                if (this.audioVM.audioService.audioStatus !== AudioStatus.Playing) {
                  await this.audioVM.startAudio(this.audioVM.audioService.currentSong);

                } else {
                  this.audioVM.stopAudio();

                }
              });

            Image($r('app.media.next'))
              .width(40)
              .height(40)
              .fillColor(Color.White)
              .margin({ left: 20 })
              .onClick(() => {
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
      .backgroundColor(Color.Black)
      .gesture(
        GestureGroup(GestureMode.Exclusive,
          PanGesture({ direction: PanDirection.Horizontal })
            .onActionEnd((event: GestureEvent) => {
              if (event.offsetX > 50) {
                // Swipe Right -> Previous Song
                this.audioVM.previousSong();
              } else if (event.offsetX < -50) {
                // Swipe Left -> Next Song
                this.audioVM.nextSong();
              }
            }),
          PanGesture({ direction: PanDirection.Vertical })
            .onActionUpdate((event: GestureEvent) => {
              // Calculate volume delta based on vertical offset.
              // Swipe up (negative offsetY) increases volume, swipe down (positive) decreases.
              // We divide by 200 to scale the swipe distance to a [0.0, 1.0] volume range smoothly.
              let delta = -event.offsetY / 200.0;
              let newVolume = Math.min(Math.max(this.currentVolume + delta, 0.0), 1.0);

              // Apply volume continuously during swipe
              this.audioVM.setVolume(newVolume);
            })
            .onActionEnd((event: GestureEvent) => {
              // Finalize volume adjustment and save it for the next gesture
              let delta = -event.offsetY / 200.0;
              this.currentVolume = Math.min(Math.max(this.currentVolume + delta, 0.0), 1.0);
              this.audioVM.setVolume(this.currentVolume);
            })
        )
      );
    }
    .hideTitleBar(true)
    .hideBackButton(true)
  }
}
