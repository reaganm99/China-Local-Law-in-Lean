import Std

/- 《安顺市城镇绿化条例》
安顺市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
-/

namespace LocalLaw.«贵州省».«安顺市».«安顺市城镇绿化条例»

/- 原文
第十九条　城镇建成区内，已出让的国有建设用地因闲置超过二年经依法收回的，或者已完成征地拆迁但尚未出让的国有建设用地闲置超过一年的，由征地拆迁地人民政府进行临时绿化。
-/

/- 城镇建成区内国有建设用地的临时绿化。已出让地须因闲置超过二年依法收回，已完成征地拆迁且尚未出让地须闲置超过一年，符合任一情形由征拆地人民政府临时绿化。 -/
def temporaryGreeningByLocalGovernment
    (inBuiltUpArea granted lawfullyRecoveredForIdleness acquisitionCompleted : Bool)
    (idleMonths : Nat) : Bool :=
  inBuiltUpArea &&
    ((granted && lawfullyRecoveredForIdleness && decide (24 < idleMonths)) ||
     (!granted && acquisitionCompleted && decide (12 < idleMonths)))

theorem twoYearsInsufficientForGrantedLand
    (inBuiltUpArea lawfullyRecoveredForIdleness acquisitionCompleted : Bool) :
    temporaryGreeningByLocalGovernment inBuiltUpArea true
      lawfullyRecoveredForIdleness acquisitionCompleted 24 = false := by
  cases inBuiltUpArea <;> cases lawfullyRecoveredForIdleness <;> rfl

example : temporaryGreeningByLocalGovernment true true true false 25 = true := rfl
example : temporaryGreeningByLocalGovernment true false false true 13 = true := rfl
example : temporaryGreeningByLocalGovernment true false false true 12 = false := rfl

end LocalLaw.«贵州省».«安顺市».«安顺市城镇绿化条例»
