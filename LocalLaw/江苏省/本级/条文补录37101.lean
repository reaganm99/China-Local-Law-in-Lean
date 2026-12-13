import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第三十九条（节选）　在地方各级人民代表大会换届选举时，省、设区的市人民代表大会代表候选人中，妇女比例不低于百分之二十五，逐步达到百分之三十，县、乡两级人民代表大会代表候选人中，妇女比例不低于百分之二十五。
换届候选人女性比例下限
-/
-- 只核所列各级换届候选人中妇女比例下限，逐步达到的目标另计。
def candidateShare_85a0262c198f_39 (listedLevel renewal : Bool) (total women : Nat) : Bool :=
  listedLevel && renewal && decide (0 < total ∧ women ≤ total ∧ total ≤ 4 * women)
theorem rule_85a0262c198f_39 : candidateShare_85a0262c198f_39 true true 12 3 = true ∧ candidateShare_85a0262c198f_39 true true 13 3 = false := by decide
example : candidateShare_85a0262c198f_39 true true 12 3 = true := by decide
example : candidateShare_85a0262c198f_39 true true 13 4 = true := by decide
example : candidateShare_85a0262c198f_39 true true 13 3 = false := by decide
example : candidateShare_85a0262c198f_39 true true 0 0 = false := by decide
example : candidateShare_85a0262c198f_39 false true 12 3 = false := by decide
example : candidateShare_85a0262c198f_39 true true 12 13 = false := by decide

end LocalLaw.Supplement
