import { vibrator } from '@kit.SensorServiceKit';

export class HapticService {
  /**
   * Triggers a short vibration for haptic feedback.
   */
  static async triggerVibration() {
    try {
      await vibrator.startVibration({
        type: 'time',
        duration: 50 // 50ms short haptic feedback
      }, {
        id: 0,
        usage: 'touch'
      });
    } catch (error) {
      let e = error as Error;
      console.error(`Failed to start vibration. message: ${e.message}`);
    }
  }
}
