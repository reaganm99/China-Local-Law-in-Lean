import Std

/- 《福州市消防条例》
福州市人民代表大会常务委员会 · 索引公布日 2024-12-06，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
-/

namespace LocalLaw.«福建省».«福州市».«福州市消防条例»

/- 原文
第二十四条　在建筑物二层以上设有应急逃生窗口的，鼓励配备逃生绳、逃生缓降器、逃生梯等辅助疏散逃生器材。
-/

/- 楼层和应急窗口条件。建筑二层以上设应急逃生窗口的，鼓励配备辅助疏散用品 -/
def emergencyEscapeAidEncouragement (atOrAboveSecondFloor hasEmergencyExitWindow : Bool) : Bool :=
  atOrAboveSecondFloor && hasEmergencyExitWindow

theorem emergencyEscapeAidEncouragementBoundary :
    emergencyEscapeAidEncouragement true true = true ∧ emergencyEscapeAidEncouragement true false = false := by decide

example : emergencyEscapeAidEncouragement true true = true := by decide
example : emergencyEscapeAidEncouragement true false = false := by decide

end LocalLaw.«福建省».«福州市».«福州市消防条例»
