import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百五十六条（节选）　本条例第一百四十一条、第一百四十二条所称的以上，包括本数。
特定条号中的以上含本数
-/
-- 特定条号中的以上含本数。其他条号不按此句推断。
def aboveInclusive_d3f68cd1e21b_156 (articleNumber amount boundary : Nat) : Bool :=
  (articleNumber == 141 || articleNumber == 142) && decide (boundary ≤ amount)
theorem rule_d3f68cd1e21b_156 : aboveInclusive_d3f68cd1e21b_156 141 5 5 = true ∧ aboveInclusive_d3f68cd1e21b_156 142 4 5 = false := by decide
example : aboveInclusive_d3f68cd1e21b_156 141 5 5 = true := by decide
example : aboveInclusive_d3f68cd1e21b_156 142 6 5 = true := by decide
example : aboveInclusive_d3f68cd1e21b_156 142 4 5 = false := by decide
example : aboveInclusive_d3f68cd1e21b_156 143 5 5 = false := by decide

end LocalLaw.Supplement
