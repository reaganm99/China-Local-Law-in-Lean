import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第七条（节选）　行政性收费标准根据行政管理行为的合理开支制定。事业性收费标准根据合理耗费制定。
两类收费标准的核定依据
-/
-- 两类收费标准的核定依据。行政性收费对应行政管理行为的合理开支，事业性收费对应合理耗费。
def chargingBasis_0e36a742b807_7 (administrative basedOnSpending basedOnConsumption : Bool)  : Bool :=
  if administrative then basedOnSpending else basedOnConsumption
theorem rule_0e36a742b807_7 : chargingBasis_0e36a742b807_7 true true false = true ∧ chargingBasis_0e36a742b807_7 true false true = false := by decide
example : chargingBasis_0e36a742b807_7 true true false = true := by decide
example : chargingBasis_0e36a742b807_7 false false true = true := by decide
example : chargingBasis_0e36a742b807_7 true false true = false := by decide
example : chargingBasis_0e36a742b807_7 false true false = false := by decide

end LocalLaw.Supplement
