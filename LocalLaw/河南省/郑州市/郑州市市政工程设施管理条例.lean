import Std

/- 《郑州市市政工程设施管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市市政工程设施管理条例»

/- 原文
第二十四条　禁止在城市桥涵设施及保护范围内修建影响桥涵功能与安全的建筑物、构筑物及从事爆破、挖坑取土等有碍桥涵安全的作业。
-/

/- 城市桥涵保护范围内的建设及作业禁令。城市桥涵设施和保护范围内不得建设影响功能安全的建筑，或进行妨害桥涵安全的活动 -/
def bridgeCulvertSafetyProhibition (onBridgeCulvertFacility withinProtectionArea unsafeConstructionAffectingFunction workEndangersSafety : Bool) : Bool :=
  (onBridgeCulvertFacility || withinProtectionArea) && (unsafeConstructionAffectingFunction || workEndangersSafety)

theorem bridgeCulvertSafetyProhibitionBoundary :
    bridgeCulvertSafetyProhibition true true true true = true ∧ bridgeCulvertSafetyProhibition true true false false = false := by decide

example : bridgeCulvertSafetyProhibition true true true true = true := by decide
example : bridgeCulvertSafetyProhibition true true false false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市市政工程设施管理条例»
