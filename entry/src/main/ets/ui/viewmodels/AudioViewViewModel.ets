import { SongModel } from '../../core/models/SongModel';
import { AudioService } from '../../core/services/AudioService';
import { BaseViewModel } from '../../core/services/BaseViewModel';
import { vibrator } from '@kit.SensorServiceKit';
import { BusinessError } from '@kit.BasicServicesKit';

@ObservedV2
export class AudioViewViewModel extends BaseViewModel {
  @Trace isInited: boolean = false;
  audioService: AudioService = AudioService.getInstance();


  constructor() {
    super();
    this.initVm();
  }

  initVm() {
    this.isInited = true;
  }

  setVolume(volume: number) {
    this.audioService.setVolume(volume);
  }

  triggerVibration() {
    try {
      vibrator.startVibration({
        type: 'time',
        duration: 50,
      }, {
        id: 0,
        usage: 'touch'
      }, (error: BusinessError) => {
        if (error) {
          console.error(`Failed to start vibration. Code: ${error.code}, message: ${error.message}`);
        }
      });
    } catch (error) {
      console.error(`Vibration error: ${JSON.stringify(error)}`);
    }
  }

  async startAudio(songModel: SongModel) {
    this.triggerVibration();
    await this.audioService.playEmbeddedMp3(songModel.songPath);
  }

  stopAudio() {
    this.triggerVibration();
    this.audioService.pause();
  }

  nextSong() {
    this.triggerVibration();
    const currentIndex = this.songList.indexOf(this.audioService.currentSong);
    if (currentIndex < this.songList.length - 1) {
      this.audioService.release();
      this.audioService.currentSong = this.songList[currentIndex + 1];
      this.audioService.playEmbeddedMp3(this.songList[currentIndex + 1].songPath);
    }
    console.info(this.audioService.currentSong.songName)
  }

  previousSong() {
    this.triggerVibration();
    const currentIndex = this.songList.indexOf(this.audioService.currentSong);
    if (currentIndex > 0) {
      this.audioService.release();
      this.audioService.currentSong = this.songList[currentIndex - 1];
      this.audioService.playEmbeddedMp3(this.songList[currentIndex - 1].songPath);
    }
  }
}
