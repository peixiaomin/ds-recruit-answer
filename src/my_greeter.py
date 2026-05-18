from datetime import datetime


class MyGreeter:
    """根据当前系统时间返回对应的问候语。"""

    def greeting(self) -> str:
        """
        返回基于当前小时的问候字符串：
        - 6:00 ~ 11:59  → "Good morning"
        - 12:00 ~ 17:59 → "Good afternoon"
        - 18:00 ~ 5:59  → "Good evening"
        """
        hour = datetime.now().hour

        if 6 <= hour < 12:
            return "Good morning"
        if 12 <= hour < 18:
            return "Good afternoon"
        return "Good evening"
