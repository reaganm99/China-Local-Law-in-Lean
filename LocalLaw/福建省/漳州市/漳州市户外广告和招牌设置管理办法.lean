import Std

/- 《漳州市户外广告和招牌设置管理办法》
漳州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
-/

namespace LocalLaw.«福建省».«漳州市».«漳州市户外广告和招牌设置管理办法»

/- 原文
第三十五条　本办法规定的依法强制拆除的费用按照成本合理确定，由设置人承担。
-/

/- 本办法规定的依法强制拆除费用。费用按成本合理确定并由设置人承担 -/
def removalFeeAllowed (coveredByMeasure lawfulCompulsoryRemoval
    setReasonablyBasedOnCost borneByInstaller : Bool) : Bool :=
  coveredByMeasure && lawfulCompulsoryRemoval &&
    setReasonablyBasedOnCost && borneByInstaller

theorem coveredRemovalFeeRule (costBased installerPays : Bool) :
    removalFeeAllowed true true costBased installerPays =
      (costBased && installerPays) := by
  rfl

example : removalFeeAllowed true true true true = true := by decide
example : removalFeeAllowed true true false true = false := by decide
example : removalFeeAllowed true true true false = false := by decide
example : removalFeeAllowed true false true true = false := by decide
example : removalFeeAllowed false true true true = false := by decide

end LocalLaw.«福建省».«漳州市».«漳州市户外广告和招牌设置管理办法»
