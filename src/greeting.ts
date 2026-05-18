/**
 * MyGreeter 会根据当前系统时间返回对应的问候语。
 * - 6:00 ~ 11:59  → "Good morning"
 * - 12:00 ~ 17:59 → "Good afternoon"
 * - 18:00 ~ 5:59  → "Good evening"
 */
export class MyGreeter {
  /**
   * 返回基于当前小时的问候字符串。
   */
  greeting(): string {
    const hour = new Date().getHours();

    if (hour >= 6 && hour < 12) {
      return "Good morning";
    }
    if (hour >= 12 && hour < 18) {
      return "Good afternoon";
    }
    return "Good evening";
  }
}
