import Std

/- 《重庆市劳动保障监察条例》
重庆市人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
-/

namespace LocalLaw.«重庆市».«本级».«重庆市劳动保障监察条例»

/- 原文
第四十条　  中止、公告、委托审计或者鉴定、补正材料、指定管辖等期间不计入案件办理时限。
-/

/- 办理时限扣除。中止、公告、委托审计鉴定、补正、指定管辖等期间不计入。排除期间先去重并汇总。 -/
def countedLaborInspectionDays (elapsed excludedWithoutDoubleCounting : Nat) : Nat :=
  elapsed - excludedWithoutDoubleCounting
theorem laborInspectionCountedTime (elapsed : Nat) :
    countedLaborInspectionDays elapsed 0 = elapsed := by simp [countedLaborInspectionDays]
example : countedLaborInspectionDays 30 7 = 23 := by decide
example : countedLaborInspectionDays 30 7 ≠ 30 := by decide

end LocalLaw.«重庆市».«本级».«重庆市劳动保障监察条例»
