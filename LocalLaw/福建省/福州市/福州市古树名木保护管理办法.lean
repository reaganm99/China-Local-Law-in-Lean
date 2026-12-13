import Std

/- 《福州市古树名木保护管理办法》
福州市人民代表大会常务委员会 · 索引公布日 2023-12-01，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
-/

namespace LocalLaw.«福建省».«福州市».«福州市古树名木保护管理办法»

/- 原文
第二十二条　古树名木按照不小于树冠垂直投影外五米划定保护范围。
-/

/- 古树保护范围最小外延。保护范围以树冠垂直投影边界向外不小于五米划定 -/
def treeProtectionExtensionAllowed (historicTree : Bool) (metersOutsideCrown : Nat) : Bool :=
  historicTree && decide (5 ≤ metersOutsideCrown)

theorem treeProtectionDistanceBoundary :
    treeProtectionExtensionAllowed true 5 = true ∧ treeProtectionExtensionAllowed true 4 = false := by decide

example : treeProtectionExtensionAllowed true 6 = true := by decide
example : treeProtectionExtensionAllowed false 5 = false := by decide

end LocalLaw.«福建省».«福州市».«福州市古树名木保护管理办法»
